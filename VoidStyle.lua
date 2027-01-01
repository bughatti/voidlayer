----------------------------------------------------------------------
-- VoidStyle: the old S.* names, now a thin layer over the ONE Void look, the kit (VoidKit.lua; 2027-01-01, the user:
-- "I don't want things hodgepodged"). Every S.* caller gets the kit's panel, pill, tick box and colour tokens from one
-- place; nothing here draws its own look any more. The signatures stay as they were (VoidBags, VoidChat and VoidLayer
-- call them). Every addon carries its own copy; source of truth: wow-addons/_shared/VoidStyle.lua (tools/cmd/sync-libs).
--   S.ICE / S.GOLD / S.NAVY / S.DIM    = K.A / K.GOLD / K.NAVY / K.DIM
--   S.Panel(f, r, glow) -> panel       the kit's rounded box on f (K.Box); panel:SetFill(c, a) / SetRim(c, a) / SetGlow(c, a)
--   S.Button(parent, text, w, h, primary)   K.Button's pill, or K.GoldButton's when primary; SetText / GetText / SetPrimary
--   S.Check(parent, size, onClick)     K.Check's tick box as a real CheckButton (SetChecked / GetChecked / SetEnabled)
--   S.Hairline / S.RefitLines / S.RefitEdges = the kit's
-- The kit is looked up when a function runs (ns.Kit), so the load order of the two files never matters.
----------------------------------------------------------------------
local _, ns = ...
local S = {}
ns.Style = S

local function kit() return ns.Kit end

-- the colours: the kit's tokens (read when asked, so they are the kit's own tables)
local TOKEN = { ICE = "A", GOLD = "GOLD", NAVY = "NAVY", DIM = "DIM" }
setmetatable(S, { __index = function(_, k)
    local K, t = kit(), TOKEN[k]
    if K and t then return K[t] end
end })

function S.Hairline(t, side) return kit().Hairline(t, side) end
function S.RefitLines() local K = kit(); if K and K.RefitLines then K.RefitLines() end end
function S.RefitEdges() local K = kit(); if K and K.RefitEdges then K.RefitEdges() end end

-- the kit's rounded panel on f; returns its painter (SetFill(c, a), SetRim(c, a), SetGlow(c, a)). One per frame.
function S.Panel(f, r, glow)
    kit().Box(f, nil, nil, r or 10, glow)
    return f._box
end

-- a pill button: K.Button's look (row fill, icy rim, brighter on hover), or K.GoldButton's when primary (the one main
-- action). b:SetText(t), b:GetText(), b:SetPrimary(on); a disabled one dims (Button:SetEnabled as usual).
function S.Button(parent, text, w, h, primary)
    local K = kit()
    h = h or 20
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(w, h)
    K.Box(b, nil, nil, 8)
    b.panel = b._box
    b.t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.t:SetPoint("LEFT", 6, 0); b.t:SetPoint("RIGHT", -6, 0)
    b.t:SetWordWrap(false)
    b.text = b.t
    function b:SetText(t) self.t:SetText(t) end
    function b:GetText() return self.t:GetText() end
    local function paint(self)
        local on = self:IsEnabled()
        if self.primary then
            self.panel:SetFill(K.GOLD, on and 1 or 0.3)
            self.panel:SetRim(K.GOLD, on and 1 or 0.35)
            self.t:SetTextColor(on and 0.1 or 0.5, on and 0.07 or 0.45, on and 0.02 or 0.35)
        else
            self.panel:SetFill(K.ROW, on and 1 or 0.6)
            self.panel:SetRim(K.A, (on and (self.hover and 1 or 0.55)) or 0.2)
            self.t:SetTextColor(on and 0.92 or 0.45, on and 0.96 or 0.5, on and 1 or 0.55)
        end
    end
    function b:SetPrimary(on) self.primary = on and true or false; paint(self) end
    b:HookScript("OnEnable", paint)
    b:HookScript("OnDisable", paint)
    b:HookScript("OnEnter", function(self) self.hover = true; paint(self) end)
    b:HookScript("OnLeave", function(self) self.hover = nil; paint(self) end)
    b:SetText(text or "")
    b:SetPrimary(primary)
    return b
end

-- a tick box: K.Check's look (field fill, icy rim; ticked = gold with a dark tick: gold = your choice) on a real
-- CheckButton: SetChecked / GetChecked / SetEnabled as usual; onClick(self, checked) after a click. size defaults to 16.
function S.Check(parent, size, onClick)
    local K = kit()
    size = size or 16
    local c = CreateFrame("CheckButton", nil, parent)
    c:SetSize(size, size)
    K.Box(c, nil, nil, 5)
    c.panel = c._box
    c.tick = c:CreateTexture(nil, "ARTWORK")
    c.tick:SetTexture("Interface\\Buttons\\UI-CheckBox-Check"); c.tick:SetPoint("CENTER"); c.tick:SetSize(size + 2, size + 2)
    local function paint(self)
        local on, en = self:GetChecked() and true or false, self:IsEnabled()
        local a = en and 1 or 0.4
        if on then
            self.panel:SetFill(K.GOLD, a); self.panel:SetRim(K.GOLD, a)
        else
            self.panel:SetFill(K.FIELD, a); self.panel:SetRim(K.A, 0.6 * a)
        end
        self.tick:SetShown(on)
        self.tick:SetVertexColor(0.1, 0.07, 0.02, a)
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
