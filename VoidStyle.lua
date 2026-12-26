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
-- corner, then its texture coords (the pieces are drawn for the top-left corner)
local CORNERS = { { "TOPLEFT", 0, 1, 0, 1 }, { "TOPRIGHT", 1, 0, 0, 1 }, { "BOTTOMLEFT", 0, 1, 1, 0 }, { "BOTTOMRIGHT", 1, 0, 1, 0 } }

-- a rounded panel on frame f: fill, a 1 px rim and (glow = true) the glow fading inward from it; r = the corner radius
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
        l:SetPoint(e[1], e[2], e[3]); l:SetPoint(e[4], e[5], e[6])
        if e[7] == "top" or e[7] == "bottom" then l:SetHeight(1) else l:SetWidth(1) end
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
        for _, t in ipairs(self.rimR) do t:SetColorTexture(c[1], c[2], c[3], a) end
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
