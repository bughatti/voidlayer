----------------------------------------------------------------------
-- VoidSweep — World-map filter button
--
-- A single button on the Blizzard world map opens a checkbox menu to toggle
-- every category (plus Completed / Minimap / Crowd sync). This is the
-- anti-"busy as hell": the map shows only what you tick, and collectibles
-- are off by default. Uses the modern MenuUtil API (Dragonflight+).
----------------------------------------------------------------------
local _, layerNS = ...
if layerNS.sweepOff == true then return end   -- VoidLayer Parts.lua: the Treasures part is off, or the old full VoidSweep still runs it
local ADDON, VS = "VoidLayer", (rawget(layerNS, "Sweep") or layerNS)   -- (its own table in the game; a test's plain table works too)
VS.MapButton = {}

-- Order shown in the menu (matches the pin kinds).
-- Only what the in-game classifier can tell from a vignette (Scanner.lua).
local CATS = {
    { key = "rare",       label = "Rares" },
    { key = "worldboss",  label = "World Bosses" },
    { key = "chest",      label = "Treasures" },
    { key = "lore",       label = "Lore" },
}
-- WoW Forever: supply containers (Food Crate, Water Barrel, Weapon Crate ...; Chests.lua), their own category
if VS.Chests then table.insert(CATS, 4, { key = "supply", label = "Supplies" }) end
-- WoW Forever: campfires Void players reported in the last 10 minutes (CampNet.lua)
if VS.Chests then CATS[#CATS + 1] = { key = "camp", label = "Campfires", live = true } end
-- WoW Forever: quest givers who walk a long road (Wanderers.lua): where one was seen, else his road
if VS.Wanderers then CATS[#CATS + 1] = { key = "wanderer", label = "Wandering NPCs" } end

local function refresh()
    return MenuResponse and MenuResponse.Refresh   -- keep the menu open on toggle
end

-- Per-kind (needed, total) for the map being viewed, so the menu reads
-- "Mounts (0/1)" = 1 here, already done. Tells apart "not in this zone"
-- from "done" from "broken".
local function countsForViewedMap()
    local need, total = {}, {}
    local mapID = WorldMapFrame and WorldMapFrame:GetMapID()
    if not mapID then return need, total end
    local knownVid = {}
    for key, rec in pairs(VS.Learned:GetKnownForMap(mapID)) do
        if rec.name and rec.name ~= "" then
            if rec.vignetteID then knownVid[rec.vignetteID] = true end
            total[rec.kind] = (total[rec.kind] or 0) + 1
            if not VS:IsDone(rec) and not VS.Learned:IsCleared(mapID, key) then
                need[rec.kind] = (need[rec.kind] or 0) + 1
            end
        end
    end
    -- WoW Forever chests seen lately (Chests.lua) count as treasures here
    if VS.Chests then
        for _, k in ipairs({ "chest", "supply" }) do
            local up = VS.Chests:Count(mapID, k)
            total[k] = (total[k] or 0) + up
            need[k] = (need[k] or 0) + up
        end
    end
    -- live ones only if they're on the viewed map and not already counted above (none on Forever)
    for _, e in ipairs(VS.FOREVER and {} or VS.Scanner:GetLive()) do
        if not (e.vignetteID and knownVid[e.vignetteID])
           and e.guid and C_VignetteInfo.GetVignettePosition(e.guid, mapID) then
            total[e.kind] = (total[e.kind] or 0) + 1
            need[e.kind] = (need[e.kind] or 0) + 1
        end
    end
    return need, total
end

local function generator(_, root)
    local cfg = VS:Config()
    local need, total = countsForViewedMap()

    root:CreateTitle("VoidLayer — Show on map")
    for _, c in ipairs(CATS) do
        -- collected / total, like the game's collection UIs (1/1 = you own it)
        local tot = total[c.key] or 0
        local got = tot - (need[c.key] or 0)
        -- color swatch matching the map dot for this category. A tinted
        -- texture, not a "●" character: WoW's menu font has no bullet glyph
        -- (it rendered as an empty box).
        local col = VS.CategoryColor[c.key] or VS.CategoryColor.default
        local swatch = ("|TInterface\\Buttons\\WHITE8X8:10:10:0:0:8:8:0:8:0:8:%d:%d:%d|t"):format(
            math.floor(col[1] * 255), math.floor(col[2] * 255), math.floor(col[3] * 255))
        local label = ("%s  %s (%d/%d)"):format(swatch, c.label, got, tot)
        if c.live then   -- campfires: how many are up on this map now, not "collected"
            local mapID = WorldMapFrame and WorldMapFrame:GetMapID()
            local n = (mapID and VS.CampNet) and VS.CampNet:Count(mapID) or 0
            label = ("|T%s:12:12:0:0:64:64:5:59:5:59|t  %s (%d here now)"):format(VS.CampNet and VS.CampNet.FIRE_ICON or "", c.label, n)
        end
        root:CreateCheckbox(label,
            function() return cfg.show[c.key] ~= false end,
            function()
                cfg.show[c.key] = (cfg.show[c.key] == false)  -- flip shown/hidden
                VS.Pins:Refresh()
                return refresh()
            end)
    end

    -- legend: the one non-category color on the map
    local function sw(g)
        return ("|TInterface\\Buttons\\WHITE8X8:10:10:0:0:8:8:0:8:0:8:%d:%d:%d|t"):format(
            math.floor(g[1] * 255), math.floor(g[2] * 255), math.floor(g[3] * 255))
    end
    if VS.Chests then
        -- WoW Forever: chests are seen by players (no game markers there), so their spots are a choice
        root:CreateCheckbox("Possible spots (where a chest or supply can appear)",
            function() return cfg.chestSpots == true end,
            function() VS.Chests:ToggleSpots(); return refresh() end)
        root:CreateCheckbox("Chests I opened before (the spots stay saved)",
            function() return cfg.chestKnown == true end,
            function() VS.Chests:ToggleKnown(); return refresh() end)
        root:CreateTitle("Bright = seen in the last 15 min (by you or a Void player)")
    else
        root:CreateTitle(sw(VS.SpawnSpotColor) .. "  Light blue = delve treasure seen here once or twice")
        root:CreateTitle(sw(VS.ConfirmedSpawnColor) .. "  Dark green = confirmed delve treasure spot (3+ visits)")
    end

    root:CreateDivider()
    root:CreateCheckbox("Show completed",
        function() return cfg.showCompleted end,
        function() cfg.showCompleted = not cfg.showCompleted; VS.Pins:Refresh(); return refresh() end)
    root:CreateCheckbox("Minimap pins",
        function() return cfg.showMinimap end,
        function() cfg.showMinimap = not cfg.showMinimap; return refresh() end)
    root:CreateCheckbox("Crowd sync",
        function() return cfg.sync end,
        function() cfg.sync = not cfg.sync; VS.Pins:Refresh(); VS.Sync:CountNow(); return refresh() end)
    if VS.CampNet and VS.Chests then
        -- WoW Forever: share the campfires you're at, and the popup for a fire with a buff NEW for you
        root:CreateCheckbox("Share campfires I'm at",
            function() return cfg.campNet ~= false end,
            function() cfg.campNet = (cfg.campNet == false); return refresh() end)
        root:CreateCheckbox("Campfire popup (a buff NEW for me, in my zone)",
            function() return cfg.campAlert ~= false end,
            function() cfg.campAlert = (cfg.campAlert == false); return refresh() end)
    end
    root:CreateCheckbox("Players-here box",
        function() return VoidPresence:IsShown() end,
        function() VoidPresence:SetShown(not VoidPresence:IsShown()); return refresh() end)
    -- Gathering (VoidLayer 0.7, 12-30: one map button for both parts, "options behind a click"): what Gathering draws,
    -- each kind, and its settings window. Only while the Gathering part runs.
    local G, P = rawget(_G, "VoidGather"), rawget(_G, "VoidLayerParts")
    if G and G.KINDS and G.Config and P and P.partRunning and P.partRunning.gather then
        root:CreateDivider()
        root:CreateTitle("Gathering")
        root:CreateCheckbox("Dots on the world map", function() return G:Config().showWorld ~= false end,
            function() local c = G:Config(); c.showWorld = (c.showWorld == false); G:Refresh(); return refresh() end)
        for _, key in ipairs({ "herb", "mining", "skin", "lumber" }) do
            local k = G.KINDS[key]
            if k then
                root:CreateCheckbox(k.label, function() return G:Config().show[key] ~= false end,
                    function() local c = G:Config(); c.show[key] = (c.show[key] == false); G:Refresh(); return refresh() end)
            end
        end
        root:CreateButton("Gathering settings...", function() if G.Settings then G.Settings:Toggle() end end)
    end
    -- VoidLayer's parts (12-30: retail has no hub window, so the checkboxes are a click here too)
    if P and P.OpenMenu then
        root:CreateDivider()
        root:CreateButton("Parts... (Layers, Gathering, Treasures)", function() P:OpenMenu() end)
    end
    -- WoW Forever: VoidLayer's window, or the layers in chat (LayerLink.lua)
    if RegionalUniqueNamesEnabled and RegionalUniqueNamesEnabled() then
        root:CreateDivider()
        root:CreateButton("Layers... (your layer, hop to another)", function() VS.OpenLayers() end)
    end
end

function VS.MapButton:Init()
    if self.btn then return end
    -- Anchor to the map CANVAS (where the tracking + pin buttons live), not the
    -- outer frame — otherwise it's clipped by the border. Sits just under the
    -- Blizzard tracking/pin buttons at the map's top-right.
    local canvas = WorldMapFrame and WorldMapFrame.GetCanvasContainer
        and WorldMapFrame:GetCanvasContainer()
    if not canvas then return end

    local btn = CreateFrame("Button", "VoidSweepMapButton", canvas)
    btn:SetSize(31, 31)
    btn:SetPoint("TOPRIGHT", canvas, "TOPRIGHT", -4, -72)  -- under the pin button
    btn:SetFrameStrata("HIGH")
    btn:SetFrameLevel(canvas:GetFrameLevel() + 500)

    local bg = btn:CreateTexture(nil, "BACKGROUND")
    bg:SetSize(24, 24)
    bg:SetPoint("CENTER")
    bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")

    local icon = btn:CreateTexture(nil, "ARTWORK")
    icon:SetPoint("CENTER")
    icon:SetSize(20, 20)
    icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
    icon:SetMask("Interface\\CharacterFrame\\TempPortraitAlphaMask")

    -- The ring sits in the top-left of MiniMap-TrackingBorder's 64x64 file, so
    -- anchor it TOPLEFT at 53x53 (LibDBIcon geometry) to center it on 31x31.
    local ring = btn:CreateTexture(nil, "OVERLAY")
    ring:SetSize(53, 53)
    ring:SetPoint("TOPLEFT")
    ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")

    btn:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    btn:SetScript("OnEnter", function()
        GameTooltip:SetOwner(btn, "ANCHOR_LEFT")
        GameTooltip:SetText("VoidLayer — show on map")
        GameTooltip:AddLine("Toggle what shows on the map.", 0.8, 0.8, 0.8)
        -- WoW Forever: your layer (Layer.lua)
        if VS.Layer and RegionalUniqueNamesEnabled and RegionalUniqueNamesEnabled() then
            local pair, zone = VS.Layer:Here()
            GameTooltip:AddLine(pair and ("Your layer: |cffffd200" .. pair .. "|r") or "Your layer: not known yet (point at any NPC)", 0.8, 0.8, 0.8)
            local s = VS.LayerNet and zone and VS.LayerNet:Summary(zone)
            if s then GameTooltip:AddLine("Layers here: " .. s, 0.8, 0.8, 0.8, true) end
            GameTooltip:AddLine("/vsw layers asks other Void players", 0.5, 0.5, 0.5)
        end
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    btn:SetScript("OnClick", function()
        if MenuUtil and MenuUtil.CreateContextMenu then
            MenuUtil.CreateContextMenu(btn, generator)
        end
    end)
    self.btn = btn
end

-- Read-only hooks for the all-in-one VoidHub window (2026-11-24): the hub's Map radar settings page shows the
-- same categories and switches as this button's menu, on the same config. Nothing here changes the menu.
_G.VoidSweepHub = {
    CATS = CATS,
    Config = function() return VS:Config() end,
    Color = function(key) return VS.CategoryColor[key] or VS.CategoryColor.default end,
    RefreshPins = function() VS.Pins:Refresh() end,
    CountNow = function() if VS.Sync then VS.Sync:CountNow() end end,
    ToggleSpots = function() if VS.Chests then VS.Chests:ToggleSpots() end end,
    Forever = VS.Chests ~= nil,
    CampNet = function() return VS.CampNet end,
    FireIcon = function() return VS.CampNet and VS.CampNet.FIRE_ICON end,
}
