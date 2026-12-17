-- SpellRankUp: When a higher rank of a spell is learned, it replaces the old rank on the action bars.
-- Only slots currently holding a lower rank of the same spell; nothing else is touched.
local ADDON, SR = ...
_G.SpellRankUp = SR
local L = SR.L

local NUM_SLOTS = 180 -- all action slots incl. stance/form bars; empty slots are skipped
local PREFIX = "|cff66ccffSpellRankUp|r: "

SR.known = nil   -- [spellID] = true: all spells that were in the spellbook since login
SR.pending = {}  -- [spellID] = true: newly learned, not yet put on the bars
SR.rankTries = {} -- [spellID] = attempts while the rank text is still missing

-- Short log for learning and macros (only until reload), /sru debug shows it; untranslated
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
-- Spell functions: depending on the client global (old) or in C_Spell/C_SpellBook (new, e.g. Forever)
---------------------------------------------------------------------------------------------------
local function SpellName(id)
    if C_Spell and C_Spell.GetSpellName then
        local ok, n = pcall(C_Spell.GetSpellName, id)
        if ok and n then return n end
    end
    if GetSpellInfo then return (GetSpellInfo(id)) end
end

-- Rank text ("Rang 3") and rank number; spells without a number in the rank text (e.g. "Volksfähigkeit") have no rank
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

-- Puts the spell on the slot (cursor must be empty); true if it worked
function SR.PlaceSpell(slot, id)
    ClearCursor()
    PickupSpellAny(id)
    local ok = GetCursorInfo() ~= nil
    if ok then PlaceAction(slot) end
    ClearCursor()
    return ok
end

-- Slots whose low rank the player wants to keep: [slot] = spell ID. Only valid while exactly this
-- rank is there (set only via right-click in "Leisten prüfen").
function SR.Kept()
    SpellRankUpCharDB = SpellRankUpCharDB or {}
    SpellRankUpCharDB.keep = SpellRankUpCharDB.keep or {}
    return SpellRankUpCharDB.keep
end

-- All spells in the player's spellbook (not pet spells)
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
-- Replacing
---------------------------------------------------------------------------------------------------
-- All slots holding a lower rank of newID (without kept ones)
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

-- Is there any slot to replace for the pending spells?
local function HasWork()
    for id in pairs(SR.pending) do
        if SR.SlotsFor(id)[1] then return true end
    end
    return false
end

-- Fly-in animation (Animation.lua): purely visual, must never interfere with replacing
local function Animate(placed)
    if next(placed) and SR.db.enabled and SR.db.animation ~= false and SR.Animate then pcall(SR.Animate, placed) end
end
SR.AnimatePlaced = Animate

---------------------------------------------------------------------------------------------------
-- Ranks replaced by the game itself (e.g. for rogues): only for the animation
---------------------------------------------------------------------------------------------------
local bars = {} -- [slot] = spell ID: bars at the last snapshot, i.e. before learning

local function RememberBars()
    wipe(bars)
    for slot = 1, NUM_SLOTS do
        if HasAction(slot) then
            local kind, id = GetActionInfo(slot)
            if kind == "spell" then bars[slot] = id end
        end
    end
end

-- { [slot] = spell ID }: slots where the game replaced a lower rank with one of the just learned
-- ones. What the player moves themselves is not newly learned and does not count.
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

-- Snapshot the bars again once nothing has changed there for 2 s. If a check is pending, it does that itself:
-- it still needs the old state first.
local barsChange = 0
local function BarsChanged()
    barsChange = barsChange + 1
    local this = barsChange
    C_Timer.After(2, function()
        if this == barsChange and not SR.checkQueued then RememberBars() end
    end)
end

-- Puts all newly learned ranks on the bars. In combat or with something on the cursor: later.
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
        -- only report if a slot is really replaced (not for form spells), once per combat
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
    -- Right after learning the client sometimes does not know the rank text yet: retry such spells up to 5×
    -- 1 s later each (otherwise they would be missing on the bars and in the macros)
    local later
    for id in pairs(SR.pending) do
        if SpellName(id) and not SpellRank(id) and (SR.rankTries[id] or 0) < 5 then
            SR.rankTries[id] = (SR.rankTries[id] or 0) + 1
            later = later or {}
            later[id] = true
        end
    end
    -- lower ranks first so that when learning several ranks at once the highest remains
    local ids = {}
    for id in pairs(SR.pending) do if not (later and later[id]) then ids[#ids + 1] = id end end
    table.sort(ids, function(a, b) return (SpellRank(a) or 0) < (SpellRank(b) or 0) end)
    wipe(SR.pending)
    if later then
        for id in pairs(later) do SR.pending[id] = true end
        C_Timer.After(1, SR.Process)
    end
    local placed = {} -- [slot] = spell ID that last landed there (for the animation)
    local macros = {} -- new ranks for the macros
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

-- Note new spells in the spellbook. With shapeshifting spells come and go: whatever was in the
-- spellbook once therefore stays known and does not count as newly learned again.
function SR.Check()
    SR.checkQueued = nil
    local now, count = ReadSpellBook()
    if count == 0 then return end -- spellbook not loaded (yet)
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
-- Events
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
        if SR.db.macros == nil then SR.db.macros = false end -- macros only if the player wants it
        if SR.db.wheel == nil then SR.db.wheel = true end
    elseif event == "PLAYER_LOGIN" then
        -- initial state: what is already known at login does not count as newly learned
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

-- Settings (also in the gear on the book page): key in SpellRankUpDB and text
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
