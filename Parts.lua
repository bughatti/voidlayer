----------------------------------------------------------------------
-- VoidLayer parts (the VoidLayer grouping, 2026-12-30; plan in research_notes/layer-merge-plan.md). VoidLayer becomes
-- ONE addon for finding things in the world: your layer and hopping (WoW Forever), herb / ore / skinning nodes, and
-- treasures, rares and camps (the groupings of 12-20: VoidLayer = Layer + Gather + Sweep). The user, 12-30: "we need to
-- really get back to all the groupings and get those done".
--
-- Every part lives INSIDE VoidLayer: on / off saved per character (VoidLayerCharDB.parts); an off part's files stand
-- down on their first line. A change takes a /reload. The old addons become stubs (VoidGather 1, VoidSweep 1) that only
-- keep their saved data loadable; while an old FULL version is still on for a character, it runs that part and the copy
-- inside VoidLayer waits (nothing runs twice). Turning a part off never deletes its settings.
--
-- The first time (no choice saved yet), like VoidBags (the user 12-27: a fresh install starts with everything off):
--   layer   on for someone who already used VoidLayer (VoidLayerDB holds data from before), OFF for a fresh install;
--           WoW Forever only (never runs on retail)
--   gather  on if this character had the old VoidGather addon on, else OFF
--   sweep   on if this character had the old VoidSweep addon on, else OFF
----------------------------------------------------------------------
local _, ns = ...

local M = {}
ns.Parts = M
VoidLayerParts = M   -- (the settings window and the Void hub page read it)

local function forever() return (select(4, GetBuildInfo()) or 0) < 100000 end
M.forever = forever()

M.PARTS = {
    { key = "layer", label = "Layers", foreverOnly = true, icon = "Interface\\Icons\\Spell_Arcane_Blink",
      desc = "See your layer, hop to another with one click, and rares up on other layers (WoW Forever)." },
    { key = "gather", label = "Gathering", old = "VoidGather", icon = "Interface\\Icons\\INV_Misc_Herb_07",
      desc = "Herb, ore and skinning nodes on your map, what they earn you, and goals for your skill." },
    { key = "sweep", label = "Treasures & camps", old = "VoidSweep", icon = "Interface\\Icons\\INV_Box_02",
      desc = "Chests, rares, campfires and wanderers on your map, shared with other players." },
}
M.PART_INSIDE = { layer = true, gather = true, sweep = true }   -- (sweep moved in at stage 2, 12-30)
M.OLD_STUB = { VoidGather = 1, VoidSweep = 1 }    -- from this version on the old addon is only a stub
M.partRunning = {}   -- what runs this session (fixed at load: a change needs a reload)
M.partStart = {}     -- each checkbox as it was when this session loaded (pending = moved since)

-- the character for the game's addon switches: its GUID (a NAME is silently ignored on WoW Forever, seen 12-20)
local function me() return (UnitGUID and UnitGUID("player")) or (UnitName and UnitName("player")) end

local function installed(name)
    if not (C_AddOns and C_AddOns.GetAddOnInfo) then return false end
    local ok, n, _, _, _, reason = pcall(C_AddOns.GetAddOnInfo, name)
    return ok and n ~= nil and reason ~= "MISSING"
end

local function addonEnabled(name)
    if not (C_AddOns and C_AddOns.GetAddOnEnableState) then return false end
    local ok, st = pcall(C_AddOns.GetAddOnEnableState, name, me())
    return ok and (tonumber(st) or 0) > 0
end

local function addonVersion(name)
    if not (C_AddOns and C_AddOns.GetAddOnMetadata) then return nil end
    local ok, v = pcall(C_AddOns.GetAddOnMetadata, name, "Version")
    return ok and v and (tonumber(tostring(v):match("^(%d+)")) or 0) or nil
end

local function charParts()
    VoidLayerCharDB = type(VoidLayerCharDB) == "table" and VoidLayerCharDB or {}
    if type(VoidLayerCharDB.parts) ~= "table" then VoidLayerCharDB.parts = {} end
    return VoidLayerCharDB.parts
end

-- the old FULL addon (before its stub version) really LOADED for this character: it runs that part. Loaded, not just
-- enabled (Sol 12-30: an enabled copy that failed to load would leave neither running); it loads before VoidLayer
-- (OptionalDeps), so the answer is known here.
local function loaded(name)
    local f = C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded
    if not f then return addonEnabled(name) end
    local ok, l = pcall(f, name)
    return ok and l and true or false
end
local function oldFull(name) return installed(name) and (addonVersion(name) or 0) < M.OLD_STUB[name] and loaded(name) end
M.oldGather, M.oldSweep = oldFull("VoidGather"), oldFull("VoidSweep")
M.OLD_RUNNING = { gather = M.oldGather, sweep = M.oldSweep }

function M:PartByKey(key)
    for _, p in ipairs(M.PARTS) do if p.key == key then return p end end
end

-- state of a part: wanted (the checkbox), running (this session), where ("inside" / "old" = the old full addon runs it /
-- "notyet" = not moved in yet / "retail" = a WoW Forever part on retail)
function M:PartState(p)
    if p.foreverOnly and not M.forever then return { wanted = false, running = false, where = "retail" } end
    if M.OLD_RUNNING[p.key] then return { wanted = true, running = true, where = "old" } end
    if not M.PART_INSIDE[p.key] then
        return { wanted = p.old and installed(p.old) and addonEnabled(p.old) or false, running = false, where = "notyet" }
    end
    return { wanted = charParts()[p.key] == true, running = M.partRunning[p.key] and true or false,
             where = "inside", start = M.partStart[p.key] }
end

function M:SetPartWanted(p, on)
    if M.OLD_RUNNING[p.key] or not M.PART_INSIDE[p.key] then return end
    if p.foreverOnly and not M.forever then return end
    charParts()[p.key] = on and true or false
end

function M:PartChanged(s)
    return s.where == "inside" and s.start ~= nil and s.wanted ~= s.start
end

function M:PartsPending()
    local n = 0
    for _, p in ipairs(M.PARTS) do if M:PartChanged(M:PartState(p)) then n = n + 1 end end
    return n
end

-- someone who used VoidLayer before this version: its account data holds what VoidLayer saves as you play
local function usedBefore()
    local d = VoidLayerDB
    return type(d) == "table" and next(d) ~= nil or false
end

-- decided at file load: "## LoadSavedVariablesFirst: 1" (VoidLayer.toc) puts the saved data there before the files run
function M:OnLoadParts()
    local parts = charParts()
    if parts.layer == nil then parts.layer = usedBefore() end
    for key, name in pairs({ gather = "VoidGather", sweep = "VoidSweep" }) do
        if parts[key] == nil then parts[key] = installed(name) and addonEnabled(name) or false end
    end
    for _, p in ipairs(M.PARTS) do
        local run = parts[p.key] and M.PART_INSIDE[p.key] and not M.OLD_RUNNING[p.key] and true or false
        if p.foreverOnly and not M.forever then run = false end
        M.partRunning[p.key] = run
        M.partStart[p.key] = parts[p.key] and true or false
    end
    -- the flags the files read on their first line
    ns.layerOff = not M.partRunning.layer        -- VoidLayer's own window (UI.lua)
    ns.gatherOff = not M.partRunning.gather      -- Gather\*.lua
    ns.Gather = setmetatable({}, { __index = ns })   -- Gather's own table, falling back to VoidLayer's for the shared files
    ns.sweepOff = not M.partRunning.sweep        -- Sweep\*.lua
    ns.Sweep = setmetatable({}, { __index = ns })    -- Sweep's own table, the same way
    -- the shared network files (WhisperNet, VoidNet, VoidNet12, VoidSwarm, Layer, VoidLayerCore, LayerHelp) stand down on
    -- their first line when no part runs: VoidLayer with every part off sends and joins nothing (like VoidBags' netOff)
    ns.netOff = not (M.partRunning.layer or M.partRunning.gather or M.partRunning.sweep)
end
M:OnLoadParts()

----------------------------------------------------------------------
-- Gathering's saved data, handed over from VoidGather once (its 1.0 stub loads first: OptionalDeps). VoidGatherDB holds
-- learned node spots and can be big, so it is MOVED, not copied (like VoidQuest into VoidMap): VoidLayer takes the
-- table itself and the stub's copy shrinks to a marker ({ movedToLayer = time }). When VoidLayer already has gathering
-- data (another character used the part first), only what it lacks comes over (top level, VoidLayer's own keys win).
-- Account-wide once; per character once per character.
----------------------------------------------------------------------
-- VoidLayer already has data of its own (the part ran before the old addon's stub was there, e.g. VoidGather disabled
-- when VoidLayer updated): merge, never shadow (Astra 12-30). Missing keys come over at every level (maps, settings);
-- two LISTS of records (nodes / spots of one map) are joined, an old record already in the list (same kind, name and
-- spot) is not added twice. VoidLayer's own values win where both have one.
-- A record: a table with at least one named field (a node { k, n, x, y }, a camp). A record LIST: a table whose keys are
-- all whole numbers and whose values are all records or plain values (holes allowed). A per-map table holds LISTS (only
-- numbered keys, or empty), so it never looks like a record list, even one holding only map 1 (Durotar). Decided by the
-- contents, not the shape (Sol 12-30, five passes on this).
local function isRecord(v)
    if type(v) ~= "table" then return false end
    for k in pairs(v) do if type(k) ~= "number" then return true end end
    return false
end
local function isList(t)
    if type(t) ~= "table" or next(t) == nil then return false end
    for k, v in pairs(t) do
        if type(k) ~= "number" or k < 1 or k % 1 ~= 0 then return false end
        if type(v) == "table" and not isRecord(v) then return false end
    end
    return true
end
-- the same record: a gathering node by kind, name and spot (its count and time grow as you gather, so they don't count);
-- any other record (Treasures' camps, sightings, ...) by every plain field it has
local function recKey(r)
    if type(r) ~= "table" then return type(r) .. ":" .. tostring(r) end   -- (1 and "1" are different values)
    if r.k ~= nil and r.x ~= nil and r.y ~= nil then
        return "node|" .. tostring(r.k) .. "|" .. tostring(r.n) .. "|" .. tostring(r.x) .. "|" .. tostring(r.y)
    end
    local parts = {}
    for k, v in pairs(r) do
        if type(v) ~= "table" then parts[#parts + 1] = tostring(k) .. "=" .. type(v) .. ":" .. tostring(v) end
    end
    table.sort(parts)
    return table.concat(parts, "|")
end
local function mergeInto(new, old)
    if isList(new) and isList(old) then
        local have = {}
        for _, r in pairs(new) do have[recKey(r)] = true end
        for _, r in pairs(old) do   -- (pairs: nothing skipped even past a hole)
            local k = recKey(r)
            if not have[k] then new[#new + 1] = r; have[k] = true end
        end
        return
    end
    for k, v in pairs(old) do
        local cur = new[k]
        if cur == nil then
            new[k] = v
        elseif type(cur) == "table" and type(v) == "table" then
            mergeInto(cur, v)   -- (no depth limit: saved data is a tree, it can't loop back)
        end
    end
end

local function takeOver(oldName, newName, flag)
    local old = rawget(_G, oldName)
    if type(old) ~= "table" or old.movedToLayer then return false end
    local new = rawget(_G, newName)
    if type(new) ~= "table" or next(new) == nil then
        rawset(_G, newName, old)                       -- the table itself: nothing copied
        new = old
    else
        mergeInto(new, old)   -- (deep: Astra 12-30, a fresh VoidLayer table must not shadow the old nodes / camps)
    end
    new[flag] = time and time() or true
    rawset(_G, oldName, { movedToLayer = time and time() or true })
    return true
end
if not ns.gatherOff then
    local a = takeOver("VoidGatherDB", "VoidLayerGatherDB", "fromVoidGather")
    local c = takeOver("VoidGatherCharDB", "VoidLayerGatherCharDB", "fromVoidGather")
    M.gatherHandedOver = a or c
end

-- Treasures' saved data, handed over from VoidSweep once the same way (its 1.0 stub loads first: OptionalDeps)
if not ns.sweepOff then
    local a = takeOver("VoidSweepDB", "VoidLayerSweepDB", "fromVoidSweep")
    local c = takeOver("VoidSweepCharDB", "VoidLayerSweepCharDB", "fromVoidSweep")
    M.sweepHandedOver = a or c
end

----------------------------------------------------------------------
-- The parts on a CLICK, everywhere (retail too: the Void hub window is WoW Forever only there, so its Parts page can't be
-- the only place; the user's rule: a button, never a typed command). One small checkbox menu, opened from:
--   the Void minimap panel: VoidLayer's entry has a "Parts..." line (and, with Layers off, the entry itself opens it)
--   the map button's menu (Treasures): "Parts..."     Gather's own map button (Treasures off): right-click
----------------------------------------------------------------------
function M:MenuGenerator(_, root)
    root:CreateTitle("VoidLayer: parts")
    for _, p in ipairs(M.PARTS) do
        local st = M:PartState(p)
        if st.where == "retail" then
            root:CreateTitle("|cff8c8c9e" .. p.label .. ": WoW Forever only|r")
        elseif st.where == "old" then
            root:CreateTitle("|cffffd100" .. p.label .. ": your old " .. (p.old or "") .. " runs it|r")
        else
            root:CreateCheckbox(p.label, function() return M:PartState(p).wanted end, function()
                M:SetPartWanted(p, not M:PartState(p).wanted)
                return MenuResponse and MenuResponse.Refresh
            end)
        end
    end
    root:CreateTitle("|cff8c8c9eA part that's off runs nothing. A change takes a reload.|r")
    -- always there, greyed until a box moved: an open menu refreshes its rows but can't add one (seen live on retail 12-30)
    local rl = root:CreateButton("Reload now (applies a change)", function() ReloadUI() end)   -- (no colour code: the menu greys it while off)
    if rl and rl.SetEnabled then rl:SetEnabled(function() return M:PartsPending() > 0 end) end
end
function M:OpenMenu(owner)
    if MenuUtil and MenuUtil.CreateContextMenu then
        MenuUtil.CreateContextMenu(owner or UIParent, function(o, root) M:MenuGenerator(o, root) end)
    end
end

-- the Void minimap panel: VoidLayer's lines (its parts that run, plus Parts...). Set after the files ran, so it lands on
-- whichever launcher exists (Layers' own window on WoW Forever, made by UI.lua); without one, a launcher that opens Parts.
local function panelLines()
    local out = { { label = "Parts...", onClick = function() M:OpenMenu() end } }
    local G, S = rawget(_G, "VoidGather"), rawget(_G, "VoidSweep")
    if M.partRunning.gather and G then
        out[#out + 1] = { label = "Gathering", addon = "VoidGather", onClick = function() if G.Settings then G.Settings:Toggle() end end }
    end
    if M.partRunning.sweep and S then
        out[#out + 1] = { label = "Treasures & camps (world map)", addon = "VoidSweep", onClick = function() if not (WorldMapFrame and WorldMapFrame:IsShown()) then ToggleWorldMap() end end }
    end
    return out
end
do
    local lf = CreateFrame("Frame")
    lf:RegisterEvent("PLAYER_LOGIN")
    lf:SetScript("OnEvent", function(self)
        self:UnregisterAllEvents()
        VoidHubLaunchers = VoidHubLaunchers or {}
        local l = VoidHubLaunchers.VoidLayer
        if type(l) ~= "table" then
            l = { icon = "Interface\\Icons\\Spell_Arcane_Blink", onClick = function() M:OpenMenu() end }
            VoidHubLaunchers.VoidLayer = l
        end
        l.parts = panelLines
        -- the row's name: the parts that run here ("Layers" alone was wrong on retail, where only Gathering and Treasures run)
        local names = {}
        if M.partRunning.layer then names[#names + 1] = "Layers" end
        if M.partRunning.gather then names[#names + 1] = "gathering" end
        if M.partRunning.sweep then names[#names + 1] = "treasures" end
        local label = #names == 0 and "VoidLayer (parts off)" or #names == 1 and names[1]
            or table.concat(names, ", ", 1, #names - 1) .. " & " .. names[#names]
        l.label = label:sub(1, 1):upper() .. label:sub(2)
    end)
end

-- A fresh install starts with every part off (the VoidBags rule): say once per character where to turn them on, so a new
-- player isn't left with an addon that seems to do nothing
if ns.netOff and not VoidLayerCharDB.partsNoticed then
    local f = CreateFrame("Frame")
    f:RegisterEvent("PLAYER_LOGIN")
    f:SetScript("OnEvent", function(self)
        self:UnregisterAllEvents()
        C_Timer.After(6, function()
            VoidLayerCharDB.partsNoticed = time and time() or true
            local which = M.forever and "Layers, Gathering or Treasures" or "Gathering or Treasures"
            print("|cff00c7ffVoidLayer|r: every part is off on this character. Turn on " .. which .. ": Void minimap button, VoidLayer, Parts..., then reload.")
        end)
    end)
end
