-- SpellRankUp: Wird ein höherer Rang eines Zaubers gelernt, ersetzt er den alten Rang auf den Aktionsleisten.
-- Nur Plätze, auf denen gerade ein niedrigerer Rang desselben Zaubers liegt; sonst wird nichts angefasst.
local ADDON, SR = ...
_G.SpellRankUp = SR
local L = SR.L

local NUM_SLOTS = 180 -- alle Aktionsplätze inkl. Haltungs-/Gestaltleisten; leere Plätze werden übersprungen
local PREFIX = "|cff66ccffSpellRankUp|r: "

SR.known = nil   -- [spellID] = true: alle Zauber, die seit dem Einloggen im Zauberbuch standen
SR.pending = {}  -- [spellID] = true: neu gelernt, noch nicht auf die Leisten gebracht
SR.rankTries = {} -- [spellID] = Versuche, solange der Rang-Text noch fehlt

-- Kurzes Protokoll fürs Lernen und die Makros (nur bis zum Neuladen), /sru debug zeigt es; unübersetzt
SR.debugLog = {}
function SR.Log(...)
    local parts = {}
    for i = 1, select("#", ...) do parts[#parts + 1] = tostring((select(i, ...))) end
    local log = SR.debugLog
    log[#log + 1] = ("%.1f %s"):format(GetTime and GetTime() or 0, table.concat(parts, " "))
    if #log > 40 then table.remove(log, 1) end
end

function SR.Print(msg)
    (DEFAULT_CHAT_FRAME or { AddMessage = print }):AddMessage(PREFIX .. msg)
end

---------------------------------------------------------------------------------------------------
-- Zauber-Funktionen: je nach Client global (alt) oder in C_Spell/C_SpellBook (neu, z. B. Forever)
---------------------------------------------------------------------------------------------------
local function SpellName(id)
    if C_Spell and C_Spell.GetSpellName then
        local ok, n = pcall(C_Spell.GetSpellName, id)
        if ok and n then return n end
    end
    if GetSpellInfo then return (GetSpellInfo(id)) end
end

-- Rang-Text („Rang 3“) und Rang-Zahl; Zauber ohne Zahl im Rang-Text (z. B. „Volksfähigkeit“) haben keinen Rang
local function SpellRank(id)
    local sub
    if C_Spell and C_Spell.GetSpellSubtext then
        local ok, s = pcall(C_Spell.GetSpellSubtext, id)
        if ok then sub = s end
    end
    if (not sub or sub == "") and GetSpellSubtext then
        local ok, s = pcall(GetSpellSubtext, id)
        if ok then sub = s end
    end
    if not sub or sub == "" then return nil end
    return tonumber(sub:match("%d+")), sub
end

local function PickupSpellAny(id)
    if C_Spell and C_Spell.PickupSpell then return C_Spell.PickupSpell(id) end
    if PickupSpell then return PickupSpell(id) end
end
SR.SpellName, SR.SpellRank, SR.NUM_SLOTS = SpellName, SpellRank, NUM_SLOTS

-- Legt den Zauber auf den Platz (Mauszeiger muss leer sein); true, wenn es geklappt hat
function SR.PlaceSpell(slot, id)
    ClearCursor()
    PickupSpellAny(id)
    local ok = GetCursorInfo() ~= nil
    if ok then PlaceAction(slot) end
    ClearCursor()
    return ok
end

-- Plätze, deren niedrigen Rang der Spieler behalten will: [Platz] = Zauber-ID. Gilt nur, solange genau dieser
-- Rang dort liegt (gesetzt nur per Rechtsklick in „Leisten prüfen“).
function SR.Kept()
    SpellRankUpCharDB = SpellRankUpCharDB or {}
    SpellRankUpCharDB.keep = SpellRankUpCharDB.keep or {}
    return SpellRankUpCharDB.keep
end

-- Alle Zauber im Zauberbuch des Spielers (Begleiter-Zauber nicht)
local function ReadSpellBook()
    local set, count = {}, 0
    local function add(id)
        if type(id) == "number" and id > 0 and not set[id] then set[id] = true; count = count + 1 end
    end
    if C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines and C_SpellBook.GetSpellBookItemInfo then
        local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
        local spellType = Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.Spell or 1
        for line = 1, C_SpellBook.GetNumSpellBookSkillLines() or 0 do
            local info = C_SpellBook.GetSpellBookSkillLineInfo(line)
            if info then
                for i = info.itemIndexOffset + 1, info.itemIndexOffset + info.numSpellBookItems do
                    local item = C_SpellBook.GetSpellBookItemInfo(i, bank)
                    if item and item.itemType == spellType then add(item.spellID or item.actionID) end
                end
            end
        end
    elseif GetNumSpellTabs and GetSpellTabInfo and GetSpellBookItemInfo then
        for tab = 1, GetNumSpellTabs() do
            local _, _, offset, num = GetSpellTabInfo(tab)
            for i = offset + 1, offset + num do
                local kind, id = GetSpellBookItemInfo(i, BOOKTYPE_SPELL or "spell")
                if kind == "SPELL" then add(id) end
            end
        end
    end
    return set, count
end
SR.ReadSpellBook = ReadSpellBook

---------------------------------------------------------------------------------------------------
-- Ersetzen
---------------------------------------------------------------------------------------------------
-- Alle Plätze, auf denen ein niedrigerer Rang von newID liegt (ohne behaltene)
function SR.SlotsFor(newID)
    local name = SpellName(newID)
    local rank = SpellRank(newID)
    if not name or not rank then return {} end
    local slots, keep = {}, SR.Kept()
    for slot = 1, NUM_SLOTS do
        if HasAction(slot) then
            local kind, id = GetActionInfo(slot)
            if kind == "spell" and id ~= newID and keep[slot] ~= id and SpellName(id) == name then
                local old = SpellRank(id)
                if not old or old < rank then slots[#slots + 1] = slot end
            end
        end
    end
    return slots
end

-- Gibt es für die vorgemerkten Zauber überhaupt einen Platz zu ersetzen?
local function HasWork()
    for id in pairs(SR.pending) do
        if SR.SlotsFor(id)[1] then return true end
    end
    return false
end

-- Flug-Animation (Animation.lua): rein optisch, darf das Ersetzen nie stören
local function Animate(placed)
    if next(placed) and SR.db.enabled and SR.db.animation ~= false and SR.Animate then pcall(SR.Animate, placed) end
end
SR.AnimatePlaced = Animate

---------------------------------------------------------------------------------------------------
-- Vom Spiel selbst ersetzte Ränge (z. B. beim Schurken): nur für die Animation
---------------------------------------------------------------------------------------------------
local bars = {} -- [Platz] = Zauber-ID: Leisten beim letzten Merken, also vor dem Lernen

local function RememberBars()
    wipe(bars)
    for slot = 1, NUM_SLOTS do
        if HasAction(slot) then
            local kind, id = GetActionInfo(slot)
            if kind == "spell" then bars[slot] = id end
        end
    end
end

-- { [Platz] = Zauber-ID }: Plätze, auf denen das Spiel einen niedrigeren Rang durch einen der gerade gelernten
-- ersetzt hat. Was der Spieler selbst umlegt, ist nicht neu gelernt und zählt nicht.
local function ReplacedByGame()
    local found = {}
    for slot, old in pairs(bars) do
        if HasAction(slot) then
            local kind, id = GetActionInfo(slot)
            if kind == "spell" and id ~= old and SR.pending[id] and SpellName(id) == SpellName(old) then
                local rank = SpellRank(id)
                if rank and (SpellRank(old) or 0) < rank then found[slot] = id end
            end
        end
    end
    return found
end

-- Leisten neu merken, sobald sich dort 2 s nichts mehr ändert. Steht eine Prüfung an, macht sie das selbst:
-- sie braucht vorher noch den alten Stand.
local barsChange = 0
local function BarsChanged()
    barsChange = barsChange + 1
    local this = barsChange
    C_Timer.After(2, function()
        if this == barsChange and not SR.checkQueued then RememberBars() end
    end)
end

-- Bringt alle neu gelernten Ränge auf die Leisten. Im Kampf oder mit etwas am Mauszeiger: später.
function SR.Process()
    if not next(SR.pending) then return end
    do
        local ids = {}
        for id in pairs(SR.pending) do ids[#ids + 1] = id .. "=" .. tostring(SpellRank and select(2, SpellRank(id))) end
        SR.Log("Process", table.concat(ids, ","), "bars", SR.db.enabled, "macros", SR.db.macros,
            "combat", InCombatLockdown(), "cursor", GetCursorInfo() ~= nil)
    end
    if not SR.db.enabled and not SR.db.macros then wipe(SR.pending) return end
    if InCombatLockdown() then
        if not SR.waitCombat then
            SR.waitCombat = true
            SR.frame:RegisterEvent("PLAYER_REGEN_ENABLED")
        end
        -- nur melden, wenn wirklich ein Platz ersetzt wird (nicht bei Gestalt-Zaubern), einmal je Kampf
        if not SR.waitTold and SR.db.enabled and HasWork() then
            SR.waitTold = true
            SR.Print(L["Im Kampf – die Aktionsleiste wird nach dem Kampf aktualisiert."])
        end
        return
    end
    if GetCursorInfo() then
        if not SR.waitCursor then
            SR.waitCursor = true
            C_Timer.After(1, function() SR.waitCursor = nil; SR.Process() end)
        end
        return
    end
    -- Direkt nach dem Lernen kennt der Client den Rang-Text manchmal noch nicht: solche Zauber bis zu 5× je
    -- 1 s später noch einmal (sonst fehlten sie auf den Leisten und in den Makros)
    local later
    for id in pairs(SR.pending) do
        if SpellName(id) and not SpellRank(id) and (SR.rankTries[id] or 0) < 5 then
            SR.rankTries[id] = (SR.rankTries[id] or 0) + 1
            later = later or {}
            later[id] = true
        end
    end
    -- niedrigere Ränge zuerst, damit beim Lernen mehrerer Ränge auf einmal der höchste übrig bleibt
    local ids = {}
    for id in pairs(SR.pending) do if not (later and later[id]) then ids[#ids + 1] = id end end
    table.sort(ids, function(a, b) return (SpellRank(a) or 0) < (SpellRank(b) or 0) end)
    wipe(SR.pending)
    if later then
        for id in pairs(later) do SR.pending[id] = true end
        C_Timer.After(1, SR.Process)
    end
    local placed = {} -- [Platz] = Zauber-ID, die zuletzt dort gelandet ist (für die Animation)
    local macros = {} -- neue Ränge für die Makros
    for _, id in ipairs(ids) do
        local done = 0
        for _, slot in ipairs(SR.db.enabled and SR.SlotsFor(id) or {}) do
            if SR.PlaceSpell(slot, id) then
                done = done + 1
                placed[slot] = id
            end
        end
        local rank, sub = SpellRank(id)
        if done > 0 then
            SR.Print(L["%s (%s) liegt jetzt auf der Aktionsleiste (%d×)."]:format(SpellName(id), sub, done))
        end
        if rank and SpellName(id) then macros[#macros + 1] = { name = SpellName(id), rank = rank, sub = sub } end
    end
    Animate(placed)
    local names = {}
    for _, m in ipairs(macros) do names[#names + 1] = m.name .. "/" .. tostring(m.sub) end
    SR.Log("macro ranks", #names > 0 and table.concat(names, ", ") or "none")
    if SR.db.macros and SR.UpdateMacros then SR.UpdateMacros(macros) end
end

-- Neue Zauber im Zauberbuch vormerken. Beim Gestaltwandel kommen und gehen Zauber: was schon einmal im
-- Zauberbuch stand, bleibt deshalb bekannt und gilt nicht wieder als neu gelernt.
function SR.Check()
    SR.checkQueued = nil
    local now, count = ReadSpellBook()
    if count == 0 then return end -- Zauberbuch (noch) nicht geladen
    if SR.known then
        for id in pairs(now) do
            if not SR.known[id] then
                SR.known[id] = true
                SR.pending[id] = true
                SR.Log("new in spellbook", id, SpellName(id))
            end
        end
    else
        SR.known = now
        SR.Log("baseline", count)
    end
    if next(SR.pending) then Animate(ReplacedByGame()) end
    SR.Process()
    RememberBars()
end

local function QueueCheck()
    if SR.checkQueued then return end
    SR.checkQueued = true
    C_Timer.After(0.5, SR.Check)
end

---------------------------------------------------------------------------------------------------
-- Ereignisse
---------------------------------------------------------------------------------------------------
local frame = CreateFrame("Frame")
SR.frame = frame
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 ~= ADDON then return end
        SpellRankUpDB = SpellRankUpDB or {}
        SR.db = SpellRankUpDB
        if SR.db.enabled == nil then SR.db.enabled = true end
        if SR.db.animation == nil then SR.db.animation = true end
        if SR.db.macros == nil then SR.db.macros = false end -- Makros nur, wenn der Spieler es will
        if SR.db.wheel == nil then SR.db.wheel = true end
    elseif event == "PLAYER_LOGIN" then
        -- Ausgangsstand: was beim Einloggen schon bekannt ist, gilt nicht als neu gelernt
        local now, count = ReadSpellBook()
        if count > 0 then SR.known = now end
        SR.Log("login, spellbook", count)
        RememberBars()
        self:RegisterEvent("ACTIONBAR_SLOT_CHANGED")
        self:RegisterEvent("SPELLS_CHANGED")
        self:RegisterEvent("LEARNED_SPELL_IN_TAB")
        self:RegisterEvent("LEARNED_SPELL_IN_SKILL_LINE")
    elseif event == "LEARNED_SPELL_IN_TAB" or event == "LEARNED_SPELL_IN_SKILL_LINE" then
        if type(arg1) == "number" then SR.pending[arg1] = true end
        SR.Log(event, arg1)
        QueueCheck()
    elseif event == "SPELLS_CHANGED" then
        QueueCheck()
    elseif event == "ACTIONBAR_SLOT_CHANGED" then
        BarsChanged()
    elseif event == "PLAYER_REGEN_ENABLED" then
        SR.waitCombat, SR.waitTold = nil, nil
        self:UnregisterEvent("PLAYER_REGEN_ENABLED")
        SR.Process()
    end
end)

---------------------------------------------------------------------------------------------------
-- /spellrankup
---------------------------------------------------------------------------------------------------
local function Status()
    SR.Print(SR.db.enabled and L["An: Neu gelernte Ränge ersetzen den alten Rang auf der Aktionsleiste."]
        or L["Aus: Die Aktionsleiste bleibt, wie sie ist."])
end

-- Einstellungen (auch im Zahnrad auf der Buchseite): Schlüssel in SpellRankUpDB und Text
SR.OPTIONS = {
    { key = "enabled", label = L["Neue Ränge auf die Leisten legen"] },
    { key = "animation", label = L["Flug-Animation"] },
    { key = "macros", label = L["Ränge in Makros anpassen"] },
    { key = "wheel", label = L["Rang wechseln mit Umschalt + Mausrad"] },
}
function SR.GetOption(key) return SR.db[key] == true end
function SR.SetOption(key, on)
    SR.db[key] = on and true or false
    if key == "enabled" and not on then wipe(SR.pending) end
    if key == "wheel" and SR.SetWheel then SR.SetWheel(false) end
end
local function Toggle(key)
    SR.SetOption(key, not SR.GetOption(key))
    for _, option in ipairs(SR.OPTIONS) do
        if option.key == key then
            SR.Print((SR.GetOption(key) and L["%s: an"] or L["%s: aus"]):format(option.label))
        end
    end
end
local HELP = L["Befehle: /spellrankup on | off | anim | macro | wheel | check | fix | undo | train"]

SLASH_SPELLRANKUP1 = "/spellrankup"
SLASH_SPELLRANKUP2 = "/sru"
SlashCmdList.SPELLRANKUP = function(msg)
    msg = (msg or ""):lower():match("^%s*(%S*)")
    if msg == "on" then SR.db.enabled = true; Status()
    elseif msg == "off" then SR.db.enabled = false; wipe(SR.pending); Status()
    elseif msg == "anim" then Toggle("animation")
    elseif msg == "macro" or msg == "macros" then Toggle("macros")
    elseif msg == "wheel" then Toggle("wheel")
    elseif msg == "check" then if SR.ShowCheck then SR.ShowCheck() end
    elseif msg == "fix" then if SR.FixBars then SR.FixBars() end
    elseif msg == "undo" then if SR.UndoMacros then SR.UndoMacros() end
    elseif msg == "debug" then if SR.DebugMacros then SR.DebugMacros() end
    elseif msg == "train" then
        if SR.PrintTraining then SR.PrintTraining() end
    elseif msg == "" or msg == "status" then Status(); SR.Print(HELP)
    else SR.Print(HELP) end
end
