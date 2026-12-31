----------------------------------------------------------------------
-- The Void look (the user 12-25 picked it from VoidCraft's screen and the VoidBars sigil): deep navy, rounded corners,
-- a thin icy-blue rim with a ghostly glow fading inward, gold for your action. One meaning per colour. This file is the
-- small kit for it: colours and a rounded panel built from corner pieces (Media/rcorner*.tga), so the corners stay round
-- on a box of any size (a stretched picture made ovals). Every addon carries its own copy.
----------------------------------------------------------------------
local ADDON, ns = ...
local S = {}
ns.Style = S

S.ICE  = { 0.56, 0.84, 1 }      -- the Void rim, titles, "all good", the open tab
S.GOLD = { 0.94, 0.69, 0.25 }   -- yours, your action, money, something new for you
S.NAVY = { 0.035, 0.05, 0.09 }  -- the surface
S.DIM  = { 0.62, 0.72, 0.82 }   -- details, the tabs you're not on

local MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\Media\\"   -- (each addon carries the pieces in its own Media)
-- 1 px lines. The rule that holds (memory feedback-pixel-perfect-borders, measured live 11-18 on VoidLFG's boxes, and
-- again 12-27 on the laptop: "the top of the rounded buttons are cut off", in many places): WoW snaps each END of a
-- texture to the pixel grid on its own, so a line exactly 1 px thick sitting on a half pixel (a window saved at 27.5:
-- the top line at 517.5-518.5) can have both ends round the same way and draw 0 rows; turning snapping off instead
-- fails on pixel middles (11-12). So: snapping ON and the line a hair OVER one screen pixel (x1.01): its two ends then
-- always round at least 1 px apart. Never 0 px; a rare tie gives 2. S.Hairline(texture, "h" | "w"): set when made,
-- again on the next frame (after the caller has parented / scaled it), and for every line when the UI scale or the
-- screen changes; S.RefitLines() after a window's own SetScale. No OnUpdate: cheap on old PCs.
local lines, fresh = setmetatable({}, { __mode = "k" }), {}
local function fit(t, side)
    local px = 1.01
    if PixelUtil and PixelUtil.GetPixelToUIUnitFactor and t.GetEffectiveScale then
        local es = t:GetEffectiveScale()
        if es and es > 0 then   -- one screen pixel x1.01, never under one UI unit (12-28: the laptop's pixel size is off)
            px = math.max(PixelUtil.GetPixelToUIUnitFactor() / es * 1.01, (UIParent and UIParent:GetEffectiveScale() or es) / es)
        end
    end
    if side == "w" then t:SetWidth(px) else t:SetHeight(px) end
end
function S.RefitLines() for t, side in pairs(lines) do fit(t, side) end; if S.RefitEdges then S.RefitEdges() end end
function S.Hairline(t, side)
    side = side == "w" and "w" or "h"
    lines[t] = side
    -- (snapping stays on: see above)
    if t.SetSnapToPixelGrid then t:SetSnapToPixelGrid(true) end
    fit(t, side)
    fresh[#fresh + 1] = t
    if #fresh == 1 and C_Timer and C_Timer.After then
        C_Timer.After(0, function()
            for i = 1, #fresh do local x = fresh[i]; if lines[x] then fit(x, lines[x]) end end
            wipe(fresh)
        end)
    end
    return t
end
do
    local ev = CreateFrame("Frame")
    ev:RegisterEvent("UI_SCALE_CHANGED")
    ev:RegisterEvent("DISPLAY_SIZE_CHANGED")
    ev:SetScript("OnEvent", function() S.RefitLines() end)
end

-- corner, then its texture coords (the pieces are drawn for the top-left corner)
local CORNERS ={ { "TOPLEFT", 0, 1, 0, 1 }, { "TOPRIGHT", 1, 0, 0, 1 }, { "BOTTOMLEFT", 0, 1, 1, 0 }, { "BOTTOMRIGHT", 1, 0, 1, 0 } }

-- A rim edge between two corners is a strip of the corner picture itself (its straight end, 8 of 64 texels deep), r deep,
-- so it's the corners' own line drawn the corners' way: a picture scaled with the box. It can't vanish. The old edges were
-- 1 px textures sized from the game's "one screen pixel", which isn't one real pixel on every screen (measured 12-28 on
-- the laptop at Windows 150%: button tops and bottoms came out 0 or 2 px while the corners were always fine; the user:
-- "stop band-aiding this ... figure out what the actual fix is").
-- The line is the picture's 1/8 of the strip: as thick as the corners' (r / 8), but never under one UI unit nor under the
-- game's own pixel size (a small box, r 5, made a 0.6 px line: the laptop's tick boxes lost a side, 12-28). Refit when a
-- window changes scale (RefitEdges, called with the 1 px lines').
local EDGE_A, EDGE_B = 61.5 / 64, 63.5 / 64
local edges, edgeFresh = setmetatable({}, { __mode = "k" }), {}
local function fitEdge(l)
    local e = edges[l]
    if not e then return end
    local t = e.r / 8
    local es = l.GetEffectiveScale and l:GetEffectiveScale()
    if es and es > 0 then
        local ui = UIParent and UIParent:GetEffectiveScale() or es
        t = math.max(t, ui / es)
        if PixelUtil and PixelUtil.GetPixelToUIUnitFactor then t = math.max(t, PixelUtil.GetPixelToUIUnitFactor() / es * 1.01) end
    end
    if e.h then l:SetHeight(t * 8) else l:SetWidth(t * 8) end
end
local function RefitEdges() for l in pairs(edges) do fitEdge(l) end end
local function rimEdge(l, e, r)
    l:SetTexture(MEDIA .. "rcornerline.tga")
    l:SetPoint(e[1], e[2], e[3]); l:SetPoint(e[4], e[5], e[6])
    local side = e[7]
    if side == "top" or side == 1 then l:SetTexCoord(EDGE_A, EDGE_B, 0, 1)
    elseif side == "bottom" or side == 2 then l:SetTexCoord(EDGE_A, EDGE_B, 1, 0)
    elseif side == "left" or side == 3 then l:SetTexCoord(0, 1, EDGE_A, EDGE_B)
    else l:SetTexCoord(1, 0, EDGE_A, EDGE_B) end
    edges[l] = { r = r, h = side == "top" or side == "bottom" or side == 1 or side == 2 }
    fitEdge(l)
    edgeFresh[#edgeFresh + 1] = l   -- again next frame: after the caller has parented / scaled it
    if #edgeFresh == 1 and C_Timer and C_Timer.After then
        C_Timer.After(0, function()
            for i = 1, #edgeFresh do fitEdge(edgeFresh[i]) end
            for i = #edgeFresh, 1, -1 do edgeFresh[i] = nil end
        end)
    end
end

S.RefitEdges = RefitEdges
-- a rounded panel on frame f: fill, a rim (the corner picture's line) and (glow = true) the glow fading inward from it; r = the corner radius
-- (and the glow's width). Returns an object: SetFill(c, a), SetRim(c, a), SetGlow(c, a).
function S.Panel(f, r, glow)
    r = r or 10
    local P = { fillC = {}, fillR = {}, rimC = {}, rimR = {}, glowC = {}, glowR = {} }
    local function tex(layer, sub) return f:CreateTexture(nil, layer, nil, sub) end
    for _, c in ipairs(CORNERS) do
        local t = tex("BACKGROUND", -7)
        t:SetTexture(MEDIA .. "rcorner.tga"); t:SetSize(r, r); t:SetPoint(c[1]); t:SetTexCoord(c[2], c[3], c[4], c[5])
        P.fillC[#P.fillC + 1] = t
        local l = tex("BORDER", 2)
        l:SetTexture(MEDIA .. "rcornerline.tga"); l:SetSize(r, r); l:SetPoint(c[1]); l:SetTexCoord(c[2], c[3], c[4], c[5])
        P.rimC[#P.rimC + 1] = l
        if glow then
            local g = tex("BORDER", 1)
            g:SetTexture(MEDIA .. "rcornerglow.tga"); g:SetSize(r, r); g:SetPoint(c[1]); g:SetTexCoord(c[2], c[3], c[4], c[5])
            g:SetBlendMode("ADD")
            P.glowC[#P.glowC + 1] = g
        end
    end
    -- the fill between the corners: a top band, a bottom band, the middle
    local function band(p1, x1, y1, rel, p2, x2, y2)
        local t = tex("BACKGROUND", -7)
        t:SetPoint(p1, f, p1, x1, y1); t:SetPoint(p2, f, rel, x2, y2)
        P.fillR[#P.fillR + 1] = t
    end
    band("TOPLEFT", r, 0, "TOPRIGHT", "BOTTOMRIGHT", -r, -r)
    band("BOTTOMLEFT", r, 0, "BOTTOMRIGHT", "TOPRIGHT", -r, r)
    local mid = tex("BACKGROUND", -7)
    mid:SetPoint("TOPLEFT", 0, -r); mid:SetPoint("BOTTOMRIGHT", 0, r)
    P.fillR[#P.fillR + 1] = mid
    -- the rim between the corners, and the glow strips along each edge (fading inward over r)
    for _, e in ipairs({ { "TOPLEFT", r, 0, "TOPRIGHT", -r, 0, "top" }, { "BOTTOMLEFT", r, 0, "BOTTOMRIGHT", -r, 0, "bottom" },
        { "TOPLEFT", 0, -r, "BOTTOMLEFT", 0, r, "left" }, { "TOPRIGHT", 0, -r, "BOTTOMRIGHT", 0, r, "right" } }) do
        local l = tex("BORDER", 2)
        rimEdge(l, e, r)
        P.rimR[#P.rimR + 1] = l
        if glow then
            local g = tex("BORDER", 1)
            g:SetPoint(e[1], e[2], e[3]); g:SetPoint(e[4], e[5], e[6])
            if e[7] == "top" or e[7] == "bottom" then g:SetHeight(r) else g:SetWidth(r) end
            g:SetBlendMode("ADD")
            g.side = e[7]
            P.glowR[#P.glowR + 1] = g
        end
    end

    function P:SetFill(c, a)
        for _, t in ipairs(self.fillC) do t:SetVertexColor(c[1], c[2], c[3], a) end
        for _, t in ipairs(self.fillR) do t:SetColorTexture(c[1], c[2], c[3], a) end
    end
    function P:SetRim(c, a)
        for _, t in ipairs(self.rimC) do t:SetVertexColor(c[1], c[2], c[3], a) end
        for _, t in ipairs(self.rimR) do t:SetVertexColor(c[1], c[2], c[3], a) end
    end
    function P:SetGlow(c, a)
        for _, t in ipairs(self.glowC) do t:SetVertexColor(c[1], c[2], c[3], a) end
        local on, off = CreateColor(c[1], c[2], c[3], a), CreateColor(c[1], c[2], c[3], 0)
        for _, t in ipairs(self.glowR) do
            t:SetColorTexture(1, 1, 1, 1)
            -- (VERTICAL: the first colour is the bottom; HORIZONTAL: the first is the left)
            if t.side == "top" then t:SetGradient("VERTICAL", off, on)
            elseif t.side == "bottom" then t:SetGradient("VERTICAL", on, off)
            elseif t.side == "left" then t:SetGradient("HORIZONTAL", on, off)
            else t:SetGradient("HORIZONTAL", off, on) end
        end
    end
    return P
end

-- a rounded pill button (the old red / grey squares, 12-25): primary = filled gold (the main action), else outlined.
-- b:SetText(t), b:SetPrimary(on); a disabled one dims (Button:SetEnabled as usual).
function S.Button(parent, text, w, h, primary)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(w, h or 20)
    b.panel = S.Panel(b, math.floor((h or 20) / 2.5), false)
    b.t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.t:SetPoint("LEFT", 6, 0); b.t:SetPoint("RIGHT", -6, 0)
    b.t:SetWordWrap(false)
    b.hl = b:CreateTexture(nil, "HIGHLIGHT")
    b.hl:SetPoint("TOPLEFT", 2, -2); b.hl:SetPoint("BOTTOMRIGHT", -2, 2)
    b.hl:SetColorTexture(1, 1, 1, 0.08)
    function b:SetText(t) self.t:SetText(t) end
    function b:GetText() return self.t:GetText() end
    local function paint(self)
        local on = self:IsEnabled()
        if self.primary then
            self.panel:SetFill(S.GOLD, on and 0.92 or 0.3)
            self.panel:SetRim(S.GOLD, on and 1 or 0.35)
            self.t:SetTextColor(on and 0.1 or 0.5, on and 0.07 or 0.45, on and 0.02 or 0.35)
        else
            self.panel:SetFill(S.NAVY, on and 0.9 or 0.6)
            self.panel:SetRim(S.ICE, on and 0.6 or 0.2)
            self.t:SetTextColor(on and 0.92 or 0.45, on and 0.96 or 0.5, on and 1 or 0.55)
        end
    end
    function b:SetPrimary(on) self.primary = on and true or false; paint(self) end
    b:HookScript("OnEnable", paint)
    b:HookScript("OnDisable", paint)
    b:SetText(text or "")
    b:SetPrimary(primary)
    return b
end

-- a rounded tick box (12-27, the VoidBags parts box): off = navy with the icy rim, on = filled gold with a dark tick
-- (gold = your choice). A real CheckButton: SetChecked / GetChecked / SetEnabled as usual; onClick(self, checked) after
-- a click. size defaults to 16.
function S.Check(parent, size, onClick)
    size = size or 16
    local c = CreateFrame("CheckButton", nil, parent)
    c:SetSize(size, size)
    c.panel = S.Panel(c, math.max(3, math.floor(size / 3)), false)
    c.tick = c:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    c.tick:SetPoint("CENTER", 0, 0)
    c.tick:SetText("\226\156\147")   -- U+2713 check mark
    c.hl = c:CreateTexture(nil, "HIGHLIGHT")
    c.hl:SetPoint("TOPLEFT", 2, -2); c.hl:SetPoint("BOTTOMRIGHT", -2, 2)
    c.hl:SetColorTexture(1, 1, 1, 0.10)
    local function paint(self)
        local on, en = self:GetChecked() and true or false, self:IsEnabled()
        local a = en and 1 or 0.4
        if on then
            self.panel:SetFill(S.GOLD, 0.92 * a); self.panel:SetRim(S.GOLD, a)
        else
            self.panel:SetFill(S.NAVY, 0.9 * a); self.panel:SetRim(S.ICE, 0.7 * a)
        end
        self.tick:SetShown(on)
        self.tick:SetTextColor(0.1, 0.07, 0.02, a)
    end
    hooksecurefunc(c, "SetChecked", paint)
    c:HookScript("OnEnable", paint)
    c:HookScript("OnDisable", paint)
    c:SetScript("OnClick", function(self)
        paint(self)
        if onClick then onClick(self, self:GetChecked() and true or false) end
    end)
    paint(c)
    return c
end
