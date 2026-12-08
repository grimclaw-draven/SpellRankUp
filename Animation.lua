-- SpellRankUp: Flug-Animation wie beim Lernen neuer Zauber in Retail. Das Zaubersymbol erscheint am Lehrer
-- (sonst in der Bildschirmmitte), fliegt zum Knopf auf der Aktionsleiste und lässt ihn kurz aufleuchten.
-- Rein optisch: läuft über eigene, nicht geschützte Frames und funktioniert deshalb auch im Kampf.
local _, SR = ...

local POP, HOLD, FLY, FLASH = 0.15, 0.35, 0.55, 0.6 -- Sekunden: Auftauchen, Stehen, Flug, Aufleuchten
local STAGGER = 0.12                                -- Abstand zwischen mehreren Flügen
local START_SIZE, END_SIZE = 52, 36

local function SpellTexture(id)
    if C_Spell and C_Spell.GetSpellTexture then
        local ok, tex = pcall(C_Spell.GetSpellTexture, id)
        if ok and tex then return tex end
    end
    if GetSpellTexture then return GetSpellTexture(id) end
end

-- Mittelpunkt eines Frames in UIParent-Koordinaten
local function CenterOf(frame)
    local x, y = frame:GetCenter()
    if not x then return nil end
    local k = frame:GetEffectiveScale() / UIParent:GetEffectiveScale()
    return x * k, y * k
end

---------------------------------------------------------------------------------------------------
-- Knopf zu einem Aktionsplatz finden: erst die Standardleisten, sonst alle Frames (Leisten-Addons speichern
-- den Platz in .action, ._state_action oder im Attribut "action")
---------------------------------------------------------------------------------------------------
local BAR_BUTTONS = { "ActionButton", "MultiBarBottomLeftButton", "MultiBarBottomRightButton", "MultiBarRightButton",
    "MultiBarLeftButton", "MultiBar5Button", "MultiBar6Button", "MultiBar7Button" }

local function SlotOf(b)
    local slot = rawget(b, "action") or rawget(b, "_state_action")
    if type(slot) ~= "number" and b.GetAttribute then
        local ok, a = pcall(b.GetAttribute, b, "action")
        if ok then slot = tonumber(a) end
    end
    if b.GetName and (b:GetName() or ""):match("^ActionButton%d+$") and ActionButton_GetPagedID then
        local ok, paged = pcall(ActionButton_GetPagedID, b)
        if ok and type(paged) == "number" then slot = paged end
    end
    return type(slot) == "number" and slot or nil
end

local function Usable(b) return b.IsVisible and b:IsVisible() and b.GetCenter and b:GetCenter() end
SR.SlotOf = SlotOf

-- Alle Aktionsknöpfe (Standardleisten und Leisten-Addons), auch unsichtbare
function SR.ActionButtons()
    local list, seen = {}, {}
    local function Add(b)
        if type(b) == "table" and not seen[b] and SlotOf(b) then seen[b] = true; list[#list + 1] = b end
    end
    for _, prefix in ipairs(BAR_BUTTONS) do
        for i = 1, 12 do Add(_G[prefix .. i]) end
    end
    if EnumerateFrames then
        local f = EnumerateFrames()
        while f do
            if type(f) == "table" and (rawget(f, "action") or rawget(f, "_state_action")) then Add(f) end
            f = EnumerateFrames(f)
        end
    end
    return list
end

function SR.ButtonFor(slot)
    for _, prefix in ipairs(BAR_BUTTONS) do
        for i = 1, 12 do
            local b = _G[prefix .. i]
            if b and SlotOf(b) == slot and Usable(b) then return b end
        end
    end
    if EnumerateFrames then
        local f = EnumerateFrames()
        while f do
            if type(f) == "table" and (rawget(f, "action") or rawget(f, "_state_action")) and SlotOf(f) == slot and Usable(f) then
                return f
            end
            f = EnumerateFrames(f)
        end
    end
end

-- Startpunkt: Symbol der gewählten Fähigkeit im Lehrerfenster, sonst das Lehrerfenster, sonst Bildschirmmitte
local function StartPoint()
    for _, name in ipairs({ "ClassTrainerSkillIcon", "ClassTrainerFrame" }) do
        local f = _G[name]
        if f and f.IsVisible and f:IsVisible() then
            local x, y = CenterOf(f)
            if x then return x, y end
        end
    end
    local w, h = UIParent:GetWidth(), UIParent:GetHeight()
    return w / 2, h * 0.6
end

---------------------------------------------------------------------------------------------------
-- Flieger und Aufleuchten (wiederverwendbar)
---------------------------------------------------------------------------------------------------
local flyers, flashes = {}, {}

local function GetFlyer()
    for _, f in ipairs(flyers) do if not f.busy then return f end end
    local f = CreateFrame("Frame", nil, UIParent)
    f:SetFrameStrata("TOOLTIP")
    f.icon = f:CreateTexture(nil, "ARTWORK")
    f.icon:SetAllPoints()
    f.glow = f:CreateTexture(nil, "OVERLAY")
    f.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    f.glow:SetBlendMode("ADD")
    f.glow:SetPoint("CENTER")
    flyers[#flyers + 1] = f
    return f
end

local function Flash(button)
    local fl = flashes[button]
    if not fl then
        fl = CreateFrame("Frame", nil, button)
        fl:SetAllPoints()
        fl:SetFrameLevel((button.GetFrameLevel and button:GetFrameLevel() or 1) + 5)
        fl.tex = fl:CreateTexture(nil, "OVERLAY")
        fl.tex:SetTexture("Interface\\Buttons\\CheckButtonHilight")
        fl.tex:SetBlendMode("ADD")
        fl.tex:SetAllPoints()
        flashes[button] = fl
    end
    fl.t = 0
    fl:SetAlpha(1)
    fl:Show()
    fl:SetScript("OnUpdate", function(self, elapsed)
        self.t = self.t + elapsed
        local p = self.t / FLASH
        if p >= 1 then self:Hide(); self:SetScript("OnUpdate", nil) return end
        self:SetAlpha(1 - p)
    end)
end

local function Ease(p) return p < 0.5 and 2 * p * p or 1 - (-2 * p + 2) ^ 2 / 2 end

local function Fly(spellID, button, delay)
    local tex = SpellTexture(spellID)
    local x0, y0 = StartPoint()
    local x1, y1 = CenterOf(button)
    if not tex or not x0 or not x1 then return end
    local endSize = math.max(20, math.min(64, (button:GetWidth() or END_SIZE) * button:GetEffectiveScale() / UIParent:GetEffectiveScale()))
    local f = GetFlyer()
    f.busy = true
    f.icon:SetTexture(tex)
    f.t = -(delay or 0)
    f:SetAlpha(0)
    f:Show()
    local function Place(x, y, size)
        f:ClearAllPoints()
        f:SetPoint("CENTER", UIParent, "BOTTOMLEFT", x, y)
        f:SetSize(size, size)
        f.glow:SetSize(size * 1.8, size * 1.8)
    end
    Place(x0, y0, START_SIZE * 0.4)
    f:SetScript("OnUpdate", function(self, elapsed)
        self.t = self.t + elapsed
        local t = self.t
        if t < 0 then return end
        if t < POP then -- auftauchen und aufploppen
            local p = t / POP
            self:SetAlpha(p)
            Place(x0, y0, START_SIZE * (0.4 + 0.75 * p))
        elseif t < POP + HOLD then -- kurz stehen
            self:SetAlpha(1)
            Place(x0, y0, START_SIZE * (1.15 - 0.15 * math.min(1, (t - POP) / 0.1)))
        elseif t < POP + HOLD + FLY then -- zum Knopf fliegen, dabei auf Knopfgröße schrumpfen
            local p = Ease((t - POP - HOLD) / FLY)
            Place(x0 + (x1 - x0) * p, y0 + (y1 - y0) * p, START_SIZE + (endSize - START_SIZE) * p)
        else
            Place(x1, y1, endSize)
            self:Hide()
            self:SetScript("OnUpdate", nil)
            self.busy = false
            Flash(button)
        end
    end)
end

---------------------------------------------------------------------------------------------------
-- Rang per Umschalt + Mausrad: Pfeil und neuer Rang über dem Knopf
---------------------------------------------------------------------------------------------------
-- Hoch: grüner Level-Up-Pfeil, steigt auf. Runter: orangeroter Pfeil nach unten, sinkt ab. Beide ploppen auf,
-- stehen kurz und verblassen; der Knopf leuchtet auf. Am Ende der Ränge (limit): grau, ruckelt kurz wie ein
-- Anschlag, ohne Aufleuchten.
local POP_TIME, POP_IN, POP_MOVE = 0.9, 0.12, 22
local ARROW = "Interface\\AddOns\\SpellRankUp\\Media\\LevelUp"
local pops = {}

local function GetPop(button)
    local p = pops[button]
    if p then return p end
    p = CreateFrame("Frame", nil, UIParent)
    p:SetFrameStrata("TOOLTIP")
    p:SetSize(120, 30)
    p.arrow = p:CreateTexture(nil, "OVERLAY")
    p.arrow:SetTexture(ARROW)
    p.arrow:SetSize(22, 22)
    p.text = p:CreateFontString(nil, "OVERLAY", "NumberFontNormalLarge")
    p.text:SetShadowOffset(1, -1)
    pops[button] = p
    return p
end

-- up: Richtung; text: neuer Rang (oder „Höchster Rang“ am Ende); limit: kein weiterer Rang
function SR.RankPop(button, up, text, limit)
    if SR.db and SR.db.animation == false then return end
    local x, y = CenterOf(button)
    if not x then return end
    local p = GetPop(button)
    p.dir, p.limit = up and 1 or -1, limit and true or false
    p.text:SetText(text or "")
    p.arrow:SetShown(not limit)
    if up then p.arrow:SetTexCoord(0, 1, 0, 1) else p.arrow:SetTexCoord(0, 1, 1, 0) end -- nach unten: gespiegelt
    local r, g, b = 0.35, 1, 0.35
    if limit then r, g, b = 0.75, 0.75, 0.75 elseif not up then r, g, b = 1, 0.45, 0.2 end
    p.arrow:SetVertexColor(r, g, b)
    p.text:SetTextColor(r, g, b)
    p.arrow:ClearAllPoints()
    p.text:ClearAllPoints()
    if limit then
        p.text:SetPoint("CENTER")
    else
        p.text:SetPoint("CENTER", 12, 0) -- Pfeil links daneben, beide zusammen etwa mittig
        p.arrow:SetPoint("RIGHT", p.text, "LEFT", -2, 0)
    end
    local half = (button:GetHeight() or END_SIZE) * button:GetEffectiveScale() / UIParent:GetEffectiveScale() / 2
    -- Beide Richtungen über dem Knopf auf derselben Strecke: hoch steigt vom Knopf auf, runter startet dort,
    -- wo hoch endet, und sinkt zum Knopf zurück; der Anschlag steht direkt über dem Knopf. Passt das oben
    -- nicht auf den Bildschirm (oberste Leiste), dasselbe gespiegelt unter dem Knopf.
    local baseY
    local above, screen = y + half + 6, UIParent:GetHeight() or 768
    if above + POP_MOVE + 18 <= screen then
        baseY = (up or limit) and above or above + POP_MOVE
    else
        local below = y - half - 6
        baseY = (up and not limit) and below - POP_MOVE or below
    end
    p.t = 0
    p:SetAlpha(0)
    p:Show()
    p:SetScript("OnUpdate", function(self, elapsed)
        self.t = self.t + elapsed
        local t = self.t
        if t >= POP_TIME then self:Hide(); self:SetScript("OnUpdate", nil) return end
        local dx, dy, scale, alpha = 0, 0, 1, 1
        if t < POP_IN then -- aufploppen
            local q = t / POP_IN
            scale, alpha = 0.6 + 0.55 * q, q
        elseif t < POP_IN + 0.1 then
            scale = 1.15 - 1.5 * (t - POP_IN)
        end
        local rest = math.max(0, (t - 0.35) / (POP_TIME - 0.35)) -- danach wandern und verblassen
        if self.limit then
            dx = math.sin(t * 45) * 4 * (1 - t / POP_TIME) -- Anschlag: hin und her
        else
            dy = self.dir * POP_MOVE * rest
        end
        alpha = alpha * (1 - rest * rest)
        self:SetScale(scale)
        self:SetAlpha(alpha)
        self:ClearAllPoints()
        self:SetPoint("CENTER", UIParent, "BOTTOMLEFT", (x + dx) / scale, (baseY + dy) / scale)
    end)
    if not limit then Flash(button) end
end

-- placed = { [Platz] = Zauber-ID }; je sichtbarem Knopf ein Flug, leicht versetzt
function SR.Animate(placed)
    local slots = {}
    for slot in pairs(placed) do slots[#slots + 1] = slot end
    table.sort(slots)
    local n = 0
    for _, slot in ipairs(slots) do
        local button = SR.ButtonFor(slot)
        if button then
            Fly(placed[slot], button, n * STAGGER)
            n = n + 1
        end
    end
    return n
end
