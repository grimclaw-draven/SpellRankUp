-- SpellRankUp: Anzeige im Zauberbuch.
--   * Glow mit Level-Up-Pfeil auf jedem bekannten Zauber, dessen nächster Rang beim Lehrer bereitliegt
--     (nicht bei „nicht lernen“).
--   * Tab hinter den Reitern des Buchs; öffnet eine eigene Buchseite: je Stufe ein Abschnitt an einer
--     Zeitleiste (gelernt, jetzt lernbar, später) mit Preisen, darunter „nicht lernen“. Die Zeitleiste ist
--     bis zur erreichten Stufe grün und in der laufenden so weit gelb, wie Stufe und XP reichen.
--   * Zähler der jetzt lernbaren Ränge am Tab, Blizzards Hinweis-Symbol am Zauberbuch-Knopf im Menü.
-- Forevers Zauberbuch (PlayerSpellsFrame.SpellBookFrame, Blizzard_PlayerSpells, lädt bei Bedarf). Keine
-- Blizzard-Funktion wird aufgerufen, die das Buch verändert, und kein Feld gesetzt (sonst wäre das Zaubern
-- aus dem Buch gefährdet): nur eigene Frames, Post-Hooks, Durchsichtigkeit und die Breite des Suchfelds.
local _, SR = ...
local L = SR.L
local Try = function(...) return SR.Try(...) end

local MEDIA = "Interface\\AddOns\\SpellRankUp\\Media\\"

local function HasAtlas(name)
    return C_Texture and Try(C_Texture.GetAtlasInfo, name) ~= nil
end

---------------------------------------------------------------------------------------------------
-- Glow mit Level-Up-Pfeil
---------------------------------------------------------------------------------------------------
local markers, used = {}, 0

local function MakeMarker()
    local m = CreateFrame("Frame", nil, UIParent)
    m:EnableMouse(false)
    m.glow = m:CreateTexture(nil, "OVERLAY")
    m.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    m.glow:SetBlendMode("ADD")
    m.glow:SetVertexColor(0.45, 1, 0.45)
    m.glow:SetPoint("CENTER")
    m.arrow = m:CreateTexture(nil, "OVERLAY", nil, 2)
    m.arrow:SetTexture(MEDIA .. "LevelUp")
    m.arrow:SetSize(18, 18)
    m.arrow:SetPoint("BOTTOMRIGHT", m, "BOTTOMRIGHT", 4, -4)
    m.t = 0
    m:SetScript("OnUpdate", function(self, elapsed)
        self.t = (self.t + elapsed) % 1.6
        local p = self.t / 1.6
        local a = 0.55 + 0.45 * math.abs(1 - 2 * p) -- pulsieren
        self.glow:SetAlpha(a)
    end)
    return m
end

local function HideMarkers()
    for _, m in ipairs(markers) do m:Hide() end
    used = 0
end

-- icon: der Frame des Zaubersymbols (Knopf)
local function Mark(icon, item)
    used = used + 1
    local m = markers[used]
    if not m then m = MakeMarker(); markers[used] = m end
    m:SetParent(icon)
    m:ClearAllPoints()
    m:SetAllPoints(icon)
    m:SetFrameLevel((icon.GetFrameLevel and icon:GetFrameLevel() or 1) + 10)
    local w = icon.GetWidth and icon:GetWidth() or 36
    m.glow:SetSize(w * 1.9, w * 1.9)
    m.item = item
    m:Show()
end

---------------------------------------------------------------------------------------------------
-- Zähler am Tab: roter Kreis mit der Zahl der jetzt lernbaren Ränge
---------------------------------------------------------------------------------------------------
-- Die Ziffern sind eine eigene Grafik (Media/Digits, 16 Felder), damit sie unabhängig von der Schrift genau in
-- der Mitte sitzen. Ohne Einrasten auf ganze Pixel, sonst wären Kreis und Ziffer verschieden gerundet.
local BADGE, DIGIT_W, DIGIT_H, DIGIT_STEP = 18, 7, 14, 6.5

local function Unsnap(texture)
    Try(texture.SetSnapToPixelGrid, texture, false)
    Try(texture.SetTexelSnappingBias, texture, 0)
end

local function MakeBadge(parent)
    local b = CreateFrame("Frame", nil, parent)
    b:SetSize(BADGE, BADGE)
    b:SetFrameLevel((parent:GetFrameLevel() or 1) + 5)
    local circle = b:CreateTexture(nil, "ARTWORK")
    circle:SetTexture(MEDIA .. "Dot")
    circle:SetVertexColor(0.8, 0.1, 0.05)
    circle:SetAllPoints()
    Unsnap(circle)
    b.digits = {}
    for i = 1, 2 do
        local d = b:CreateTexture(nil, "OVERLAY")
        d:SetTexture(MEDIA .. "Digits")
        d:SetSize(DIGIT_W, DIGIT_H)
        Unsnap(d)
        b.digits[i] = d
    end
    b:Hide()
    return b
end

local function SetBadge(b, count)
    b.value = math.min(count, 99)
    local text = tostring(b.value)
    for i, d in ipairs(b.digits) do
        local n = tonumber(text:sub(i, i))
        d:SetShown(n ~= nil)
        if n then
            d:SetTexCoord(n / 16, (n + 1) / 16, 0, 1)
            d:ClearAllPoints()
            d:SetPoint("CENTER", b, "CENTER", (i - (#text + 1) / 2) * DIGIT_STEP, 0)
        end
    end
    b:SetShown(count > 0)
end

---------------------------------------------------------------------------------------------------
-- Zauberbuch-Knopf im Menü: Blizzards Hinweis-Symbol (wie am Shop), solange etwas lernbar ist
---------------------------------------------------------------------------------------------------
-- Grafik, Größe und Lage wie MainMenuBarMicroButtonNotificationTemplate, aber ein eigener Frame: Blizzards
-- eigener Hinweis am Knopf (NotificationOverlay) bleibt unberührt.
local microNotice
local function UpdateMicroNotice()
    local button = _G.SpellbookMicroButton
    if not button then return end
    if not microNotice then
        microNotice = CreateFrame("Frame", nil, button)
        microNotice:SetAllPoints(button)
        microNotice:SetFrameLevel((button:GetFrameLevel() or 1) + 60)
        microNotice.mark = microNotice:CreateTexture(nil, "OVERLAY")
        microNotice.mark:SetAtlas("UI-HUD-MicroMenu-Communities-Icon-Notification")
        microNotice.mark:SetSize(21, 21)
        microNotice.mark:SetPoint("TOP", microNotice, "TOP", 0, 6)
        SR.microNotice = microNotice
    end
    local plan = SR.TrainingPlan()
    microNotice:SetShown(plan ~= nil and #plan.ready > 0)
end
table.insert(SR.trainingListeners, UpdateMicroNotice)

---------------------------------------------------------------------------------------------------
-- Zauberknöpfe im Buch finden
---------------------------------------------------------------------------------------------------
-- Sichtbare Zauberknöpfe: { { Knopf, spellID } }. Gesucht wird unter dem Buch nach Frames, die Blizzard mit
-- ihrem Zauber beschriftet (spellBookItemInfo); der Knopf mit dem Symbol ist deren .Button.
local MAX_DEPTH = 6
local function FindSpells(frame, out, depth)
    if depth > MAX_DEPTH or not frame:IsShown() then return end
    local info = rawget(frame, "spellBookItemInfo")
    local id = type(info) == "table" and (info.spellID or info.actionID) or nil
    if type(id) == "number" then
        out[#out + 1] = { rawget(frame, "Button") or frame, id }
        return
    end
    for _, child in ipairs({ frame:GetChildren() }) do FindSpells(child, out, depth + 1) end
end

local function InSearch(book) return Try(book.IsInSearchResultsMode, book) and true or false end

-- Forevers Zauberbuch, wenn es offen ist
local function OpenBook()
    local psf = _G.PlayerSpellsFrame
    local book = psf and psf.SpellBookFrame
    if book and book:IsVisible() and book.PagedSpellsFrame and book.CategoryTabSystem then return book end
end

---------------------------------------------------------------------------------------------------
-- Inhalt der Seite
---------------------------------------------------------------------------------------------------
-- Liegt das jetzt Lernbare auf mehreren Stufen? Nur dann steht oben auch die Gesamtsumme.
local function SeveralLevels(offers)
    return #offers > 1 and offers[1].level ~= offers[#offers].level
end

-- Zeilen der Seite: oben eine Zeile, die die gelernten Ränge ein- und ausblendet, dann je Stufe ein Abschnitt:
--   { learned = Anzahl, shown = gelernte Ränge eingeblendet, from = Stufe, ab der die Zeitleiste hier zählt }
--   { level, status = "learned" | "ready" | "later", price, collapsed }   Kopf einer Stufe
--   { item = Eintrag aus dem Plan, status }                               ein Rang
--   { skipped = Anzahl }                                                  Kopf von „nicht lernen“
-- collapsed: [Stufe] = true für eingeklappte Stufen
function SR.PageLines(plan, showLearned, collapsed)
    local lines = {}
    if not plan then return lines end
    local segments, byLevel = {}, {}
    local function Put(list, open)
        for _, offer in ipairs(list) do
            local seg = byLevel[offer.level]
            if not seg then
                seg = { level = offer.level, offers = {}, open = {} }
                byLevel[offer.level] = seg
                segments[#segments + 1] = seg
            end
            seg.offers[#seg.offers + 1] = offer
            if open then seg.open[#seg.open + 1] = offer end
        end
    end
    if #plan.learned > 0 then lines[1] = { learned = #plan.learned, shown = showLearned, status = "learned" } end
    if showLearned then Put(plan.learned, false) end
    Put(plan.ready, true)
    Put(plan.upcoming, true)
    table.sort(segments, function(a, b) return a.level < b.level end)
    if lines[1] then
        -- ausgeblendet: die Zeitleiste läuft von der letzten gelernten Stufe zur ersten gezeigten
        lines[1].from = 0
        for _, offer in ipairs(plan.learned) do
            if not segments[1] or offer.level < segments[1].level then
                lines[1].from = math.max(lines[1].from, offer.level)
            end
        end
    end
    for _, seg in ipairs(segments) do
        local status = #seg.open == 0 and "learned" or (seg.level <= plan.level and "ready" or "later")
        local closed = collapsed and collapsed[seg.level] or false
        lines[#lines + 1] = { level = seg.level, status = status, price = SR.Price(seg.open), cost = SR.Sum(seg.open), collapsed = closed }
        if not closed then
            for _, offer in ipairs(seg.offers) do lines[#lines + 1] = { item = offer, status = status } end
        end
    end
    if #plan.skipped > 0 then
        lines[#lines + 1] = { skipped = #plan.skipped }
        for _, offer in ipairs(plan.skipped) do lines[#lines + 1] = { item = offer } end
    end
    return lines
end

---------------------------------------------------------------------------------------------------
-- Buchseite
---------------------------------------------------------------------------------------------------
-- Die Seite liegt genau über Blizzards Seiten (PagedSpellsFrame). Solange sie offen ist, sind die nur
-- durchsichtig; das Pergament gehört zum Buch dahinter und bleibt zu sehen. Die Seite fängt alle Klicks ab.
local HEAD_H, ROW_H, ICON = 30, 40, 32
local PROGRESS_H = 70 -- Fortschrittszeile auf einer sonst leeren laufenden Strecke
local BOTTOM = 50 -- Rand unten
local MAX_SKIPPED = 4 -- so viele Zauber zeigt der feste Bereich „nicht lernen“ auf einmal
local WIDE = 800  -- ab dieser Breite ist das Buch aufgeschlagen (zwei Seiten)
local COLORS = { learned = { 0.25, 0.5, 0.14 }, ready = { 0.95, 0.65, 0.05 }, later = { 0.5, 0.4, 0.28 } }
local INK = { 0.2, 0.12, 0.06 }

local page, openedAt
local pageOpen = false
local progress = 0 -- Stufe und Anteil der XP bis zur nächsten (12,5 = Stufe 12, halb voll)
local rows, strip = {}, {}
local collapsed = {}

local function ReadProgress(plan)
    local xp, max = Try(UnitXP, "player"), Try(UnitXPMax, "player")
    -- direkt nach dem Stufenaufstieg gehören die XP noch zur alten Stufe
    if UnitLevel("player") ~= plan.level or type(xp) ~= "number" or type(max) ~= "number" or max <= 0 then
        return plan.level
    end
    return plan.level + math.max(0, math.min(xp / max, 0.999))
end

local function IsHead(line) return not line.item and not line.progress end

local function LineHeight(line)
    return line.item and ROW_H or line.progress and PROGRESS_H or HEAD_H
end

-- Steht auf der laufenden Strecke nichts (gelernte Ränge ausgeblendet oder Stufe eingeklappt), wäre der
-- gelbe Fortschritt dort winzig: dann kommt eine Zeile { progress = Stufe + XP-Anteil } dazwischen.
function SR.AddProgress(lines, at)
    for i = 1, #lines - 1 do
        local line, nextLine = lines[i], lines[i + 1]
        if line.status and nextLine.status and IsHead(line) and IsHead(nextLine) then
            local from, to = line.level or line.from or 0, nextLine.level
            if from <= at and at < to then
                table.insert(lines, i + 1, { progress = at, status = line.status })
                return
            end
        end
    end
end

-- Striche der Zeitleiste je Zeile: { [Zeile] = { { top, height, done, filled }, … } } (von oben, in Einheiten).
-- Die Strecke zwischen zwei Stufen-Punkten ist der Weg von der einen Stufe zur nächsten: done = die nächste
-- Stufe ist erreicht (grün), filled = so viel davon ist geschafft (gelb), der Rest steht noch aus. Unter der
-- letzten Stufe geht es nicht weiter: dort zählt, ob sie selbst erreicht ist.
function SR.Timeline(lines, at)
    local parts, heads = {}, {}
    for i, line in ipairs(lines) do
        if line.status and IsHead(line) then heads[#heads + 1] = i end
    end
    for n, first in ipairs(heads) do
        local nextHead = heads[n + 1]
        local from = lines[first].level or lines[first].from or 0
        local rowCount, rowsHeight = 0, 0
        while true do
            local line = lines[first + rowCount + 1]
            if not line or not line.status or IsHead(line) then break end
            rowCount = rowCount + 1
            rowsHeight = rowsHeight + LineHeight(line)
        end
        local total = HEAD_H / 2 + rowsHeight + (nextHead and HEAD_H / 2 or 0)
        local share
        if nextHead then
            local to = lines[nextHead].level
            share = (at >= to or to <= from) and (at >= to and 1 or 0) or math.max(0, (at - from) / (to - from))
        else
            share = at >= from and 1 or 0
        end
        local reach, pos = share * total, 0
        local function Put(index, top, height)
            parts[index] = parts[index] or {}
            table.insert(parts[index], {
                top = top, height = height, done = share >= 1,
                filled = share >= 1 and 0 or math.max(0, math.min(reach - pos, height)),
            })
            pos = pos + height
        end
        -- unter der letzten Stufe ohne Ränge (eingeklappt) kein Strich
        if nextHead or rowCount > 0 then Put(first, HEAD_H / 2, HEAD_H / 2) end
        for i = 1, rowCount do Put(first + i, 0, LineHeight(lines[first + i])) end
        if nextHead then Put(nextHead, 0, HEAD_H / 2) end
    end
    return parts
end

local function Ink()
    if SPELLBOOK_FONT_COLOR and SPELLBOOK_FONT_COLOR.GetRGB then
        local r, g, b = SPELLBOOK_FONT_COLOR:GetRGB()
        if r then return r, g, b end
    end
    return INK[1], INK[2], INK[3]
end

local function Text(parent, font, justify)
    local f = parent:CreateFontString(nil, "ARTWORK", font)
    f:SetTextColor(Ink())
    f:SetJustifyH(justify or "LEFT")
    return f
end

-- Kopf einer Stufe: was bis hierhin insgesamt zu lernen ist, und das eigene Gold
local function LevelOnEnter(self)
    local plan = SR.TrainingPlan()
    if not plan then return end
    local upTo = {}
    for _, key in ipairs({ "ready", "upcoming" }) do
        for _, offer in ipairs(plan[key]) do
            if offer.level <= self.level then upTo[#upTo + 1] = offer end
        end
    end
    local price = SR.Price(upTo)
    if price == "" then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(L["Stufe %d"]:format(self.level))
    GameTooltip:AddLine(L["Bis hierhin insgesamt: %s"]:format(SR.Afford(price, SR.Sum(upTo))), 1, 1, 1)
    GameTooltip:AddLine(L["Dein Gold: %s"]:format(SR.Coins(SR.Money())), 1, 1, 1)
    GameTooltip:Show()
end

local function ItemOnEnter(self)
    local item = self.item
    if not item then
        if self.level then LevelOnEnter(self) end
        return
    end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    if not pcall(GameTooltip.SetSpellByID, GameTooltip, item.rank.spellID) then
        GameTooltip:SetText(SR.SpellLabel(item.spell, item.rank.spellID))
    end
    GameTooltip:Show()
end

-- Schlüssel des Zaubers für den Hinweis „Rechtsklick: …“ im Tooltip (bei gelernten Rängen keiner)
local function HintSpell(self)
    return self.item and not self.item.learned and self.item.spell.id or nil
end

local function ItemOnLeave() GameTooltip:Hide() end

local function ItemOnClick(self, button)
    if self.learned then
        SR.db.learnedOpen = not SR.db.learnedOpen
        page.offset = 0
        SR.RenderPage()
    elseif self.skipped then
        SR.db.skippedOpen = not SR.db.skippedOpen
        page.skipOffset = 0
        SR.RenderPage()
    elseif self.level then
        collapsed[self.level] = not collapsed[self.level] or nil
        SR.RenderPage()
    elseif button == "RightButton" and self.item and not self.item.learned then
        GameTooltip:Hide()
        SR.ToggleSkip(self.item.spell)
    end
end

-- Gelernte Ränge lassen sich wie auf Blizzards Seiten auf die Aktionsleisten ziehen (passive nicht). Nicht im
-- Kampf: dort kann das Spiel Addons das sperren; statt eines Fehlers kommt die Meldung des Spiels.
local function ItemOnDragStart(self)
    local item = self.item
    if not (item and item.learned) or item.spell.pet then return end -- Tierfähigkeiten wirkt das Tier
    local id = item.rank.spellID
    local passive = C_Spell and Try(C_Spell.IsSpellPassive, id)
    if passive then return end
    if InCombatLockdown() then
        if UIErrorsFrame and ERR_NOT_IN_COMBAT then UIErrorsFrame:AddMessage(ERR_NOT_IN_COMBAT, 1, 0.1, 0.1) end
        return
    end
    GameTooltip:Hide()
    Try(C_Spell and C_Spell.PickupSpell or PickupSpell, id)
end

-- Eine Zeile kann Kopf einer Stufe oder ein Rang sein; Render zeigt, was gebraucht wird
local function Row(i)
    local r = rows[i]
    if r then return r end
    r = CreateFrame("Button", nil, page)
    r:SetFrameLevel((page:GetFrameLevel() or 1) + 5) -- über dem festen Bereich unten (page.footer)
    r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    r:RegisterForDrag("LeftButton")
    r:SetScript("OnDragStart", ItemOnDragStart)
    r:SetScript("OnEnter", ItemOnEnter)
    SR.AddSkipHint(r, HintSpell)
    SR.AddGainHint(r, function(self) return self.gainOffer end)
    r:SetScript("OnLeave", ItemOnLeave)
    r:SetScript("OnClick", ItemOnClick)
    local hl = r:CreateTexture(nil, "HIGHLIGHT")
    hl:SetPoint("TOPLEFT", 22, 0)
    hl:SetPoint("BOTTOMRIGHT")
    hl:SetColorTexture(0.35, 0.2, 0.05, 0.1)
    -- Zeitleiste
    r.bars = {}
    for k = 1, 2 do -- über und unter dem Punkt; je ein Strich und darauf der geschaffte Teil
        local bar = { base = r:CreateTexture(nil, "BACKGROUND"), fill = r:CreateTexture(nil, "BACKGROUND", nil, 1) }
        bar.base:SetWidth(2)
        bar.fill:SetWidth(2)
        bar.fill:SetColorTexture(COLORS.ready[1], COLORS.ready[2], COLORS.ready[3], 1)
        r.bars[k] = bar
    end
    r.dot = r:CreateTexture(nil, "ARTWORK")
    r.dot:SetTexture(MEDIA .. "Dot")
    r.dot:SetSize(12, 12)
    r.dot:SetPoint("CENTER", r, "LEFT", 10, 0)
    -- Kopf einer Stufe
    r.head = Text(r, "SystemFont_Med3")
    r.head:SetPoint("LEFT", 28, 0)
    r.toggle = Text(r, "SystemFont_Med3", "RIGHT")
    r.toggle:SetPoint("RIGHT", -2, 0)
    r.status = Text(r, "SystemFont_Med1", "RIGHT")
    r.status:SetPoint("RIGHT", -20, 0)
    r.rule = r:CreateTexture(nil, "ARTWORK")
    r.rule:SetHeight(1)
    r.rule:SetPoint("LEFT", r.head, "RIGHT", 8, 0)
    r.rule:SetPoint("RIGHT", r.status, "LEFT", -8, 0)
    r.rule:SetColorTexture(0.35, 0.22, 0.1, 0.35)
    -- Rang
    r.border = r:CreateTexture(nil, "BACKGROUND", nil, 1)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(ICON, ICON)
    r.icon:SetPoint("LEFT", 34, 0)
    r.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    r.name = Text(r, "SystemFont_Med3")
    r.name:SetWordWrap(false)
    r.sub = Text(r, "SystemFont_Med1")
    r.badge = r:CreateTexture(nil, "BACKGROUND", nil, 2)
    r.badge:SetColorTexture(0.2, 0.42, 0.12, 0.9)
    r.badgeText = Text(r, "SystemFont_Small")
    r.badgeText:SetTextColor(1, 0.95, 0.7)
    r.badge:SetPoint("TOPLEFT", r.badgeText, "TOPLEFT", -4, 2)
    r.badge:SetPoint("BOTTOMRIGHT", r.badgeText, "BOTTOMRIGHT", 4, -2)
    r.note = Text(r, "SystemFont_Med1", "RIGHT")
    r.note:SetPoint("RIGHT", -4, 0)
    r.check = r:CreateTexture(nil, "ARTWORK")
    r.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
    r.check:SetSize(18, 18)
    r.check:SetPoint("RIGHT", -4, 0)
    rows[i] = r
    return r
end

local function DrawBars(r, parts)
    for k, bar in ipairs(r.bars) do
        local part = parts and parts[k]
        bar.base:SetShown(part ~= nil)
        bar.fill:SetShown(part ~= nil and part.filled > 0)
        if part then
            local color = part.done and COLORS.learned or COLORS.later
            bar.base:SetColorTexture(color[1], color[2], color[3], part.done and 1 or 0.6)
            bar.base:SetPoint("TOPLEFT", 9, -part.top)
            bar.base:SetHeight(part.height)
            bar.fill:SetPoint("TOPLEFT", 9, -part.top)
            bar.fill:SetHeight(math.max(part.filled, 0.1))
        end
    end
end

local function FillHead(r, line)
    local color = COLORS[line.status] or COLORS.later
    r.item, r.level, r.learned, r.skipped = nil, line.level, line.learned, line.skipped
    r.dot:SetShown(line.status ~= nil)
    r.dot:SetVertexColor(color[1], color[2], color[3])
    r.head:SetText(line.level and L["Stufe %d"]:format(line.level)
        or line.learned and L["Gelernt (%d)"]:format(line.learned)
        or L["Nicht lernen (%d)"]:format(line.skipped))
    local status = line.price or ""
    local closed = line.collapsed
    if line.learned or line.skipped then
        closed = not line.shown
        status = closed and L["Anzeigen"] or L["Ausblenden"]
    elseif line.status == "learned" then
        status = L["Gelernt"]
    elseif line.status == "ready" then
        status = L["Lernbar"] .. (status ~= "" and (" · " .. SR.Afford(status, line.cost)) or "")
    end
    r.status:SetText(status)
    r.toggle:SetText(closed and "+" or "–")
    for _, part in ipairs({ r.head, r.status, r.toggle, r.rule }) do part:Show() end
    for _, part in ipairs({ r.border, r.icon, r.name, r.sub, r.badge, r.badgeText, r.note, r.check }) do part:Hide() end
end

-- Fortschrittszeile: „Stufe 15 · 40 %“
local function FillProgress(r, line)
    r.item, r.level, r.learned, r.skipped = nil, nil, nil, nil
    for _, part in ipairs({ r.head, r.status, r.toggle, r.rule, r.dot, r.border, r.icon, r.name, r.badge, r.badgeText, r.note, r.check }) do part:Hide() end
    local level = math.floor(line.progress)
    r.sub:SetText(L["Stufe %d"]:format(level) .. " · " .. math.floor((line.progress - level) * 100 + 0.001) .. " %")
    r.sub:ClearAllPoints()
    r.sub:SetPoint("LEFT", 28, 0)
    r.sub:SetAlpha(0.8)
    r.sub:Show()
end

local function FillItem(r, line, width)
    local offer = line.item
    local skipped = offer.skipped and true or false
    local ready = line.status == "ready" and not offer.learned and not skipped
    local pale = skipped or (line.status == "later" and not offer.learned)
    r.item, r.level, r.learned, r.skipped = offer, nil, nil, nil
    for _, part in ipairs({ r.head, r.status, r.toggle, r.rule, r.dot }) do part:Hide() end
    -- Symbol: goldener Rand, wenn jetzt lernbar
    local edge = ready and 3 or 1
    r.border:ClearAllPoints()
    r.border:SetPoint("TOPLEFT", r.icon, "TOPLEFT", -edge, edge)
    r.border:SetPoint("BOTTOMRIGHT", r.icon, "BOTTOMRIGHT", edge, -edge)
    if ready then r.border:SetColorTexture(1, 0.72, 0.1, 0.95) else r.border:SetColorTexture(0.2, 0.12, 0.05, 0.8) end
    r.border:Show()
    r.icon:SetTexture(SR.RankIcon(offer.rank))
    r.icon:SetDesaturated(pale)
    r.icon:Show()
    -- Name, darunter Rang und „Neu“
    local rank, new = SR.RankLabel(offer.rank), (offer.new and not skipped) or false
    local alpha = pale and 0.7 or 1
    r.name:SetText(SR.SpellLabel(offer.spell, offer.rank.spellID))
    r.name:SetWidth(width - 34 - ICON - 10 - 95)
    r.name:ClearAllPoints()
    if rank == "" and not new then
        r.name:SetPoint("LEFT", r.icon, "RIGHT", 10, 0)
    else
        r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 10, 1)
    end
    r.name:SetAlpha(alpha)
    r.name:Show()
    if offer.spell.pet and type(PET) == "string" then rank = (rank ~= "" and (rank .. " · ") or "") .. PET end
    -- jetzt lernbar: vorher/nachher gegenüber dem höchsten gelernten Rang
    local gain = ready and not new and SR.GainText and SR.GainText(offer)
    r.gainOffer = gain and offer or nil
    if gain and gain ~= "" then rank = (rank ~= "" and (rank .. "   ") or "") .. gain end
    r.sub:SetText(rank)
    r.sub:SetWidth(gain and (width - 34 - ICON - 10 - 95) or 0) -- nicht in den Preis rechts laufen (0 = automatisch)
    r.sub:ClearAllPoints()
    r.sub:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -2)
    r.sub:SetAlpha(alpha)
    r.sub:Show()
    r.badgeText:SetText(L["Neu"])
    r.badgeText:ClearAllPoints()
    if rank ~= "" then
        r.badgeText:SetPoint("LEFT", r.sub, "RIGHT", 10, 0)
    else
        r.badgeText:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 4, -3)
    end
    r.badge:SetShown(new)
    r.badgeText:SetShown(new)
    -- rechts: Haken oder Preis
    r.check:SetShown(offer.learned or false)
    local price = (not offer.learned and not skipped) and SR.Price({ offer }) or ""
    r.note:SetText(ready and SR.Afford(price, offer.cost) or price)
    r.note:Show()
end

-- Teilt die Zeilen: „Gelernt (N)“ steht fest oben, „nicht lernen“ fest unten, dazwischen scrollen die Stufen.
-- Ergebnis: die feste Zeile oben (oder nil), die Stufen, der Kopf unten (oder nil), dessen Zauber und wie viele
-- Zeilen vor den Stufen stehen.
local function Split(lines)
    local top, body, foot, skipped = nil, {}, nil, {}
    for _, line in ipairs(lines) do
        if line.learned then top = line
        elseif line.skipped then foot = line
        elseif foot then skipped[#skipped + 1] = line
        else body[#body + 1] = line end
    end
    return top, body, foot, skipped, top and 1 or 0
end

-- Spalten der Seite: eine, im aufgeschlagenen Buch zwei. top = Abstand von oben, bottom = Ende (von oben).
local function Columns(listTop)
    local width, bottom = page:GetWidth(), page:GetHeight() - BOTTOM
    local columns = { { x = 58, top = listTop, bottom = bottom, width = 455 } }
    if width >= WIDE then columns[2] = { x = width / 2 + 62, top = 48, bottom = bottom, width = 455 } end
    return columns
end

-- Verteilt die Zeilen ab `first` auf die Spalten und ruft place(Zeile, Spalte, y) auf; gibt die letzte
-- Zeile zurück, die noch passt. Ein Kopf steht nie allein am Ende einer Spalte.
local function Flow(lines, first, columns, place)
    local index = first
    for _, column in ipairs(columns) do
        local y = column.top
        while lines[index] do
            local line = lines[index]
            local h, following = LineHeight(line), lines[index + 1]
            local need = h
            if IsHead(line) and following and not IsHead(following) then need = h + LineHeight(following) end
            if y + need > column.bottom then break end
            if place then place(index, column, y, h) end
            y = y + h
            index = index + 1
        end
    end
    return index - 1
end

local function StripButton(i)
    local b = strip[i]
    if b then return b end
    b = CreateFrame("Button", nil, page)
    b:SetSize(24, 24)
    b:SetPoint("TOPLEFT", 80 + (i - 1) * 32, -118)
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    b:SetScript("OnEnter", ItemOnEnter)
    SR.AddSkipHint(b, HintSpell)
    b:SetScript("OnLeave", ItemOnLeave)
    b:SetScript("OnClick", ItemOnClick)
    b.border = b:CreateTexture(nil, "BACKGROUND")
    b.border:SetPoint("TOPLEFT", -2, 2)
    b.border:SetPoint("BOTTOMRIGHT", 2, -2)
    b.border:SetColorTexture(1, 0.72, 0.1, 0.95)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetAllPoints()
    b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    strip[i] = b
    return b
end

-- Kopf der Seite; gibt zurück, wo die Liste beginnt
local MAX_STRIP = 12
local function RenderHeader(plan)
    local count = #plan.ready
    local total = ""
    if count == 0 then
        page.title:SetText(L["Ränge beim Lehrer"])
    else
        local price = SeveralLevels(plan.ready) and SR.Price(plan.ready) or ""
        page.title:SetText(L["Jetzt lernbar (%d)"]:format(count))
        if price ~= "" then total = L["Kosten: %s"]:format(SR.Afford(price, SR.Sum(plan.ready))) end
    end
    page.total:SetText(total)
    page.money:SetText(count > 0 and L["Dein Gold: %s"]:format(SR.Coins(SR.Money())) or "")
    page.money:ClearAllPoints()
    page.money:SetPoint("RIGHT", page, "TOPLEFT", 473, total ~= "" and -81 or -63)
    page.empty:SetShown(count == 0)
    for i = 1, math.max(#strip, math.min(count, MAX_STRIP)) do
        local offer = i <= MAX_STRIP and plan.ready[i] or nil
        local b = StripButton(i)
        b.item = offer
        if offer then b.icon:SetTexture(SR.RankIcon(offer.rank)) end
        b:SetShown(offer ~= nil)
    end
    page.more:SetText(count > MAX_STRIP and ("+" .. (count - MAX_STRIP)) or "")
    return count > 0 and 156 or 146
end

-- Rollbalken: key = Feld von page mit der Blätterstellung
local BAR_W, BAR_GAP = 10, 6
local function MakeBar(key, thumbHeight)
    local bar = CreateFrame("Slider", nil, page)
    bar:SetFrameLevel((page:GetFrameLevel() or 1) + 5)
    bar:SetOrientation("VERTICAL")
    bar:SetWidth(BAR_W)
    bar:SetValueStep(1)
    bar:SetObeyStepOnDrag(true)
    local track = bar:CreateTexture(nil, "BACKGROUND")
    track:SetPoint("TOP")
    track:SetPoint("BOTTOM")
    track:SetWidth(2)
    track:SetColorTexture(0.35, 0.22, 0.1, 0.35)
    local thumb = bar:CreateTexture(nil, "ARTWORK")
    thumb:SetColorTexture(0.35, 0.2, 0.08, 0.85)
    thumb:SetSize(8, thumbHeight)
    bar:SetThumbTexture(thumb)
    bar:SetScript("OnValueChanged", function(self, value)
        if self.setting then return end
        page[key] = math.floor(value + 0.5)
        SR.RenderPage()
    end)
    return bar
end

-- top/bottom = Abstand vom oberen Rand der Seite; max = 0: nichts zu scrollen, kein Balken
local function PlaceBar(bar, x, top, bottom, value, max)
    bar:ClearAllPoints()
    bar:SetPoint("TOPLEFT", page, "TOPLEFT", x, -top)
    bar:SetPoint("BOTTOMLEFT", page, "TOPLEFT", x, -bottom)
    bar.setting = true -- der Balken meldet auch Werte, die von hier kommen
    bar:SetMinMaxValues(0, max)
    bar:SetValue(value)
    bar.setting = nil
    bar:SetShown(max > 0)
end

local function RenderPage()
    if not (page and pageOpen) then return end
    local plan = SR.TrainingPlan()
    if not plan then return end
    local showLearned = SR.db.learnedOpen and true or false
    local columns = Columns(RenderHeader(plan))
    local lines = SR.PageLines(plan, showLearned, collapsed)
    SR.AddProgress(lines, progress)
    local top, body, foot, skipped, before = Split(lines)
    local firstColumn, lastColumn = columns[1], columns[#columns]
    -- fester Bereich unten in der letzten Spalte
    local skipCount = 0
    if foot then
        foot.shown = SR.db.skippedOpen and true or false
        skipCount = foot.shown and math.min(#skipped, MAX_SKIPPED) or 0
        page.skipOffset = math.max(0, math.min(page.skipOffset or 0, #skipped - skipCount))
        lastColumn.bottom = lastColumn.bottom - HEAD_H - skipCount * ROW_H
    end
    -- feste Zeile oben in der ersten Spalte
    local topY = firstColumn.top
    if top then firstColumn.top = topY + HEAD_H end
    -- weiteste Blätterstellung: ab da passt der Rest auf die Seite
    local last = #body
    while last > 1 and Flow(body, last - 1, columns) >= #body do last = last - 1 end
    local maxOffset = math.max(0, last - 1)
    -- beim Öffnen ganz oben; mit eingeblendeten gelernten Rängen zur ersten Stufe, auf der etwas zu lernen ist
    if not page.offset then
        page.offset = 0
        for _, want in ipairs(showLearned and { "ready", "later" } or {}) do
            local found
            for i, line in ipairs(body) do
                if line.level and line.status == want then found = i - 1; break end
            end
            if found then page.offset = found; break end
        end
    end
    page.offset = math.max(0, math.min(page.offset, maxOffset))

    for _, r in ipairs(rows) do r:Hide() end
    local bars = SR.Timeline(lines, progress)
    local drawn = 0
    local function Draw(line, column, y, h, parts)
        drawn = drawn + 1
        local r = Row(drawn)
        r:ClearAllPoints()
        r:SetPoint("TOPLEFT", page, "TOPLEFT", column.x, -y)
        r:SetSize(column.width, h)
        r:EnableMouse(not line.progress) -- dort gibt es nichts anzuklicken
        if line.item then FillItem(r, line, column.width)
        elseif line.progress then FillProgress(r, line)
        else FillHead(r, line) end
        DrawBars(r, parts)
        r:Show()
    end
    if top then
        local parts = bars[1]
        local below = page.offset > 0 and bars[before + page.offset + 1]
        if below and below[1] then
            -- weggescrollt: der Strich unter „Gelernt“ geht in den der ersten sichtbaren Zeile über
            local part, h = below[1], HEAD_H / 2
            parts = { { top = h, height = h, done = part.done, filled = part.filled > 0 and h or 0 } }
        end
        Draw(top, firstColumn, topY, HEAD_H, parts)
    end
    Flow(body, page.offset + 1, columns, function(index, column, y, h)
        Draw(body[index], column, y, h, bars[before + index])
    end)
    page.footer:SetShown(foot ~= nil)
    if foot then
        local y = lastColumn.bottom
        page.footer:ClearAllPoints()
        page.footer:SetPoint("TOPLEFT", page, "TOPLEFT", lastColumn.x, -y)
        page.footer:SetSize(lastColumn.width + BAR_GAP + BAR_W, HEAD_H + skipCount * ROW_H) -- samt Rollbalken
        Draw(foot, lastColumn, y, HEAD_H)
        for i = 1, skipCount do
            Draw(skipped[page.skipOffset + i], lastColumn, y + HEAD_H + (i - 1) * ROW_H, ROW_H)
        end
    end
    -- Rollbalken rechts neben der letzten Spalte: einer für die Stufen, einer für die Zauber unten
    local barX, skipTop = lastColumn.x + lastColumn.width + BAR_GAP, lastColumn.bottom + HEAD_H
    PlaceBar(page.bar, barX, lastColumn.top, lastColumn.bottom, page.offset, maxOffset)
    PlaceBar(page.skipBar, barX, skipTop, skipTop + skipCount * ROW_H, page.skipOffset or 0,
        skipCount > 0 and #skipped - skipCount or 0)
end
SR.RenderPage = RenderPage

local function MakePage(book)
    local paged = book.PagedSpellsFrame
    page = CreateFrame("Frame", "SpellRankUpPage", book)
    page:SetAllPoints(paged)
    page:SetFrameLevel((paged:GetFrameLevel() or 1) + 60)
    page:EnableMouse(true)
    page:EnableMouseWheel(true)
    page:SetScript("OnMouseWheel", function(self, delta)
        self.offset = (self.offset or 0) - delta * 3
        RenderPage()
    end)
    -- fester Bereich unten („nicht lernen“): das Mausrad scrollt dort nur dessen Zauber
    page.footer = CreateFrame("Frame", nil, page)
    page.footer:SetFrameLevel((page:GetFrameLevel() or 1) + 2)
    page.footer:EnableMouseWheel(true)
    page.footer:SetScript("OnMouseWheel", function(_, delta)
        page.skipOffset = (page.skipOffset or 0) - delta
        RenderPage()
    end)
    -- Überschrift und Trennlinie genau wie auf Blizzards Seiten (PagedSpellsView1Template bei 85/-45, darin
    -- SpellBookHeaderTemplate, 60 hoch: Text links -8 und 14 über der Mitte, Linie unten ab -32 bis -60)
    page.title = Text(page, "SystemFont_Huge2")
    page.title:SetPoint("LEFT", page, "TOPLEFT", 77, -61)
    if HasAtlas("spellbook-list-backplate") then -- helle Fläche hinter der Überschrift
        page.backplate = page:CreateTexture(nil, "BACKGROUND")
        page.backplate:SetAtlas("spellbook-list-backplate")
        page.backplate:SetSize(416, 106)
        page.backplate:SetPoint("LEFT", page.title, "LEFT", -77, -4)
        page.backplate:SetAlpha(0.65)
    end
    page.total = Text(page, "SystemFont_Med1", "RIGHT")
    page.total:SetPoint("RIGHT", page, "TOPLEFT", 473, -63)
    page.money = Text(page, "SystemFont_Med1", "RIGHT")
    page.money:SetAlpha(0.8)
    -- Zahnrad: Einstellungen und „Leisten prüfen“
    local gear = CreateFrame("Button", "SpellRankUpSettingsButton", page)
    gear:SetSize(22, 22)
    gear:SetPoint("CENTER", page, "TOPLEFT", 500, -62)
    gear:SetNormalTexture("Interface\\Buttons\\UI-OptionsButton")
    gear:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    gear:SetScript("OnClick", function(self) SR.SettingsMenu(self) end)
    gear:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L["Einstellungen"])
        GameTooltip:Show()
    end)
    gear:SetScript("OnLeave", ItemOnLeave)
    page.gear = gear
    page.empty = Text(page, "SystemFont_Med1")
    page.empty:SetPoint("TOPLEFT", 78, -118)
    page.empty:SetText(L["Beim Lehrer gibt es gerade nichts Neues."])
    local divider = page:CreateTexture(nil, "ARTWORK")
    if HasAtlas("spellbook-divider") then divider:SetAtlas("spellbook-divider") else divider:SetColorTexture(0.35, 0.22, 0.1, 0.5) end
    divider:SetPoint("TOPLEFT", 53, -94)
    divider:SetSize(420, HasAtlas("spellbook-divider") and 11 or 1)
    page.more = Text(page, "SystemFont_Med1")
    page.more:SetPoint("LEFT", page, "TOPLEFT", 80 + MAX_STRIP * 32, -130)
    page.bar = MakeBar("offset", 36)
    page.skipBar = MakeBar("skipOffset", 28)
    page:SetScript("OnSizeChanged", function() RenderPage() end)
    page:Hide()
end

---------------------------------------------------------------------------------------------------
-- Tab des Buchs
---------------------------------------------------------------------------------------------------
-- Der Tab ist ein eigener Knopf im Aussehen der Buch-Reiter, kein Reiter von Blizzard: deren Reihe wird bei
-- jeder Zauberänderung neu aufgebaut, und ein fremder Reiter darin könnte das Zaubern aus dem Buch stören.
local TAB_ICON = "Interface\\Icons\\INV_Misc_Book_11"
local TAB_W, TAB_H, GAP = 44, 32, 1 -- GAP = Abstand der Reiter (spacing in TabSystemTemplate)
local MIN_SEARCH = 70 -- schmaler wird das Suchfeld nicht; dann kommt der Tab rechts ans Fenster
local tab, cover

-- Quadratischer Reiter wie SetSquareMode in Blizzards TabSystemTemplates.lua
local function MakeSquare(name, parent)
    local b = CreateFrame("Button", name, parent)
    b:SetSize(TAB_W, TAB_H)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetSize(36, 35)
    b.icon:SetPoint("CENTER")
    if HasAtlas("SquareMask") then
        local mask = b:CreateMaskTexture()
        mask:SetAtlas("SquareMask")
        mask:SetPoint("TOPLEFT", b.icon, "TOPLEFT", 0, -2)
        mask:SetPoint("BOTTOMRIGHT", b.icon, "BOTTOMRIGHT", -2, 0)
        b.icon:AddMaskTexture(mask)
    end
    local function Art(atlas, y)
        local t = b:CreateTexture(nil, "ARTWORK", nil, 1)
        t:SetPoint("BOTTOM", 0, y)
        if HasAtlas(atlas) then t:SetAtlas(atlas, true) end
        return t
    end
    b.frame = Art("spellbook-Tab-Frame-C60", 1)
    b.lit = Art("spellbook-Tab-Frame-Glow-C60", 1)
    b.glow = Art("spellbook-Tab-Frame-glow-gradient-C60", 0)
    return b
end

local function SetLit(b, lit)
    b.frame:SetShown(not lit)
    b.lit:SetShown(lit)
    b.glow:SetShown(lit)
end

local function TabOnEnter(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(L["Ränge beim Lehrer"], 1, 1, 1)
    local plan = SR.TrainingPlan()
    if plan and #plan.ready > 0 then
        local price = SR.Price(plan.ready)
        GameTooltip:AddLine(L["Jetzt lernbar (%d)"]:format(#plan.ready) .. (price ~= "" and ("  " .. price) or ""), 1, 0.82, 0)
    elseif plan then
        GameTooltip:AddLine(L["Beim Lehrer gibt es gerade nichts Neues."], 0.8, 0.8, 0.8)
    end
    GameTooltip:Show()
end

-- Woran man merkt, dass im Buch woanders hin geblättert wurde (Reiter oder Suche)
local function BookState(book)
    return tostring(book.CategoryTabSystem.selectedTabID) .. "/" .. tostring(InSearch(book))
end

local function SetPage(open)
    open = open and true or false
    if pageOpen == open then return end
    local book = OpenBook()
    if open and not book then return end
    pageOpen = open
    if open then
        openedAt = BookState(book)
        if page then page.offset = nil end
    end
    SR.RefreshBook()
end

-- Klick auf unsere eigenen Knöpfe (Blizzards Reiter haben ihren Ton schon)
local function ClickPage(open)
    if open ~= pageOpen and SOUNDKIT then Try(PlaySound, SOUNDKIT.IG_SPELLBOOK_OPEN) end
    SetPage(open)
end

local function MakeTabs(book)
    tab = MakeSquare("SpellRankUpBookTab", book)
    tab.icon:SetTexture(TAB_ICON)
    tab.badge = MakeBadge(tab)
    tab.badge:SetPoint("CENTER", tab, "TOPRIGHT", -4, -2)
    tab:SetScript("OnClick", function() ClickPage(true) end)
    tab:SetScript("OnEnter", TabOnEnter)
    tab:SetScript("OnLeave", ItemOnLeave)
    -- Blizzards gewählter Reiter ist nicht anklickbar. Solange unsere Seite offen ist, steht hier an seiner
    -- Stelle ein Knopf, der nicht gewählt aussieht und zurück auf seine Seite führt.
    cover = MakeSquare("SpellRankUpBookBack", book)
    SetLit(cover, false)
    cover:SetScript("OnClick", function() ClickPage(false) end)
    cover:SetScript("OnEnter", function(self)
        if not self.tip then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT", -12, -6)
        GameTooltip:SetText(self.tip)
        GameTooltip:Show()
    end)
    cover:SetScript("OnLeave", ItemOnLeave)
end

-- Rechte Kante der Reiterreihe samt fremder Knöpfe (Tabs anderer Addons) direkt dahinter
local function RowEdge(book, row)
    local edge, top, bottom = row:GetRight(), row:GetTop(), row:GetBottom()
    if not (edge and top and bottom) then return nil end
    local others = {}
    for _, f in ipairs({ book:GetChildren() }) do
        local kind = f ~= tab and f ~= cover and f:IsShown() and f:GetObjectType()
        if kind == "Button" or kind == "CheckButton" then
            local l, r, t, b = f:GetLeft(), f:GetRight(), f:GetTop(), f:GetBottom()
            if l and r and t and b and r - l <= 60 and l >= edge - 2 and b < top and t > bottom then
                others[#others + 1] = { l, r }
            end
        end
    end
    table.sort(others, function(a, b) return a[1] < b[1] end)
    for _, o in ipairs(others) do
        if o[1] < edge + GAP + TAB_W then edge = math.max(edge, o[2]) end
    end
    return edge
end

-- Hinter die Reiter, vor das Suchfeld. Reicht der Platz nicht, wird das Suchfeld schmaler (Blizzard setzt
-- seine Breite bei jeder Größenänderung neu); wäre es zu schmal, kommt der Tab rechts ans Fenster.
local function PlaceTab(book)
    local row, box = book.CategoryTabSystem, book.SearchBox
    tab:SetFrameLevel((row:GetFrameLevel() or 1) + 10)
    tab:ClearAllPoints()
    local edge = RowEdge(book, row)
    local right = row:GetRight()
    local boxRight = box and box:IsShown() and box:GetRight()
    local room = edge and boxRight and (boxRight - edge - GAP - TAB_W - 12)
    if room and room < MIN_SEARCH then
        tab:SetPoint("TOPLEFT", book, "TOPRIGHT", 4, -110)
        return
    end
    tab:SetPoint("BOTTOMLEFT", row, "BOTTOMRIGHT", (edge and right and edge - right or 0) + GAP, 0)
    if room and box:GetWidth() > room then box:SetWidth(room) end
end

-- Blizzards Reiter: Klick schließt unsere Seite; der gewählte wird verdeckt, solange sie offen ist
local clickHooked, dimmed = {}, {}
local function SyncTabs(book)
    local row = book.CategoryTabSystem
    for b in pairs(dimmed) do b:SetAlpha(1); dimmed[b] = nil end
    cover:Hide()
    for _, b in ipairs({ row:GetChildren() }) do
        if not clickHooked[b] and b:GetObjectType() == "Button" then
            clickHooked[b] = true
            b:HookScript("OnClick", function() SetPage(false) end)
        end
        if pageOpen and b:IsShown() and rawget(b, "isSelected") then
            dimmed[b] = true
            b:SetAlpha(0)
            cover:SetFrameLevel((row:GetFrameLevel() or 1) + 10)
            cover:ClearAllPoints()
            cover:SetAllPoints(b)
            cover.icon:SetTexture(rawget(b, "tabIcon"))
            cover.tip = rawget(b, "tooltipText")
            cover:Show()
        end
    end
end

---------------------------------------------------------------------------------------------------
-- Auffrischen
---------------------------------------------------------------------------------------------------
function SR.RefreshBook()
    HideMarkers()
    local book = OpenBook()
    if not book then return end
    local plan = SR.TrainingPlan()
    if not tab then MakeTabs(book) end
    if pageOpen and (not plan or BookState(book) ~= openedAt) then pageOpen = false end
    if pageOpen and not page then MakePage(book) end
    if page then page:SetShown(pageOpen) end
    if pageOpen then
        progress = ReadProgress(plan) -- beim Öffnen und wenn sich am Plan etwas ändert
        RenderPage()
    end
    book.PagedSpellsFrame:SetAlpha(pageOpen and 0 or 1)
    SyncTabs(book)
    tab:SetShown(plan ~= nil)
    if not plan then return end
    SetLit(tab, pageOpen)
    SetBadge(tab.badge, #plan.ready)
    PlaceTab(book)
    -- Glow (nicht auf den verdeckten Seiten und nicht in Suchergebnissen)
    if pageOpen or InSearch(book) then return end
    local found = {}
    FindSpells(book.PagedSpellsFrame, found, 0)
    for _, f in ipairs(found) do
        if plan.upgrades[f[2]] then Mark(f[1], plan.upgrades[f[2]]) end
    end
end

local dirty
local function Dirty()
    if dirty then return end
    dirty = true
    C_Timer.After(0, function() dirty = nil; pcall(SR.RefreshBook) end)
end
table.insert(SR.trainingListeners, Dirty)

local hooked
local function HookBook()
    local psf = _G.PlayerSpellsFrame
    local book = psf and psf.SpellBookFrame
    if hooked or not (book and book.PagedSpellsFrame and book.CategoryTabSystem) then return end
    hooked = true
    if book.PagedSpellsFrame.DisplayViewsForCurrentPage then
        hooksecurefunc(book.PagedSpellsFrame, "DisplayViewsForCurrentPage", Dirty)
    end
    if book.SetTab then hooksecurefunc(book, "SetTab", Dirty) end
    book.CategoryTabSystem:HookScript("OnSizeChanged", Dirty)
    book:HookScript("OnSizeChanged", Dirty)
    -- Geht ein Zauber oder eine Kategorie gezielt auf (z. B. Taste fürs Begleiterbuch), verdeckt unsere Seite
    -- sie nicht. Das kann schon vor dem Öffnen des Buchs passieren.
    for _, name in ipairs({ "TrySetCategory", "GoToSpell" }) do
        if book[name] then hooksecurefunc(book, name, function() SetPage(false) end) end
    end
    book:HookScript("OnShow", function()
        -- War unsere Seite zuletzt offen, ist sie es wieder (sofort, sonst blitzen Blizzards Seiten kurz auf).
        -- Blizzard kann beim Öffnen den Reiter wechseln, etwa wenn es den Begleiter-Reiter nicht mehr gibt.
        if pageOpen then
            openedAt = BookState(book)
            pcall(SR.RefreshBook)
        end
        Dirty()
        C_Timer.After(0.2, Dirty) -- noch einmal, wenn andere Addons ihre Tabs gesetzt haben
    end)
    -- Beim Schließen Blizzards Seiten zurückstellen; pageOpen bleibt wie Blizzards Reiter bis zum Neuladen gemerkt
    book:HookScript("OnHide", function()
        if page then page:Hide() end
        book.PagedSpellsFrame:SetAlpha(1)
        for b in pairs(dimmed) do b:SetAlpha(1); dimmed[b] = nil end
        if cover then cover:Hide() end
        HideMarkers()
    end)
    if book.SearchBox then
        book.SearchBox:HookScript("OnTextChanged", function(_, userInput)
            if userInput then SetPage(false) end
        end)
    end
end

-- Einstellungen als Menü wie im Spiel; ohne Menü-Schnittstelle gleich das Fenster „Leisten prüfen“
function SR.SettingsMenu(owner)
    if not (MenuUtil and MenuUtil.CreateContextMenu) then SR.ShowCheck() return end
    MenuUtil.CreateContextMenu(owner, function(_, root)
        root:CreateTitle("SpellRankUp")
        for _, option in ipairs(SR.OPTIONS) do
            root:CreateCheckbox(option.label, function() return SR.GetOption(option.key) end,
                function() SR.SetOption(option.key, not SR.GetOption(option.key)) end)
        end
        root:CreateDivider()
        root:CreateButton(L["Leisten prüfen …"], function() SR.ShowCheck() end)
    end)
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("ADDON_LOADED")
ev:RegisterEvent("PLAYER_MONEY")
ev:RegisterEvent("SPELL_DATA_LOAD_RESULT")
ev:SetScript("OnEvent", function(_, event, arg1)
    if event == "PLAYER_MONEY" then Dirty() return end
    -- angeforderte Zauberbeschreibung ist da: Vorher/nachher neu zeichnen
    if event == "SPELL_DATA_LOAD_RESULT" then
        if SR.descWait and SR.descWait[arg1] then SR.descWait[arg1] = nil; Dirty() end
        return
    end
    if event == "PLAYER_LOGIN" or arg1 == "Blizzard_PlayerSpells" then
        HookBook()
        Dirty()
    end
end)
