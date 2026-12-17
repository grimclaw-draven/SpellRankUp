-- SpellRankUp: fly-in animation like learning new spells in Retail. The spell icon appears at the trainer
-- (otherwise in the screen center), flies to the action bar button and makes it flash briefly.
-- Purely visual: runs on our own, unprotected frames and therefore also works in combat.
local _, SR = ...

local POP, HOLD, FLY, FLASH = 0.15, 0.35, 0.55, 0.6 -- seconds: appear, hold, flight, flash
local STAGGER = 0.12                                -- gap between multiple flights
local START_SIZE, END_SIZE = 52, 36

local function SpellTexture(id)
    if C_Spell and C_Spell.GetSpellTexture then
        local ok, tex = pcall(C_Spell.GetSpellTexture, id)
        if ok and tex then return tex end
    end
    if GetSpellTexture then return GetSpellTexture(id) end
end

-- center of a frame in UIParent coordinates
local function CenterOf(frame)
    local x, y = frame:GetCenter()
    if not x then return nil end
    local k = frame:GetEffectiveScale() / UIParent:GetEffectiveScale()
    return x * k, y * k
end

---------------------------------------------------------------------------------------------------
-- Find the button for an action slot: first the default bars, otherwise all frames (bar addons store
-- the slot in .action, ._state_action or in the "action" attribute)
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

-- All action buttons (default bars and bar addons), including invisible ones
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

-- Start point: icon of the selected ability in the trainer window, else the trainer window, else screen center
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
-- Flyer and flash (reusable)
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
        if t < POP then -- appear and pop up
            local p = t / POP
            self:SetAlpha(p)
            Place(x0, y0, START_SIZE * (0.4 + 0.75 * p))
        elseif t < POP + HOLD then -- hold briefly
            self:SetAlpha(1)
            Place(x0, y0, START_SIZE * (1.15 - 0.15 * math.min(1, (t - POP) / 0.1)))
        elseif t < POP + HOLD + FLY then -- fly to the button, shrinking to button size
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
-- Rank via Shift + mouse wheel: arrow and new rank above the button
---------------------------------------------------------------------------------------------------
-- Up: green level-up arrow, rises. Down: orange-red arrow pointing down, sinks. Both pop up,
-- hold briefly and fade; the button flashes. At the end of the ranks (limit): gray, jolts briefly like hitting
-- a stop, without flash.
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

-- up: direction; text: new rank (or "Höchster Rang" at the end); limit: no further rank
function SR.RankPop(button, up, text, limit)
    if SR.db and SR.db.animation == false then return end
    local x, y = CenterOf(button)
    if not x then return end
    local p = GetPop(button)
    p.dir, p.limit = up and 1 or -1, limit and true or false
    p.text:SetText(text or "")
    p.arrow:SetShown(not limit)
    if up then p.arrow:SetTexCoord(0, 1, 0, 1) else p.arrow:SetTexCoord(0, 1, 1, 0) end -- downwards: mirrored
    local r, g, b = 0.35, 1, 0.35
    if limit then r, g, b = 0.75, 0.75, 0.75 elseif not up then r, g, b = 1, 0.45, 0.2 end
    p.arrow:SetVertexColor(r, g, b)
    p.text:SetTextColor(r, g, b)
    p.arrow:ClearAllPoints()
    p.text:ClearAllPoints()
    if limit then
        p.text:SetPoint("CENTER")
    else
        p.text:SetPoint("CENTER", 12, 0) -- arrow to the left of it, both together roughly centered
        p.arrow:SetPoint("RIGHT", p.text, "LEFT", -2, 0)
    end
    local half = (button:GetHeight() or END_SIZE) * button:GetEffectiveScale() / UIParent:GetEffectiveScale() / 2
    -- Both directions above the button on the same track: up rises from the button, down starts where
    -- up ends and sinks back to the button; the stop sits directly above the button. If that does not fit
    -- on screen above (top bar), the same mirrored below the button.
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
        if t < POP_IN then -- pop up
            local q = t / POP_IN
            scale, alpha = 0.6 + 0.55 * q, q
        elseif t < POP_IN + 0.1 then
            scale = 1.15 - 1.5 * (t - POP_IN)
        end
        local rest = math.max(0, (t - 0.35) / (POP_TIME - 0.35)) -- then drift and fade
        if self.limit then
            dx = math.sin(t * 45) * 4 * (1 - t / POP_TIME) -- stop: back and forth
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

-- placed = { [slot] = spell ID }; one flight per visible button, slightly staggered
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
