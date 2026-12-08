-- SpellRankUp: Aktionsleisten prüfen, Makros, Rang per Mausrad.
--   * Leisten prüfen (/sru check, Zahnrad auf der Buchseite): Fenster mit allen Plätzen, auf denen ein niedrigerer
--     Rang liegt als der höchste bekannte. Linksklick ersetzt, Rechtsklick behält den Rang (SR.Kept, je Char).
--     /sru fix ersetzt alle nicht behaltenen. Behaltene Plätze ersetzt das Addon auch beim Lernen nicht.
--   * Makros (Einstellung, Standard aus): „Name(Rang 3)“ wird zum neuen Rang, nur außerhalb des Kampfs;
--     /sru undo nimmt die letzte Änderung zurück (bis zum Neuladen).
--   * Umschalt + Mausrad auf einem Aktionsknopf wechselt zwischen den bekannten Rängen (nicht im Kampf). Das
--     Mausrad der Knöpfe ist nur an, solange Umschalt gedrückt ist; sonst zoomt es wie gewohnt die Kamera.
local _, SR = ...
local L = SR.L

local function Try(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a, b, c = pcall(fn, ...)
    if ok then return a, b, c end
end

-- Bekannte Ränge je Name: [Name] = { { id, rank, sub }, … } aufsteigend (nur Zauber mit Rang-Zahl)
function SR.KnownRanks()
    local byName = {}
    for id in pairs((SR.ReadSpellBook())) do
        local name = SR.SpellName(id)
        local rank, sub = SR.SpellRank(id)
        if name and rank then
            byName[name] = byName[name] or {}
            table.insert(byName[name], { id = id, rank = rank, sub = sub })
        end
    end
    for _, list in pairs(byName) do table.sort(list, function(a, b) return a.rank < b.rank end) end
    return byName
end

-- Plätze mit einem niedrigeren Rang als dem höchsten bekannten:
-- { { slot, id, sub, best = { id, rank, sub }, kept }, … }. Vergisst nebenbei veraltete „behalten“.
function SR.Outdated()
    local known, keep, list = SR.KnownRanks(), SR.Kept(), {}
    for slot = 1, SR.NUM_SLOTS do
        local kind, id
        if HasAction(slot) then kind, id = GetActionInfo(slot) end
        if keep[slot] and (kind ~= "spell" or id ~= keep[slot]) then keep[slot] = nil end
        if kind == "spell" then
            local ranks = known[SR.SpellName(id) or ""]
            local rank, sub = SR.SpellRank(id)
            local best = ranks and ranks[#ranks]
            if best and rank and best.rank > rank then
                list[#list + 1] = { slot = slot, id = id, sub = sub, best = best, kept = keep[slot] == id }
            end
        end
    end
    return list
end

local function CanChange()
    if InCombatLockdown() then SR.Print(L["Im Kampf nicht möglich."]) return false end
    if GetCursorInfo() then SR.Print(L["Am Mauszeiger hängt noch etwas."]) return false end
    return true
end

-- Ersetzt alte Ränge: only = ein Platz (auch behalten), sonst alle nicht behaltenen (withKept: auch behaltene)
-- samt Makros
function SR.FixBars(only, withKept)
    if not CanChange() then return 0 end
    local placed, n = {}, 0
    for _, o in ipairs(SR.Outdated()) do
        if (only and o.slot == only) or (not only and (withKept or not o.kept)) then
            if SR.PlaceSpell(o.slot, o.best.id) then
                placed[o.slot], n = o.best.id, n + 1
                SR.Kept()[o.slot] = nil
            end
        end
    end
    if not only then
        SR.Print(L["%d alte Ränge auf den Leisten ersetzt."]:format(n))
        if SR.db.macros then
            local list = {}
            for name, ranks in pairs(SR.KnownRanks()) do
                local best = ranks[#ranks]
                list[#list + 1] = { name = name, rank = best.rank, sub = best.sub }
            end
            SR.UpdateMacros(list)
        end
    end
    if next(placed) then SR.AnimatePlaced(placed) end
    SR.RefreshCheck()
    return n
end

---------------------------------------------------------------------------------------------------
-- Fenster „Alte Ränge auf den Leisten“
---------------------------------------------------------------------------------------------------
local ROWS, ROW_H, WIDTH = 8, 40, 380
local win, rows, entries = nil, {}, {}
local offset = 0

local function Label(o)
    local bar, button = math.floor((o.slot - 1) / 12) + 1, (o.slot - 1) % 12 + 1
    return (o.sub or "?") .. " -> " .. (o.best.sub or "?") .. "   " .. L["Leiste %d, Knopf %d"]:format(bar, button)
end

local function RowOnClick(self, button)
    local o = self.entry
    if not o then return end
    if button == "RightButton" then
        SR.Kept()[o.slot] = (not o.kept) and o.id or nil
        SR.RefreshCheck()
    else
        SR.FixBars(o.slot)
    end
end

local function RowOnEnter(self)
    local o = self.entry
    if not o then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(SR.SpellName(o.id) or "?")
    GameTooltip:AddLine(Label(o), 1, 1, 1)
    GameTooltip:AddLine(L["Linksklick: jetzt ersetzen"], 0.4, 1, 0.4)
    GameTooltip:AddLine(o.kept and L["Rechtsklick: nicht mehr behalten"] or L["Rechtsklick: behalten"], 0.4, 1, 0.4)
    GameTooltip:Show()
end

local function Row(i)
    if rows[i] then return rows[i] end
    local r = CreateFrame("Button", nil, win)
    r:SetSize(WIDTH - 40, ROW_H - 4)
    r:SetPoint("TOPLEFT", win, "TOPLEFT", 20, -34 - (i - 1) * ROW_H)
    r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    r:SetScript("OnClick", RowOnClick)
    r:SetScript("OnEnter", RowOnEnter)
    r:SetScript("OnLeave", function() GameTooltip:Hide() end)
    local hl = r:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(1, 1, 1, 0.08)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(32, 32)
    r.icon:SetPoint("LEFT", 2, 0)
    r.name = r:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 8, -2)
    r.name:SetJustifyH("LEFT")
    r.sub = r:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    r.sub:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -3)
    r.sub:SetJustifyH("LEFT")
    r.state = r:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    r.state:SetPoint("RIGHT", -4, 0)
    rows[i] = r
    return r
end

function SR.RefreshCheck()
    if not (win and win:IsShown()) then return end
    entries = SR.Outdated()
    offset = math.max(0, math.min(offset, #entries - ROWS))
    local open = 0
    for _, o in ipairs(entries) do if not o.kept then open = open + 1 end end
    win.title:SetText(L["Alte Ränge auf den Leisten (%d)"]:format(#entries))
    for i = 1, ROWS do
        local o = entries[offset + i]
        local r = Row(i)
        r.entry = o
        if o then
            local tex = C_Spell and Try(C_Spell.GetSpellTexture, o.best.id) or Try(GetSpellTexture, o.best.id)
            r.icon:SetTexture(tex)
            r.icon:SetDesaturated(o.kept)
            r.name:SetText(SR.SpellName(o.id) or "?")
            r.sub:SetText(Label(o))
            r.state:SetText(o.kept and L["Behalten"] or "")
        end
        r:SetShown(o ~= nil)
    end
    win.empty:SetShown(#entries == 0)
    win.more:SetText(#entries > ROWS and ((offset + 1) .. "–" .. math.min(offset + ROWS, #entries) .. " / " .. #entries) or "")
    -- Nur behaltene übrig: Knopf ersetzt dann auch die (sonst wäre er ausgegraut, obwohl es etwas zu tun gibt)
    win.fixKept = open == 0 and #entries > 0
    win.fix:SetText(win.fixKept and L["Auch behaltene ersetzen"] or L["Alle ersetzen"])
    local label = win.fix:GetFontString()
    win.fix:SetWidth(math.max(160, (label and label:GetStringWidth() or 0) + 30))
    if #entries > 0 then win.fix:Enable() else win.fix:Disable() end
end

local function MakeWindow()
    local ok, f = pcall(CreateFrame, "Frame", "SpellRankUpCheckFrame", UIParent, "BasicFrameTemplateWithInset")
    if not ok or not f then f = CreateFrame("Frame", "SpellRankUpCheckFrame", UIParent) end
    win = f
    f:SetSize(WIDTH, 34 + ROWS * ROW_H + 74)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 60)
    f:SetFrameStrata("DIALOG")
    f:SetToplevel(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    if not ok then
        local bg = f:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints()
        bg:SetColorTexture(0.05, 0.05, 0.05, 0.92)
    end
    if not rawget(f, "CloseButton") then
        local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", 2, 2)
    end
    if type(UISpecialFrames) == "table" then table.insert(UISpecialFrames, "SpellRankUpCheckFrame") end -- Esc schließt
    f.title = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    f.title:SetPoint("TOP", 0, -5)
    f.empty = f:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    f.empty:SetPoint("TOP", 0, -80)
    f.empty:SetWidth(WIDTH - 60)
    f.empty:SetText(L["Alle Leisten sind auf dem neuesten Stand."])
    f.more = f:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    f.more:SetPoint("TOPRIGHT", -22, -36 - ROWS * ROW_H)
    f.hint = f:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    f.hint:SetPoint("BOTTOMLEFT", 20, 46)
    f.hint:SetPoint("BOTTOMRIGHT", -20, 46)
    f.hint:SetJustifyH("LEFT")
    f.hint:SetText(L["Linksklick: jetzt ersetzen"] .. " · " .. L["Rechtsklick: behalten"])
    f.fix = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.fix:SetSize(160, 24)
    f.fix:SetPoint("BOTTOM", 0, 14)
    f.fix:SetText(L["Alle ersetzen"])
    f.fix:SetScript("OnClick", function() SR.FixBars(nil, f.fixKept) end)
    f:EnableMouseWheel(true)
    f:SetScript("OnMouseWheel", function(_, delta)
        offset = offset - delta
        SR.RefreshCheck()
    end)
    -- Leisten oder Zauberbuch ändern sich, während das Fenster offen ist
    local queued
    f:RegisterEvent("ACTIONBAR_SLOT_CHANGED")
    f:RegisterEvent("SPELLS_CHANGED")
    f:SetScript("OnEvent", function()
        if queued then return end
        queued = true
        C_Timer.After(0, function() queued = nil; SR.RefreshCheck() end)
    end)
end

function SR.ShowCheck()
    if not win then MakeWindow() end
    offset = 0
    win:Show()
    SR.RefreshCheck()
end

---------------------------------------------------------------------------------------------------
-- Makros
---------------------------------------------------------------------------------------------------
local MAX_BODY = 255
local undo = {} -- letzte Änderung: { { name, old, new }, … }

local function MacroCount()
    return (MAX_ACCOUNT_MACROS or 120) + (MAX_CHARACTER_MACROS or 30)
end

-- Beginnt hier ein Zaubername? Davor steht (nach Leerzeichen und einem „!“) der Zeilenanfang, „]“, „;“, „,“
-- oder der Befehl selbst („/cast“, „#showtooltip“, „reset=…“). So trifft „Heilung(Rang 1)“ nicht in
-- „Große Heilung(Rang 1)“ und „Blitz(Rang 1)“ nicht in „Frostblitz(Rang 1)“.
local function StartsSpell(before)
    before = before:gsub("!$", ""):gsub("[ \t]+$", "")
    if before == "" or before:match("[\n;,%]]$") then return true end
    return before:match("[/#]%a+$") ~= nil or before:match("reset=%S+$") ~= nil
end

-- Ersetzt im Text jedes „old“, vor dem ein Zaubername beginnt (StartsSpell), durch „new“
local function ReplaceExact(body, old, new)
    local pos = 1
    while true do
        local a, b = body:find(old, pos, true)
        if not a then break end
        if StartsSpell(body:sub(1, a - 1)) then
            body = body:sub(1, a - 1) .. new .. body:sub(b + 1)
            pos = a + #new
        else
            pos = b + 1
        end
    end
    return body
end

-- „Name(Rang 1)“ … „Name(Rang n-1)“ → „Name(Rang n)“; s = { name, rank, sub }
local function ReplaceRanks(body, s)
    if not (s.sub and s.sub:match("%d+")) then return body end
    local new = s.name .. "(" .. s.sub .. ")"
    for n = 1, s.rank - 1 do
        body = ReplaceExact(body, s.name .. "(" .. (s.sub:gsub("%d+", tostring(n), 1)) .. ")", new)
    end
    return body
end
SR.ReplaceRanks = ReplaceRanks

-- Alle „Name(Rang n)“ im Makrotext: { { name, sub, rank }, … } in der Reihenfolge im Text
local function MacroSpells(body)
    local found = {}
    for spell, sub in body:gmatch("([^%[%];,\n]-)%(([^%)]-%d+[^%)]-)%)") do
        spell = spell:gsub("^.*%s/%a+%s+", ""):gsub("^/%a+%s+", ""):gsub("^#%a+%s+", ""):gsub("^!", "")
        spell = spell:gsub("^%s+", ""):gsub("%s+$", "")
        found[#found + 1] = { name = spell, sub = sub, rank = tonumber(sub:match("%d+")) }
    end
    return found
end

-- Erster Zauber im Makro, von dem der Char Ränge kennt:
-- { index, name, icon, body, spell, sub, ranks, current, id } (current = Platz des Makro-Rangs in ranks,
-- id = dessen Zauber-ID, nil wenn der Char genau diesen Rang nicht kennt)
function SR.MacroRank(index)
    if not (GetMacroInfo and index) then return nil end
    local name, icon, body = GetMacroInfo(index)
    if type(body) ~= "string" then return nil end
    local known = SR.KnownRanks()
    for _, m in ipairs(MacroSpells(body)) do
        local ranks = known[m.name]
        if ranks and m.rank then
            local current = 0 -- 0: Rang im Makro liegt unter allen bekannten
            for i, r in ipairs(ranks) do if r.rank <= m.rank then current = i end end
            local exact = ranks[current] and ranks[current].rank == m.rank
            return { index = index, name = name, icon = icon, body = body, spell = m.name, sub = m.sub,
                ranks = ranks, current = current, id = exact and ranks[current].id or nil }
        end
    end
end

-- Zauber-ID des Rangs, der im Makro auf diesem Aktionsknopf steht (für den Tooltip)
-- Makronummer zu einem Aktionsplatz. Klassisch liefert GetActionInfo die Makronummer; neuere Clients liefern
-- bei Makros, die einen Zauber auslösen, stattdessen die Zauber-ID (Untertyp "spell"). Darum über den Namen
-- des Makros (GetActionText) gegenprüfen und notfalls alle Makros mit diesem Namen durchsuchen.
function SR.MacroIndexAt(slot)
    if not (slot and HasAction(slot)) then return nil end
    local kind, id, subType = GetActionInfo(slot)
    if kind ~= "macro" then return nil end
    local text = GetActionText and GetActionText(slot)
    local byId = type(id) == "number" and GetMacroInfo(id)
    if byId and (text == nil or byId == text) and subType ~= "spell" then return id end
    local spellName = type(id) == "number" and SR.SpellName(id)
    local fallback
    for index = 1, MacroCount() do
        local name, _, body = GetMacroInfo(index)
        if name and (text == nil or name == text) and type(body) == "string" then
            if spellName and body:find(spellName, 1, true) then return index end
            if text ~= nil and SR.MacroRank(index) then fallback = fallback or index end
        end
    end
    if fallback then return fallback end
    if byId then return id end
end

function SR.MacroSpellAt(button)
    local index = SR.MacroIndexAt(SR.SlotOf and SR.SlotOf(button))
    local m = index and SR.MacroRank(index)
    return m and m.id
end

-- Makro ändern. Erst mit Symbol nil (bleibt, wie es ist, auch das automatische „?“); lehnt der Client das
-- ab, mit dem bisherigen Symbol. Klappt beides nicht, eine Chatmeldung mit dem Fehler.
local function Edit(index, name, icon, body)
    local ok, err = pcall(EditMacro, index, name, nil, body)
    if ok then return true end
    if icon then
        local ok2, err2 = pcall(EditMacro, index, name, icon, body)
        if ok2 then return true end
        err = err2
    end
    SR.Print(L["Makro „%s“ ließ sich nicht ändern: %s"]:format(name or "?", tostring(err)))
    return false
end

-- Passt alle Makros an die Ränge in list an (je { name, rank, sub }); Anzahl geänderter Makros
local macroWait -- Ränge, die warten, bis Blizzards Makrofenster zu ist
local macroHooked -- eigener Merker, nie ein Feld an Blizzards Frame setzen (Taint)
function SR.UpdateMacros(list)
    if not (SR.db.macros and GetMacroInfo and EditMacro) or InCombatLockdown() or #list == 0 then
        SR.Log("UpdateMacros skipped", SR.db.macros, type(GetMacroInfo), type(EditMacro), InCombatLockdown(), #list)
        return 0
    end
    -- Offenes Makrofenster schreibt beim Schließen seinen Text zurück und würde die Änderung überschreiben
    if MacroFrame and MacroFrame:IsShown() then
        SR.Log("macro window open, waiting")
        if not macroWait then
            macroWait = {}
            if not macroHooked then
                macroHooked = true
                MacroFrame:HookScript("OnHide", function()
                    local wait = macroWait
                    macroWait = nil
                    if wait then C_Timer.After(0, function() SR.UpdateMacros(wait) end) end
                end)
            end
        end
        for _, s in ipairs(list) do macroWait[#macroWait + 1] = s end
        return 0
    end
    local batch = {}
    for index = 1, MacroCount() do
        local name, icon, body = GetMacroInfo(index)
        if type(body) == "string" and body ~= "" then
            local new, what = body, {}
            for _, s in ipairs(list) do
                local after = ReplaceRanks(new, s)
                if after ~= new then what[#what + 1] = s.name .. " (" .. s.sub .. ")"; new = after end
            end
            if new ~= body then SR.Log("macro", index, name, "length", #new) end
            if new ~= body and #new <= MAX_BODY and Edit(index, name, icon, new) then
                batch[#batch + 1] = { name = name, old = body, new = new }
                SR.Print(L["Makro „%s“ angepasst: %s"]:format(name or "?", table.concat(what, ", ")))
            end
        end
    end
    if #batch > 0 then
        undo = batch
        SR.Print(L["Rückgängig: /spellrankup undo"])
    end
    return #batch
end

-- /sru debug: zeigt, wie das Addon die Makros liest (Fehlersuche im Spiel, Text bewusst unübersetzt)
function SR.DebugMacros()
    local P = function(...) print("|cff33ff99SRU|r", ...) end
    P("macros =", tostring(SR.db.macros), "| combat =", tostring(InCombatLockdown()),
        "| GetMacroInfo/EditMacro:", type(GetMacroInfo), type(EditMacro),
        "| MAX:", tostring(MAX_ACCOUNT_MACROS), tostring(MAX_CHARACTER_MACROS))
    local known, found = SR.KnownRanks(), 0
    for index = 1, MacroCount() do
        local name, icon, body = GetMacroInfo(index)
        if type(body) == "string" then
            for _, m in ipairs(MacroSpells(body)) do
                local spell, sub = m.name, m.sub
                found = found + 1
                local ranks, list = known[spell], {}
                for _, r in ipairs(ranks or {}) do list[#list + 1] = r.id .. "=" .. tostring(r.sub) end
                P(("#%d %q icon=%s: [%s] (%s) -> known: %s"):format(index, tostring(name), tostring(icon), spell, sub,
                    #list > 0 and table.concat(list, ", ") or "NONE"))
                local best = ranks and ranks[#ranks]
                if best then
                    local after = ReplaceRanks(body, { name = spell, rank = best.rank, sub = best.sub })
                    P("   would change:", tostring(after ~= body), "| length", #after)
                else
                    local similar = {}
                    for n in pairs(known) do
                        if n:lower():find(spell:lower(), 1, true) or spell:lower():find(n:lower(), 1, true) then
                            similar[#similar + 1] = "[" .. n .. "]"
                        end
                    end
                    P("   similar names in spellbook:", #similar > 0 and table.concat(similar, " ") or "none")
                end
            end
        end
    end
    P("macros with a rank:", found)
    P("log since login (" .. #SR.debugLog .. "):")
    for _, line in ipairs(SR.debugLog) do P("  " .. line) end
end

function SR.UndoMacros()
    if #undo == 0 then SR.Print(L["Nichts zum Rückgängigmachen."]) return end
    if InCombatLockdown() then SR.Print(L["Im Kampf nicht möglich."]) return end
    local n = 0
    for _, u in ipairs(undo) do
        for index = 1, MacroCount() do
            local name, icon, body = GetMacroInfo(index)
            if name == u.name and body == u.new then
                if Edit(index, name, icon, u.old) then n = n + 1 end
                break
            end
        end
    end
    undo = {}
    SR.Print(L["%d Makros zurückgesetzt."]:format(n))
end

---------------------------------------------------------------------------------------------------
-- Umschalt + Mausrad
---------------------------------------------------------------------------------------------------
local wheelOn = {} -- Knöpfe, deren Mausrad gerade von uns an ist
local hooked = setmetatable({}, { __mode = "k" })
local buttons, buttonsAt = nil, -100
local function Now() return (GetTime and GetTime()) or 0 end

-- Mausrad hoch: höherer Rang, runter: niedrigerer. Nicht der höchste → der Platz gilt als behalten.
-- Mausrad auf einem Makro: den ersten Zauber mit bekannten Rängen im Makrotext einen Rang weiter
local function WheelMacro(button, index, up)
    local m = index and SR.MacroRank(index)
    SR.Log("wheel macro", index, m and m.spell, m and m.sub, m and #m.ranks, m and m.current)
    if not m or #m.ranks < 2 then return end
    local to = m.ranks[m.current + (up and 1 or -1)]
    if m.id == nil and not up then to = m.ranks[m.current] end -- unbekannter Rang im Makro: runter = nächstniedriger
    if not to then -- schon am Ende: kurzer Anschlag
        pcall(SR.RankPop, button, up, up and L["Höchster Rang"] or m.sub, true)
        return
    end
    local new = ReplaceExact(m.body, m.spell .. "(" .. m.sub .. ")", m.spell .. "(" .. to.sub .. ")")
    if new == m.body or #new > MAX_BODY then return end
    if Edit(index, m.name, m.icon, new) then
        -- beim Zauber spielt das Spiel den Ablege-Sound selbst (PlaceAction), beim Makro nicht
        pcall(PlaySound, SOUNDKIT and SOUNDKIT.IG_ABILITY_ICON_DROP or 838)
        pcall(SR.RankPop, button, up, to.sub) -- rein optisch, darf nie stören
    end
end

local function OnWheel(self, delta)
    if not (IsShiftKeyDown and IsShiftKeyDown()) or not SR.db.wheel or InCombatLockdown() or GetCursorInfo() then return end
    local slot = SR.SlotOf(self)
    if not (slot and HasAction(slot)) then return end
    local kind, id, subType = GetActionInfo(slot)
    SR.Log("wheel slot", slot, kind, id, subType, GetActionText and GetActionText(slot), "macro", SR.MacroIndexAt(slot))
    if kind == "macro" then return WheelMacro(self, SR.MacroIndexAt(slot), delta > 0) end
    if kind ~= "spell" then return end
    local ranks = SR.KnownRanks()[SR.SpellName(id) or ""]
    if not ranks or #ranks < 2 then return end
    local rank, current = SR.SpellRank(id) or 0, 1
    for i, r in ipairs(ranks) do if r.id == id or r.rank <= rank then current = i end end
    local up = delta > 0
    local to = ranks[current + (up and 1 or -1)]
    if not to or to.id == id then -- schon am Ende: kurzer Anschlag
        pcall(SR.RankPop, self, up, up and L["Höchster Rang"] or ranks[current].sub, true)
        return
    end
    if SR.PlaceSpell(slot, to.id) then
        SR.Kept()[slot] = nil -- Mausrad wechselt nur; behalten setzt man ausdrücklich im Prüffenster
        pcall(SR.RankPop, self, up, to.sub) -- rein optisch, darf nie stören
    end
end
SR.OnWheel = OnWheel

function SR.SetWheel(on)
    if InCombatLockdown() then return end
    if on and SR.db.wheel then
        if Now() - buttonsAt > 30 then buttons, buttonsAt = SR.ActionButtons(), Now() end -- nicht bei jedem Umschalt neu suchen
        for _, b in ipairs(buttons) do
            if not hooked[b] then hooked[b] = true; b:HookScript("OnMouseWheel", OnWheel) end
            if not wheelOn[b] and not (b.IsMouseWheelEnabled and b:IsMouseWheelEnabled()) then
                b:EnableMouseWheel(true)
                wheelOn[b] = true
            end
        end
    else
        for b in pairs(wheelOn) do b:EnableMouseWheel(false); wheelOn[b] = nil end
    end
end

local events = CreateFrame("Frame")
events:RegisterEvent("MODIFIER_STATE_CHANGED")
events:RegisterEvent("PLAYER_REGEN_DISABLED")
events:SetScript("OnEvent", function(_, event, key, down)
    if event == "PLAYER_REGEN_DISABLED" then
        SR.SetWheel(false) -- kommt noch vor der Kampfsperre
    elseif key == "LSHIFT" or key == "RSHIFT" then
        SR.SetWheel(down == 1)
    end
end)
