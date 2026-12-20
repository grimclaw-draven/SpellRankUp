-- SpellRankUp: ranks at the trainer.
--   * Which ranks the char can learn at the trainer now and which come next (SR.TrainingPlan).
--   * "Nicht lernen" per spell and char, with a lock on learning (BuyTrainerService), via right-click
--     (hunters: hidden in the display only, no lock; in the "Wildtierausbildung" window
--     only what the pet already knows is hidden and the open ranks are grouped).
--   * At the trainer: remember prices and offers (account-wide), at the pet trainer also unknown abilities.
--   * Warlock: grimoires of the demon trainer (vendor).
-- Data: RankData.lua, PetData.lua.
local _, SR = ...
local L = SR.L

---------------------------------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------------------------------
-- Calls fn protected; nil on error or missing function
local function Try(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a, b, c, d = pcall(fn, ...)
    if ok then return a, b, c, d end
end
SR.Try = Try

local function IsKnown(spellID)
    if C_SpellBook and Try(C_SpellBook.IsSpellKnown, spellID) then return true end
    return (Try(IsPlayerSpell, spellID) or Try(IsSpellKnown, spellID)) and true or false
end

local function Saved()
    SpellRankUpDB = SpellRankUpDB or {}
    SpellRankUpDB.trainerCosts = SpellRankUpDB.trainerCosts or {}   -- [spellID] = copper
    SpellRankUpDB.trainerOffers = SpellRankUpDB.trainerOffers or {} -- [class token] = { [spellID] = level }
    SpellRankUpDB.petSkills = SpellRankUpDB.petSkills or {}         -- [spellID] = { name, rank, level } (pet trainer)
    return SpellRankUpDB
end

local function SavedChar()
    SpellRankUpCharDB = SpellRankUpCharDB or {}
    SpellRankUpCharDB.skip = SpellRankUpCharDB.skip or {} -- [key] = true
    SpellRankUpCharDB.petKnown = SpellRankUpCharDB.petKnown or {} -- [spellID] = true: learned at the pet trainer or known by a demon
    return SpellRankUpCharDB
end

local function ClassFile()
    local _, classFile = UnitClass("player")
    return classFile
end

---------------------------------------------------------------------------------------------------
-- Spells of the player's own class (from RankData.lua)
---------------------------------------------------------------------------------------------------
-- spells: list of spells; each rank knows its spell (rank.spell) and its number (rank.index).
-- Stored keys carry the class token: "warrior-rend".
local spells, spellsOf, rankByID

local function ClassSpells()
    local classFile = ClassFile()
    if spellsOf == classFile then return spells end
    spellsOf, spells, rankByID = classFile, nil, {}
    local make = classFile and SR.RANK_DATA and SR.RANK_DATA[classFile]
    local ok, list = pcall(make or error)
    if not ok or type(list) ~= "table" then return nil end
    local prefix = classFile:lower() .. "-"
    for _, spell in ipairs(list) do
        spell.id = prefix .. spell.key
        if spell.races then
            local set = {}
            for _, race in ipairs(spell.races) do set[race] = true end
            spell.raceSet = set
        end
        for i, rank in ipairs(spell.ranks) do
            rank.spell, rank.index = spell, i
            rankByID[rank.spellID] = rank
        end
    end
    spells = list
    return spells
end
SR.ClassSpells = ClassSpells

-- Rank (from the data) for a spell ID, or nil
function SR.RankByID(spellID)
    ClassSpells()
    return rankByID and rankByID[spellID]
end

---------------------------------------------------------------------------------------------------
-- Pet abilities: hunter pets, warlock demons
---------------------------------------------------------------------------------------------------
-- Same structure as the spells from RankData.lua, plus pet = true. Data: PetData.lua.
--   Hunter: pet abilities (key "pet-growl"), separate = true: each rank counts as learned on its own. What the
--     pet trainer shows beyond that (ReadPetTrainer) is added, under the same name to the same
--     ability, otherwise with the key "name:…" like when hiding in the trainer window (Subject).
--   Warlock: grimoires (key "demon-firebolt"), learned see ReadDemon.
local petSpells
local petRanks, petByName = {}, {} -- hunter: [spellID] = rank, [name in game] = ability
local demonRanks = {} -- all ranks of the demon spells
local demonItems = {} -- [itemID of the grimoire] = rank

local function DemonSpells()
    local list = SR.DEMON_DATA and SR.DEMON_DATA() or {}
    demonRanks, demonItems = {}, {}
    for _, spell in ipairs(list) do
        spell.id, spell.pet = "demon-" .. spell.key, true
        for i, rank in ipairs(spell.ranks) do
            rank.spell, rank.index, rank.source = spell, i, "trainer"
            demonRanks[#demonRanks + 1] = rank
            demonItems[rank.itemID] = rank
        end
    end
    return list
end

local function PetSpells()
    if petSpells then return petSpells end
    petSpells = {}
    if ClassFile() == "WARLOCK" then
        petSpells = DemonSpells()
        return petSpells
    end
    if ClassFile() ~= "HUNTER" then return petSpells end
    petSpells = SR.PET_DATA and SR.PET_DATA() or {}
    petRanks, petByName = {}, {}
    for _, spell in ipairs(petSpells) do
        spell.id, spell.pet, spell.separate = "pet-" .. spell.key, true, true
        petByName[SR.SpellLabel(spell)] = spell
        for _, rank in ipairs(spell.ranks) do
            rank.spell, rank.source = spell, "trainer"
            petRanks[rank.spellID] = rank
        end
    end
    local skills = SpellRankUpDB and SpellRankUpDB.petSkills
    for id, s in pairs(type(skills) == "table" and skills or {}) do
        local rank = petRanks[id]
        if rank then
            if s.level > 0 then rank.level = s.level end -- the trainer's level applies
        else
            local spell = petByName[s.name]
            if not spell then
                spell = { id = "name:" .. s.name, name = s.name, pet = true, separate = true, ranks = {} }
                petByName[s.name] = spell
                petSpells[#petSpells + 1] = spell
            end
            rank = { spell = spell, spellID = id, rank = s.rank, level = math.max(s.level, 1), source = "trainer" }
            spell.ranks[#spell.ranks + 1] = rank
            petRanks[id] = rank
        end
    end
    for _, spell in ipairs(petSpells) do
        table.sort(spell.ranks, function(a, b)
            if a.rank ~= b.rank then return a.rank < b.rank end
            return a.spellID < b.spellID
        end)
        for i, rank in ipairs(spell.ranks) do rank.index = i end
    end
    return petSpells
end

-- Pet ability for an offer (spell ID or name), hunter only
local function PetSkill(id, name)
    if ClassFile() ~= "HUNTER" then return nil end
    PetSpells()
    local rank = id and petRanks[id]
    return rank and rank.spell or petByName[name or ""], rank
end

-- Pet ability learned? Remembered at the trainer, or the hunter knows it or the spell he learns with it
local function IsKnownOrPet(spellID)
    if SavedChar().petKnown[spellID] or IsKnown(spellID) then return true end
    local rank = petRanks[spellID]
    return rank ~= nil and rank.teachID ~= nil and IsKnown(rank.teachID)
end

---------------------------------------------------------------------------------------------------
-- Texts
---------------------------------------------------------------------------------------------------
-- Name in the game language, otherwise the English one from the data
function SR.SpellLabel(spell, spellID)
    local id = spellID or spell.ranks[1].spellID
    local n = (C_Spell and Try(C_Spell.GetSpellName, id)) or Try(GetSpellInfo, id)
    if type(n) == "string" and n ~= "" then return n end
    return spell.variant and (spell.name .. ": " .. spell.variant) or spell.name
end

function SR.RankLabel(rank)
    if rank.name then return rank.name end
    return rank.rank and L["Rang %d"]:format(rank.rank) or ""
end

-- "Name Rang 3" (without rank only the name)
function SR.OfferLabel(offer)
    local name, rank = SR.SpellLabel(offer.spell, offer.rank.spellID), SR.RankLabel(offer.rank)
    return rank ~= "" and (name .. " " .. rank) or name
end

function SR.RankIcon(rank)
    local tex = (C_Spell and Try(C_Spell.GetSpellTexture, rank.spellID)) or Try(GetSpellTexture, rank.spellID)
    return tex or ("Interface\\Icons\\" .. (rank.spell.icon or "inv_misc_questionmark"))
end

function SR.Coins(copper)
    local fn = (C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString) or GetCoinTextureString
    return Try(fn, copper) or tostring(copper)
end

-- Sum of known prices in copper
function SR.Sum(offers)
    local sum = 0
    for _, offer in ipairs(offers) do sum = sum + (offer.cost or 0) end
    return sum
end

-- Gold of the char in copper
function SR.Money() return Try(GetMoney) or 0 end

-- price red if the gold is not enough
function SR.Afford(text, copper)
    if text == "" or (copper or 0) <= SR.Money() then return text end
    return "|cffc41e1e" .. text .. "|r"
end

---------------------------------------------------------------------------------------------------
-- Before/after: what a learnable rank brings over the highest learned one (book page only, "jetzt lernbar")
---------------------------------------------------------------------------------------------------
-- Numbers from the spell description, language-independent: "1,234"/"1.234" (thousands) = 1234, "2,5"/"2.5" = 2.5
-- Result: numbers and their position in the text (for the kind of effect)
local function Numbers(text)
    local list, at = {}, {}
    for pos, raw in text:gmatch("()(%d[%d%.,]*)") do
        raw = raw:gsub("[%.,]$", "")
        local n
        if raw:match("^%d+[%.,]%d%d%d$") or raw:match("^%d+[%.,]%d%d%d[%.,]%d%d%d$") then
            n = tonumber((raw:gsub("[%.,]", "")))
        else
            n = tonumber((raw:gsub(",", ".")))
        end
        if n then list[#list + 1] = n; at[#at + 1] = pos end
    end
    return list, at
end

-- Kind of effect from the sentence around the changed number. Word stems per game language, lower case:
--   * "absorb…" in the sentence = shield ("Absorbiert 120 Schaden").
--   * otherwise the word for healing or damage closest to the number counts (Dampen Magic: "Schaden um
--     bis zu 60 … und Heilzauber um bis zu 120" – the 60 belongs to damage, report 2026-12-09).
--   * Damage that is only reduced and not dealt is protection = shield (Dampen Magic); Frostbolt
--     ("verursacht … Frostschaden und verringert das Bewegungstempo") stays damage.
--   No match: nil (then the generic arrow).
local KIND_WORDS = {
    enUS = { shield = { "absorb" }, heal = { "heal" }, damage = { "damage" },
        reduce = { "reduc" }, deal = { "deal", "causing", "inflict" } },
    -- ignore: words that contain a keyword but mean nothing ("Heiligschaden" is not healing, Consecration;
    -- report 2026-12-17)
    deDE = { shield = { "absorb" }, heal = { "heil" }, damage = { "schaden" },
        reduce = { "verringer", "reduzier" }, deal = { "verursach", "fügt " }, ignore = { "heilig" } },
    frFR = { shield = { "absorb" }, heal = { "soign", "soins" }, damage = { "dégâts" },
        reduce = { "rédui", "diminu" }, deal = { "inflige" } },
    esES = { shield = { "absorb" }, heal = { "cura", "sana" }, damage = { "daño" },
        reduce = { "reduc" }, deal = { "inflige", "causa" } },
    ptBR = { shield = { "absorv" }, heal = { "cura" }, damage = { "dano" },
        reduce = { "reduz", "reduç" }, deal = { "caus", "inflige" } },
    itIT = { shield = { "assorb" }, heal = { "cura", "guarisc" }, damage = { "danni", "danno" },
        reduce = { "riduc", "riduz" }, deal = { "infligg", "provoca", "causa" } },
    ruRU = { shield = { "поглощ" }, heal = { "исцел", "восстанавлива" }, damage = { "урон" },
        reduce = { "сниж", "уменьш" }, deal = { "наносит", "нанося" } },
    koKR = { shield = { "흡수" }, heal = { "치유", "회복" }, damage = { "피해" },
        reduce = { "감소" }, deal = { "입힙니다", "입히" } },
    zhCN = { shield = { "吸收" }, heal = { "治疗", "恢复" }, damage = { "伤害" },
        reduce = { "降低", "减少" }, deal = { "造成" } },
    zhTW = { shield = { "吸收" }, heal = { "治療", "恢復" }, damage = { "傷害" },
        reduce = { "降低", "減少" }, deal = { "造成" } },
}
KIND_WORDS.enGB, KIND_WORDS.esMX = KIND_WORDS.enUS, KIND_WORDS.esES
SR.KIND_WORDS = KIND_WORDS

local function Has(text, list)
    for _, w in ipairs(list) do
        if text:find(w, 1, true) then return true end
    end
    return false
end

-- Distance of the nearest word from list to the number [first, last] in the text (in bytes), else nil
local function Nearest(text, list, first, last)
    local best
    for _, w in ipairs(list) do
        local from = 1
        while true do
            local a, b = text:find(w, from, true)
            if not a then break end
            local d = (b < first) and (first - b) or (a > last and (a - last)) or 0
            if not best or d < best then best = d end
            from = b + 1
        end
    end
    return best
end

local function Kind(text, pos)
    local words = KIND_WORDS[(GetLocale and GetLocale()) or "enUS"] or KIND_WORDS.enUS
    -- Sentence around the number: up to the previous and next sentence end (". ", line break); "1.234" does not split
    local from, to = 1, #text
    for i = pos - 1, 1, -1 do
        local c, nextc = text:sub(i, i), text:sub(i + 1, i + 1)
        if c == "\n" or ((c == "." or c == "!" or c == "?") and (nextc == " " or nextc == "")) then from = i + 1; break end
    end
    local stop = text:find("[%.!?]%s", pos) or text:find("\n", pos, true)
    if stop then to = stop end
    local sentence = text:sub(from, to):lower()
    for _, w in ipairs(words.ignore or {}) do
        sentence = sentence:gsub(w, ("_"):rep(#w)) -- same length, so the position of the number stays correct
    end
    if Has(sentence, words.shield) then return "shield" end
    local first = pos - from + 1
    local last = first + #(text:match("^%d[%d%.,]*", pos) or "x") - 1
    local heal, damage = Nearest(sentence, words.heal, first, last), Nearest(sentence, words.damage, first, last)
    if damage and (not heal or damage <= heal) then
        if Has(sentence, words.reduce) and not Has(sentence, words.deal) then return "shield" end
        return "damage"
    end
    if heal then return "heal" end
end
SR.EffectKind = Kind

local descWait = {} -- [spellID] = true: description requested from the game
local function Description(spellID)
    local text = (C_Spell and Try(C_Spell.GetSpellDescription, spellID)) or Try(GetSpellDescription, spellID)
    if type(text) == "string" and text ~= "" then return text end
    if not descWait[spellID] and C_Spell and C_Spell.RequestLoadSpellData then
        descWait[spellID] = true
        Try(C_Spell.RequestLoadSpellData, spellID)
    end
end
SR.descWait = descWait

local function Cost(spellID)
    local costs = C_Spell and Try(C_Spell.GetSpellPowerCost, spellID)
    local first = type(costs) == "table" and costs[1]
    return type(first) == "table" and tonumber(first.cost) or nil
end

local function Percent(old, new)
    if not (old and new) or old <= 0 or old == new then return nil end
    local p = math.floor((new / old - 1) * 100 + 0.5)
    if p == 0 then return nil end
    return (p > 0 and "+" or "") .. p .. " %"
end

-- { effect = "+18 %", cost = "+12 %" } or nil (no learned rank before, description missing/does not match)
local gains = {}
function SR.RankGain(offer)
    local new = offer and offer.rank
    if not (new and offer.spell and offer.spell.ranks) then return nil end
    local old
    for _, r in ipairs(offer.spell.ranks) do
        if r.index < new.index and IsKnown(r.spellID) then old = r end
    end
    if not old then return nil end
    local key = old.spellID .. ">" .. new.spellID
    if gains[key] ~= nil then return gains[key] or nil end
    local a, b = Description(old.spellID), Description(new.spellID)
    if not (a and b) then return nil end -- arrives after SPELL_DATA_LOAD_RESULT
    local na, nb, at = Numbers(a), Numbers(b)
    local effect, kind
    if #na == #nb then
        for i = 1, #na do
            if na[i] ~= nb[i] then
                effect = Percent(na[i], nb[i])
                kind = effect and Kind(b, at[i])
                break
            end
        end
    end
    local result = { effect = effect, kind = kind, cost = Percent(Cost(old.spellID), Cost(new.spellID)), old = old }
    if not (result.effect or result.cost) then result = false end
    gains[key] = result
    return result or nil
end

-- Short text for the book page: icon + percent (arrow = effect, drop = cost), in the font of the rank row.
-- No colored text: light green/gray was barely readable on the parchment (report 2026-12-09).
local function Icon(file) return "|TInterface\\AddOns\\SpellRankUp\\Media\\" .. file .. ":16:16|t " end
local KIND_ICON = { damage = Icon("Damage"), heal = Icon("Heal"), shield = Icon("Shield") } -- otherwise the arrow
local GAIN_ICON, COST_ICON = Icon("Effect"), Icon("Cost")
SR.KIND_ICON = KIND_ICON
function SR.GainText(offer)
    local g = SR.RankGain(offer)
    if not g then return nil end
    local parts = {}
    if g.effect then parts[#parts + 1] = (KIND_ICON[g.kind or ""] or GAIN_ICON) .. g.effect end
    if g.cost then parts[#parts + 1] = COST_ICON .. g.cost end
    return table.concat(parts, "   ")
end

-- Sum of prices (bundled or seen at the trainer); "+?" appended if some are missing
function SR.Price(offers)
    local sum, known, missing = 0, false, false
    for _, offer in ipairs(offers) do
        if offer.cost then sum, known = sum + offer.cost, true else missing = true end
    end
    if not known then return "" end
    return SR.Coins(sum) .. (missing and " +?" or "")
end

---------------------------------------------------------------------------------------------------
-- Plan: what the trainer has for the char now and soon
---------------------------------------------------------------------------------------------------
-- Highest learned rank of a spell (0 = none). If the char knows a spell that replaces it in the
-- spellbook (Dire Bear Form for Bear Form), it counts as fully learned.
local function TopKnown(spell, known)
    for i = #spell.ranks, 1, -1 do
        if known(spell.ranks[i].spellID) then return i end
    end
    for _, id in ipairs(spell.replacedBy or {}) do
        if known(id) then return #spell.ranks end
    end
    return 0
end

-- Does the trainer provably not have this rank? Yes, if a remembered trainer list names a higher rank
-- of the same spell but not this one. (Trainers in starting zones do not list the higher ranks at
-- all and therefore say nothing.)
local function NotAtTrainer(spell, index, offers)
    if not offers or offers[spell.ranks[index].spellID] then return false end
    for i = index + 1, #spell.ranks do
        if offers[spell.ranks[i].spellID] then return true end
    end
    return false
end

-- The ranks of a spell the char can still learn at the trainer (ranks from talents, automatic on
-- level-up, from quests or books do not count, unless a trainer has offered them).
-- Result: list of { spell, rank, level }, rank ascending, and the highest learned rank.
local function OpenRanks(spell, char)
    if spell.talent == "only" then return {}, 0 end
    if spell.raceSet and not spell.raceSet[char.race] then return {}, 0 end
    local top = TopKnown(spell, char.known)
    if spell.talent == "firstRank" and top == 0 then return {}, 0 end
    local open = {}
    if spell.separate then
        for _, rank in ipairs(spell.ranks) do
            if not char.known(rank.spellID) then
                open[#open + 1] = { spell = spell, rank = rank, level = rank.level, new = top == 0 and #open == 0 }
            end
        end
        return open, top
    end
    for i = top + 1, #spell.ranks do
        local rank = spell.ranks[i]
        local offered = char.offers and char.offers[rank.spellID]
        local fromTrainer = offered or (rank.source == "trainer" and not NotAtTrainer(spell, i, char.offers))
        if fromTrainer then
            local level = (type(offered) == "number" and offered > 0) and offered or rank.level
            open[#open + 1] = { spell = spell, rank = rank, level = level, new = top == 0 and #open == 0 }
        end
    end
    return open, top
end

local function ByLevel(a, b)
    if a.level ~= b.level then return a.level < b.level end
    local na, nb = a.spell.name, b.spell.name
    if na ~= nb then return na < nb end
    return a.rank.index < b.rank.index
end

-- char: level, race, known(spellID), skip { [key] = true }, cost(spellID), offers { [spellID] = level }
-- Result:
--   ready     learnable now (without "nicht lernen"), by level and name
--   upcoming  later levels (without "nicht lernen")
--   learned   already learned ranks (without talent ranks and without "nicht lernen")
--   skipped   per spell on "nicht lernen" the first open rank
--   upgrades  [spellID of the highest learned rank] = next rank learnable now (for the glow)
-- An entry (offer): { spell, rank, level, cost, skipped, new = first rank of a new spell, learned }
function SR.MakePlan(list, char)
    local plan = { level = char.level, ready = {}, upcoming = {}, learned = {}, skipped = {}, upgrades = {} }
    for _, spell in ipairs(list or {}) do
        local open, top = OpenRanks(spell, char)
        local skipped = char.skip and char.skip[spell.id] or false
        for _, offer in ipairs(open) do
            -- the price a trainer has shown (with discount) takes precedence over the bundled one
            offer.cost = char.cost and char.cost(offer.rank.spellID) or offer.rank.cost
            offer.skipped = skipped
        end
        if skipped then
            if open[1] then plan.skipped[#plan.skipped + 1] = open[1] end
        else
            for _, offer in ipairs(open) do
                if offer.level <= char.level then
                    plan.ready[#plan.ready + 1] = offer
                else
                    plan.upcoming[#plan.upcoming + 1] = offer
                end
            end
            local first = open[1]
            if top > 0 and not spell.separate and first and first.level <= char.level then plan.upgrades[spell.ranks[top].spellID] = first end
            for i = 1, top do
                local rank = spell.ranks[i]
                if rank.source ~= "talent" and (not spell.separate or char.known(rank.spellID)) then
                    local offered = char.offers and char.offers[rank.spellID]
                    local level = (type(offered) == "number" and offered > 0) and offered or rank.level
                    plan.learned[#plan.learned + 1] = { spell = spell, rank = rank, level = level, learned = true }
                end
            end
        end
    end
    table.sort(plan.ready, ByLevel)
    table.sort(plan.upcoming, ByLevel)
    table.sort(plan.learned, ByLevel)
    table.sort(plan.skipped, function(a, b) return a.spell.name < b.spell.name end)
    return plan
end

local levelUpTo -- level from PLAYER_LEVEL_UP until UnitLevel catches up
local function CharLevel()
    local level = UnitLevel("player") or 1
    return (levelUpTo and levelUpTo > level) and levelUpTo or level
end

local function KnownCost(spellID)
    local c = SpellRankUpDB and SpellRankUpDB.trainerCosts and SpellRankUpDB.trainerCosts[spellID]
    return type(c) == "number" and c or nil
end

local function Offers()
    local all = SpellRankUpDB and SpellRankUpDB.trainerOffers
    local mine = type(all) == "table" and all[ClassFile()] or nil
    return type(mine) == "table" and mine or nil
end

local cached
function SR.TrainingPlan()
    if cached then return cached end
    local list = ClassSpells()
    if not list then return nil end
    local all = {}
    for _, spell in ipairs(list) do all[#all + 1] = spell end
    for _, spell in ipairs(PetSpells()) do all[#all + 1] = spell end
    local _, _, race = UnitRace("player")
    cached = SR.MakePlan(all, {
        level = CharLevel(), race = race, known = IsKnownOrPet, skip = SavedChar().skip, cost = KnownCost, offers = Offers(),
    })
    return cached
end

-- Discard the plan and refresh all displays
SR.trainingListeners = SR.trainingListeners or {}
function SR.TrainingChanged()
    cached = nil
    for _, fn in ipairs(SR.trainingListeners) do pcall(fn) end
end

---------------------------------------------------------------------------------------------------
-- Do not learn
---------------------------------------------------------------------------------------------------
function SR.IsSkipped(id) return SavedChar().skip[id] and true or false end

function SR.SetSkipped(id, on, label)
    SavedChar().skip[id] = on and true or nil
    if label then SR.Print((on and L["„%s“: nicht lernen."] or L["„%s“: wird wieder gelernt."]):format(label)) end
    SR.TrainingChanged()
end

function SR.ToggleSkip(spell)
    SR.SetSkipped(spell.id, not SR.IsSkipped(spell.id), SR.SpellLabel(spell))
end

-- Hint "Rechtsklick: …" in a button's tooltip; find(button) returns the key of its spell or nil. It comes via
-- Blizzard's tooltip API: when the game loads spell data later, it rebuilds the tooltip, and simply
-- appended lines would get lost.
local hints = setmetatable({}, { __mode = "k" })
function SR.AddSkipHint(button, find) hints[button] = find end
local gainHints = {} -- [own button] = function(button) -> offer whose before/after goes into the tooltip
function SR.AddGainHint(button, find) gainHints[button] = find end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall then
    TooltipDataProcessor.AddTooltipPostCall(TooltipDataProcessor.AllTypes, function(tooltip)
        if tooltip ~= GameTooltip then return end
        local owner = Try(tooltip.GetOwner, tooltip)
        -- before/after written out (the book page only shows icon + percent)
        local offer = owner and gainHints[owner] and gainHints[owner](owner)
        local g = offer and SR.RankGain(offer)
        if g then
            local label = SR.RankLabel(g.old)
            tooltip:AddLine(" ")
            local what = (g.kind == "damage" and L["Schaden gegenüber %s: %s"]) or (g.kind == "heal" and L["Heilung gegenüber %s: %s"])
                or (g.kind == "shield" and L["Schild gegenüber %s: %s"]) or L["Wirkung gegenüber %s: %s"]
            if g.effect then tooltip:AddLine(what:format(label, g.effect), 0.4, 1, 0.4) end
            if g.cost then tooltip:AddLine(L["Kosten gegenüber %s: %s"]:format(label, g.cost), 0.5, 0.75, 1) end
        end
        local find = owner and hints[owner]
        local key = find and find(owner)
        if not key then return end
        tooltip:AddLine(" ")
        tooltip:AddLine(SR.IsSkipped(key) and L["Rechtsklick: wieder lernen"] or L["Rechtsklick: nicht lernen"], 0.4, 1, 0.4)
    end)
end

-- Spell tooltips (spellbook, action bars): next rank with level and price, "Höchster Rang" or the
-- already learned higher rank; on action buttons also the mouse wheel hint. Not on our own
-- buttons (they already have their hint).
function SR.AddRankLines(tooltip, spellID, owner)
    local rank = type(spellID) == "number" and SR.RankByID(spellID)
    local plan = rank and SR.TrainingPlan()
    if not plan then return end
    -- an empty line before the first own line so it stands apart from the game text
    local first = true
    local function Add(text, r, g, b)
        if first then tooltip:AddLine(" "); first = false end
        tooltip:AddLine(text, r, g, b)
    end
    local spell, known = rank.spell, 0
    local top
    for _, r in ipairs(spell.ranks) do
        if IsKnown(r.spellID) then top, known = r, known + 1 end
    end
    if top and top.index > rank.index then
        Add(L["Du kennst schon %s"]:format(SR.RankLabel(top)), 0.6, 0.8, 1)
    else
        local nextOffer, ready
        for _, key in ipairs({ "ready", "upcoming", "skipped" }) do
            for _, offer in ipairs(plan[key]) do
                if offer.spell == spell and offer.rank.index > rank.index
                    and (not nextOffer or offer.rank.index < nextOffer.rank.index) then
                    nextOffer, ready = offer, key == "ready"
                end
            end
        end
        if nextOffer then
            local label = SR.RankLabel(nextOffer.rank)
            local text = ready and L["Nächster Rang: %s · jetzt lernbar"]:format(label)
                or L["Nächster Rang: %s · Stufe %d"]:format(label, nextOffer.level)
            local price = SR.Price({ nextOffer })
            if price ~= "" then text = text .. " · " .. price end
            if nextOffer.skipped then text = text .. " " .. L["(nicht lernen)"] end
            if ready then Add(text, 0.4, 1, 0.4) else Add(text, 1, 0.82, 0) end
        elseif rank.index == #spell.ranks then
            Add(L["Höchster Rang"], 0.6, 0.8, 1)
        end
    end
    if known > 1 and SR.db and SR.db.wheel and owner and SR.SlotOf and SR.SlotOf(owner) then
        Add(L["Umschalt + Mausrad: Rang wechseln"], 0.6, 0.6, 0.6)
    end
end

local SPELL_TIP = Enum and Enum.TooltipDataType and Enum.TooltipDataType.Spell
local MACRO_TIP = Enum and Enum.TooltipDataType and Enum.TooltipDataType.Macro
if SPELL_TIP and TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall then
    -- If a macro is on the button, the rank from the macro text counts (depending on the macro the game reports
    -- a spell or a macro tooltip there, without a reliable rank)
    local function Add(tooltip, data, kind)
        if tooltip ~= GameTooltip or type(data) ~= "table" or data.type ~= kind then return end
        local owner = Try(tooltip.GetOwner, tooltip)
        if owner and hints[owner] then return end
        local macroSpell = owner and SR.MacroSpellAt and SR.MacroSpellAt(owner)
        local id = macroSpell or (kind == SPELL_TIP and data.id)
        if id then pcall(SR.AddRankLines, tooltip, id, owner) end
    end
    TooltipDataProcessor.AddTooltipPostCall(SPELL_TIP, function(tooltip, data) Add(tooltip, data, SPELL_TIP) end)
    if MACRO_TIP then
        TooltipDataProcessor.AddTooltipPostCall(MACRO_TIP, function(tooltip, data) Add(tooltip, data, MACRO_TIP) end)
    end
end

---------------------------------------------------------------------------------------------------
-- Trainer
---------------------------------------------------------------------------------------------------
local OFFER_KINDS = { available = true, unavailable = true, used = true }

-- The game's trainer queries. SpellRankUp hides spells on "nicht lernen" in the trainer window
-- (see below): for that the game functions are replaced and count only the visible offers.
-- SpellRankUp itself always queries the original functions, with the real indices.
local original = {}
local function Game(name) return original[name] or _G[name] end

-- Spell ID of an offer (real index): via the tooltip data, otherwise via a hidden tooltip
local tip
local function OfferSpellID(index)
    local data = C_TooltipInfo and Try(original.TooltipInfo or C_TooltipInfo.GetTrainerService, index)
    if type(data) == "table" and type(data.id) == "number" then return data.id end
    tip = tip or CreateFrame("GameTooltip", "SpellRankUpScanTip", nil, "GameTooltipTemplate")
    tip:SetOwner(WorldFrame, "ANCHOR_NONE")
    Try(tip.SetTrainerService, tip, index)
    local values = { Try(tip.GetSpell, tip) }
    tip:Hide()
    for i = #values, 1, -1 do
        if type(values[i]) == "number" then return values[i] end
    end
end

-- Kind and level of an offer. GetTrainerServiceInfo returns, depending on the client, (name, kind, …, level)
-- or (name, rank, kind); the kind is the value that looks like a kind.
local function OfferInfo(index)
    local _, second, third, fourth = Try(Game("GetTrainerServiceInfo"), index)
    local kind = (OFFER_KINDS[second] and second) or (OFFER_KINDS[third] and third)
        or ((second == "header" or third == "header") and "header") or nil
    local level = Try(Game("GetTrainerServiceLevelReq"), index)
    if type(level) ~= "number" and OFFER_KINDS[second] and type(fourth) == "number" then level = fourth end
    return kind, type(level) == "number" and level or 0
end

-- Is the trainer window currently showing everything (available and unavailable)?
local function ShowsEverything()
    return (Try(GetTrainerServiceTypeFilter, "available") and Try(GetTrainerServiceTypeFilter, "unavailable")) and true or false
end

-- The "Wildtierausbildung" window (hunter: the pet's own training with training points)
local function IsPetTrainer()
    local pet = Enum and Enum.TrainerType and Enum.TrainerType.Pet
    return pet ~= nil and C_Trainer ~= nil and Try(C_Trainer.GetTrainerType) == pet
end

-- Remember prices; if a class trainer shows everything, also its offers (all trainers of a class together)
function SR.ReadTrainer()
    -- Wildtierausbildung: costs are training points
    if Try(IsTradeskillTrainer) or IsPetTrainer() then return end
    local count = Try(Game("GetNumTrainerServices")) or 0
    if count <= 0 then return end
    local db, changed = Saved(), false
    local seen, classOffer = {}, false
    for index = 1, count do
        local kind, level = OfferInfo(index)
        local id = kind and kind ~= "header" and OfferSpellID(index)
        local rank = id and SR.RankByID(id)
        if rank then
            local cost = Try(Game("GetTrainerServiceCost"), index)
            if type(cost) == "number" and db.trainerCosts[id] ~= cost then db.trainerCosts[id] = cost; changed = true end
            seen[id] = level
            if rank.spell.classTrainer then classOffer = true end
        end
    end
    if classOffer and ShowsEverything() then
        local classFile = ClassFile()
        local mine = db.trainerOffers[classFile] or {}
        db.trainerOffers[classFile] = mine
        for id, level in pairs(seen) do
            if mine[id] ~= level then mine[id] = level; changed = true end
        end
    end
    if changed then SR.TrainingChanged() end
end

---------------------------------------------------------------------------------------------------
-- Trainer window: hide spells on "nicht lernen"
---------------------------------------------------------------------------------------------------
-- The trainer window (and every addon for it) reads the offers via GetNumTrainerServices and the
-- indices 1…n. These functions are replaced: they count only the visible offers and map each
-- index to the real one. Headers without a visible offer below them are dropped too.
local BY_INDEX = {
    "GetTrainerServiceInfo", "GetTrainerServiceIcon", "GetTrainerServiceCost", "GetTrainerServiceLevelReq",
    "GetTrainerServiceDescription", "GetTrainerServiceSkillReq", "GetTrainerServiceNumAbilityReqs",
    "GetTrainerServiceAbilityReq", "GetTrainerServiceItemLink", "GetTrainerServiceSkillLine",
    "IsTrainerServiceLearnSpell", "SelectTrainerService", "ExpandTrainerSkillLine", "CollapseTrainerSkillLine",
}
-- Calls after which the trainer's list looks different
local CHANGES_LIST = { "SetTrainerServiceTypeFilter", "ExpandTrainerSkillLine", "CollapseTrainerSkillLine" }

local visible, spellIDs -- visible[visible index] = real index; spellIDs[real index] = spell ID or false
local visibleOf          -- real offer count the cached `visible` was built from
local hiddenCount = 0    -- offers on "nicht lernen" at the open trainer
local showHidden = false -- trainer tab "Ausgeblendet": show only the offers on "nicht lernen"

local function Forget(all)
    visible, visibleOf = nil, nil
    if all then spellIDs = nil end
end

-- Hunters: no trainer function is replaced. In the "Wildtierausbildung" window (Enum.TrainerType.Pet,
-- hunters only) BuyTrainerService is protected, and "Ausbilden" was blocked as soon as the window had
-- read anything through our replacements. Spells on "nicht lernen" are hidden in the display only there.
local function DisplayOnly() return not original.GetNumTrainerServices and ClassFile() == "HUNTER" end
-- The "Wildtierausbildung" window of a hunter: SpellRankUp leaves it entirely alone
local function LeaveAlone() return IsPetTrainer() and ClassFile() == "HUNTER" end

-- What an offer (real index) teaches: { key = key for "nicht lernen" and groups, label, index = which
-- rank number or nil }. Class spells and pet abilities come from the data. Everything else with a rank number and everything at the
-- pet trainer is recognized by name (key "name:Biss", i.e. per game language). Professions and the rest: nil.
local function Subject(real)
    if type(real) ~= "number" or real <= 0 then return nil end
    spellIDs = spellIDs or {}
    if spellIDs[real] == nil then spellIDs[real] = OfferSpellID(real) or false end
    local rank = spellIDs[real] and SR.RankByID(spellIDs[real])
    if rank then return { key = rank.spell.id, label = SR.SpellLabel(rank.spell), index = rank.index } end
    if Try(IsTradeskillTrainer) then return nil end
    local skill, petRank = PetSkill(spellIDs[real] or nil)
    if petRank then return { key = skill.id, label = SR.SpellLabel(skill), index = petRank.rank } end
    -- (name, kind, icon, level, rank text) or in older clients (name, rank text, kind)
    local name, second, _, _, fifth = Game("GetTrainerServiceInfo")(real)
    if type(name) ~= "string" or name == "" then return nil end
    local text = OFFER_KINDS[second] and fifth or second
    local index = type(text) == "string" and tonumber(text:match("%d+")) or nil
    if not index and not IsPetTrainer() then return nil end
    skill = PetSkill(nil, name)
    return { key = skill and skill.id or "name:" .. name, label = name, index = index }
end

local function Visible()
    -- Blizzard redraws on its own events (and right after buying), possibly before ours arrive: a
    -- list built from fewer offers would map indices into the void and the rows read "Unbekannt".
    -- So rebuild whenever the real count changed.
    local count = Try(Game("GetNumTrainerServices")) or 0
    if visible and visibleOf == count then return visible end
    hiddenCount = 0
    -- Profession trainers: nothing is ever hidden there, indices stay as they are
    if Try(IsTradeskillTrainer) then
        local list = {}
        for index = 1, count do list[index] = index end
        visible, visibleOf = list, count
        return list
    end
    -- A header goes into the list as soon as a shown offer is below it. Collapsed ones
    -- (nothing below) stay in the normal view; those with only hidden ones are dropped.
    local list, header, onlyOthers = {}, nil, false
    local function CloseHeader()
        if header and not onlyOthers and not showHidden then list[#list + 1] = header end
    end
    for index = 1, count do
        if OfferInfo(index) == "header" then
            CloseHeader()
            header, onlyOthers = index, false
        else
            local subject = Subject(index)
            local skipped = subject ~= nil and SR.IsSkipped(subject.key)
            if skipped then hiddenCount = hiddenCount + 1 end
            if skipped == showHidden then
                if header then list[#list + 1] = header; header = nil end
                list[#list + 1] = index
            elseif header then
                onlyOthers = true
            end
        end
    end
    CloseHeader()
    visible, visibleOf = list, count
    return list
end

-- Indices past the real list (the profession step "Alchimiegeselle" sits there) keep their distance to
-- the end of the list: real count + k <-> visible count + k.
local function ToReal(shown)
    if type(shown) ~= "number" or shown <= 0 or not original.GetNumTrainerServices then return shown end
    local list = Visible()
    if list[shown] then return list[shown] end
    if shown > #list then return (visibleOf or 0) + shown - #list end
    return shown + 100000 -- unknown index: into the void
end

local function ToShown(real)
    if type(real) ~= "number" or real <= 0 or not original.GetNumTrainerServices then return real end
    local list = Visible()
    if real > (visibleOf or 0) then return #list + real - (visibleOf or 0) end
    for shown, r in ipairs(list) do
        if r == real then return shown end
    end
    return 0
end
SR.TrainerVisible = Visible

-- Pet trainer (NPC, hunter only): remember abilities with level and price (account-wide) and what the char
-- learned there. Not in the "Wildtierausbildung" window (Enum.TrainerType.Pet): there the costs are
-- training points, the pet's level counts, and "learned" refers to the pet.
-- A rank is learned if the trainer shows it as such, if it is no longer offered after buying, or
-- if it is missing but a higher rank of the same ability is still offered. If it is missing otherwise, that
-- means nothing: not every trainer has to offer everything.
local bought = {} -- [spellID] = true: just bought, not yet confirmed

local function ReadPetTrainer()
    if ClassFile() ~= "HUNTER" or Try(IsTradeskillTrainer) or IsPetTrainer() then return end
    local count = Try(Game("GetNumTrainerServices")) or 0
    local found, highest, complete = {}, {}, true
    for index = 1, count do
        local kind, level = OfferInfo(index)
        if kind and kind ~= "header" then
            local subject = Subject(index)
            local id = spellIDs[index]
            if id and SR.RankByID(id) then return end -- class trainer
            if not id or Try(Game("GetTrainerServiceInfo"), index) == "" then complete = false end -- still loading
            if id and subject and subject.index then
                found[id] = { kind = kind, level = level, cost = Try(Game("GetTrainerServiceCost"), index), subject = subject }
                if kind ~= "used" then highest[subject.key] = math.max(highest[subject.key] or 0, subject.index) end
            end
        end
    end
    local db, known, changed = Saved(), SavedChar().petKnown, false
    local function SetKnown(id, value)
        if known[id] ~= value then known[id] = value; changed = true end
    end
    for id, f in pairs(found) do
        local old, s = db.petSkills[id], f.subject
        -- the game sometimes shows learned ones without a level: then the remembered one applies
        local level = f.level > 0 and f.level or old and old.level or 0
        if not old or old.name ~= s.label or old.rank ~= s.index or old.level ~= level then
            db.petSkills[id] = { name = s.label, rank = s.index, level = level }
            changed = true
        end
        if f.kind == "used" then
            SetKnown(id, true)
        else
            SetKnown(id, nil)
            if type(f.cost) == "number" and db.trainerCosts[id] ~= f.cost then db.trainerCosts[id] = f.cost; changed = true end
        end
    end
    if changed then petSpells = nil end
    if complete then
        local all = ShowsEverything()
        PetSpells()
        for id, rank in pairs(petRanks) do
            if not found[id] and (bought[id] or all and (highest[rank.spell.id] or 0) > (rank.rank or 0)) then SetKnown(id, true) end
        end
        wipe(bought)
    end
    if changed then SR.TrainingChanged() end
end

-- Pet trainer (NPC): remember a bought pet ability until the list confirms it (real index)
local function NoteBought(real)
    if IsPetTrainer() then return end
    Subject(real) -- fills spellIDs
    local id = spellIDs and spellIDs[real]
    local _, petRank = PetSkill(id or nil)
    if petRank then bought[id] = true end
end

-- Lock: does not learn a spell on "nicht lernen", even if it is bought directly (e.g. via macro)
local function Buy(shown, ...)
    local real = ToReal(shown)
    local subject = Subject(real)
    if subject and SR.IsSkipped(subject.key) then
        SR.Print(L["„%s“ steht auf „nicht lernen“ und wurde nicht gelernt."]:format(subject.label))
        return
    end
    NoteBought(real)
    local results = { original.BuyTrainerService(real, ...) }
    Forget(true) -- Blizzard redraws right after buying (profession dialog), before TRAINER_UPDATE
    return unpack(results)
end

local buyHooked = false
local function InstallTrainerFilter()
    if original.GetNumTrainerServices or type(GetNumTrainerServices) ~= "function" then return end
    -- class still unknown: try again at the next trainer
    local class = ClassFile()
    if not class then return end
    -- hunters: nothing is replaced (see DisplayOnly); only a secure post-hook notes pet trainer purchases
    if class == "HUNTER" then
        if not buyHooked and type(BuyTrainerService) == "function" then
            buyHooked = true
            hooksecurefunc("BuyTrainerService", function(real)
                Try(NoteBought, real)
                Forget(true)
            end)
            -- the list changes: forget the cached spell IDs (real indices)
            for _, name in ipairs(CHANGES_LIST) do
                if type(_G[name]) == "function" then hooksecurefunc(name, function() Forget(true) end) end
            end
        end
        return
    end
    original.GetNumTrainerServices = GetNumTrainerServices
    for _, name in ipairs(BY_INDEX) do
        local fn = _G[name]
        if type(fn) == "function" then
            original[name] = fn
            _G[name] = function(shown, ...) return fn(ToReal(shown), ...) end
        end
    end
    for _, name in ipairs(CHANGES_LIST) do
        local fn = _G[name]
        if type(fn) == "function" then
            _G[name] = function(...)
                local results = { fn(...) }
                Forget(true)
                return unpack(results)
            end
        end
    end
    GetNumTrainerServices = function() return #Visible() end
    if type(GetTrainerSelectionIndex) == "function" then
        original.GetTrainerSelectionIndex = GetTrainerSelectionIndex
        GetTrainerSelectionIndex = function() return ToShown(original.GetTrainerSelectionIndex()) end
    end
    -- The profession step ("Alchimiegeselle") above the list: Blizzard treats it as a list index
    if type(GetTrainerServiceStepIndex) == "function" then
        local step = GetTrainerServiceStepIndex
        original.GetTrainerServiceStepIndex = step
        GetTrainerServiceStepIndex = function(...)
            local real = step(...)
            if type(real) ~= "number" or real <= 0 then return real end
            local shown = ToShown(real)
            return shown > 0 and shown or nil
        end
    end
    if type(BuyTrainerService) == "function" then
        original.BuyTrainerService = BuyTrainerService
        BuyTrainerService = Buy
    end
    -- The tooltip data too: other addons read the spell ID from it and the price with the same index.
    -- Blizzard's tooltips use their own copy of C_TooltipInfo, so nothing is mapped twice there.
    if C_TooltipInfo and type(C_TooltipInfo.GetTrainerService) == "function" then
        local get = C_TooltipInfo.GetTrainerService
        original.TooltipInfo = get
        C_TooltipInfo.GetTrainerService = function(shown, ...) return get(ToReal(shown), ...) end
    end
    -- Tooltip in the trainer window: the index comes from the list
    if GameTooltip and type(GameTooltip.SetTrainerService) == "function" then
        local set = GameTooltip.SetTrainerService
        GameTooltip.SetTrainerService = function(self, shown, ...) return set(self, ToReal(shown), ...) end
    end
end

-- Redraw the trainer window when "nicht lernen" changes while it is open. Blizzard remembers the
-- selection as a display index (selectedService), and "Ausbilden" buys whatever is there. The indices shift
-- when hiding, so the selection is set again afterwards: to the same spell or, if it is gone,
-- to the one that moved into its place.
local function RedrawTrainer()
    local window = _G.ClassTrainerFrame
    if not (window and window:IsShown()) or LeaveAlone() then return end
    -- hunters: indices are real ones, GroupRanks hides and keeps the selection visible
    if DisplayOnly() then return Try(_G.ClassTrainerFrame_Update, true) end
    if not original.GetNumTrainerServices then return end
    local selected = Try(original.GetTrainerSelectionIndex)
    Try(_G.ClassTrainerFrame_Update, true)
    local toSkill, toDisplay = window.displayIndexToSkillIndex, window.skillIndexToDisplayIndex
    if type(toSkill) ~= "table" or type(toDisplay) ~= "table" then return end
    local shown = type(selected) == "number" and selected > 0 and ToShown(selected) or 0
    if shown > 0 and toDisplay[shown] then
        if toDisplay[shown] ~= window.selectedService then Try(_G.ClassTrainer_SetSelection, toDisplay[shown]) end
    else
        local target = math.min(window.selectedService or 1, #toSkill)
        Try(_G.ClassTrainer_SetSelection, target > 0 and target or nil)
    end
end

table.insert(SR.trainingListeners, function() Forget(false); RedrawTrainer() end)

-- Rows in the trainer window: right-click toggles "nicht lernen" (Blizzard only uses left-click there),
-- plus the hint in the tooltip. The offer's index is the button's ID; rows are reused.
local hookedRows, rowsHooked = {}, false
local function RowSubject(button)
    if LeaveAlone() then return nil end
    return Subject(ToReal(button:GetID()))
end

local function RowKey(button)
    local subject = RowSubject(button)
    return subject and subject.key
end

---------------------------------------------------------------------------------------------------
-- Trainer window: per spell only the lowest unlearned rank, the higher ones expandable below it
---------------------------------------------------------------------------------------------------
-- Only the display changes: Blizzard's list is a tree, and after every ClassTrainerFrame_Update it is
-- rebuilt so that the higher ranks hang below the lowest. Offer indices stay, so other
-- addons ("Alle lernen", prices) still see all ranks.
local expanded = {}              -- [key, see Subject] = true: expanded (until reload)
local groups, parentOf = {}, {}  -- groups[index of the lowest] = { key, node, count }; parentOf[higher] = lowest
local dropped = {}               -- [index] = true: left out of the list (hunters, see DisplayOnly)
local TOGGLE_ART = "Interface\\AddOns\\SpellRankUp\\Media\\Toggle"
local toggles = {}               -- [row] = expand/collapse button

-- What a shown, not yet learned offer with rank teaches; otherwise nil (do not group)
local function OpenRank(shown)
    local real = ToReal(shown)
    if OfferInfo(real) == "used" then return nil end
    local subject = Subject(real)
    return subject and subject.index and subject or nil
end

local function UpdateToggle(row)
    local group = groups[row:GetID()]
    local b = toggles[row]
    if not group then
        if b then b:Hide() end
        return
    end
    if not b then
        -- top left on the spell icon, the count next to it: the bottom right belongs to "Benötigt: …"
        local icon = rawget(row, "icon")
        b = CreateFrame("Button", nil, row)
        b:SetSize(18, 18)
        if icon then b:SetPoint("TOPLEFT", icon, "TOPLEFT", -4, 4) else b:SetPoint("TOPLEFT", 2, -2) end
        b:SetFrameLevel((row:GetFrameLevel() or 1) + 5)
        b.arrow = b:CreateTexture(nil, "ARTWORK")
        b.arrow:SetTexture(TOGGLE_ART)
        b.arrow:SetAllPoints()
        b.shine = b:CreateTexture(nil, "HIGHLIGHT")
        b.shine:SetTexture(TOGGLE_ART)
        b.shine:SetBlendMode("ADD")
        b.shine:SetAlpha(0.5)
        b.shine:SetAllPoints()
        b.text = b:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
        b.text:SetPoint("LEFT", b, "RIGHT", 1, 0)
        b:SetScript("OnClick", function() SR.ToggleTrainerRanks(row) end)
        b:SetScript("OnEnter", function(self)
            local g = groups[row:GetID()]
            if not g then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText((g.node:IsCollapsed() and L["Höhere Ränge anzeigen (%d)"] or L["Höhere Ränge ausblenden (%d)"]):format(g.count))
            GameTooltip:Show()
        end)
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
        toggles[row] = b
    end
    local closed = group.node:IsCollapsed()
    local left = closed and 0 or 0.5 -- left plus, right minus
    b.arrow:SetTexCoord(left, left + 0.5, 0, 1)
    b.shine:SetTexCoord(left, left + 0.5, 0, 1)
    b.text:SetText(group.count)
    b:Show()
end

-- A collapsed rank must never be selected, otherwise "Ausbilden" buys something invisible: then the
-- lowest rank of the same spell applies.
local function FixSelection()
    local window = _G.ClassTrainerFrame
    local toSkill, toDisplay = window and window.displayIndexToSkillIndex, window and window.skillIndexToDisplayIndex
    if type(toSkill) ~= "table" or type(toDisplay) ~= "table" or not window.selectedService or LeaveAlone() then return end
    local selected = window.selectedService
    local parent = parentOf[toSkill[selected]]
    if parent and groups[parent].node:IsCollapsed() and toDisplay[parent] then
        _G.ClassTrainer_SetSelection(toDisplay[parent])
    elseif dropped[toSkill[selected]] then
        -- hidden in the display only (hunters): the next shown offer, otherwise the one before, otherwise none
        local function Shown(display)
            local skill = toSkill[display]
            local p = skill and parentOf[skill]
            return skill ~= nil and not dropped[skill] and not (p and groups[p].node:IsCollapsed())
        end
        local target
        for display = selected + 1, #toSkill do
            if Shown(display) then target = display; break end
        end
        for display = selected - 1, 1, -1 do
            if target then break end
            if Shown(display) then target = display end
        end
        _G.ClassTrainer_SetSelection(target)
    end
end

function SR.ToggleTrainerRanks(row)
    local group = groups[row:GetID()]
    if not group then return end
    expanded[group.key] = not expanded[group.key] or nil
    GameTooltip:Hide()
    group.node:SetCollapsed(not expanded[group.key])
    UpdateToggle(row)
    FixSelection()
end

-- Wildtierausbildung (hunter): hide what the pet already knows and group the open ranks, only by
-- rebuilding the list (no selection, no redraw from our code). false = leave that window entirely alone.
local PET_WINDOW_GROUPING = true

-- What the pet already knows (real indices). Forever reports known ranks partly as "available" (with
-- training points); the pet's spellbook usually holds only the highest rank, so lower ones count too.
local function PetKnown()
    local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Pet
    local inBook, top = {}, {}
    local function Note(key, index)
        if key and index then top[key] = math.max(top[key] or 0, index) end
    end
    for slot = 1, (bank and C_SpellBook and Try(C_SpellBook.HasPetSpells)) or 0 do
        local info = Try(C_SpellBook.GetSpellBookItemInfo, slot, bank)
        local id = type(info) == "table" and info.spellID
        if id then
            inBook[id] = true
            local skill, petRank = PetSkill(id)
            if skill and petRank then
                Note(skill.id, petRank.rank)
            else
                local name = SR.SpellName(id)
                skill = name and PetSkill(nil, name)
                Note(name and (skill and skill.id or "name:" .. name), (SR.SpellRank(id)))
            end
        end
    end
    local count = Try(Game("GetNumTrainerServices")) or 0
    local kinds = {}
    for index = 1, count do
        kinds[index] = OfferInfo(index)
        if kinds[index] == "used" then
            local subject = Subject(index)
            if subject then Note(subject.key, subject.index) end
        end
    end
    local known = {}
    for index = 1, count do
        local kind = kinds[index]
        if kind == "used" then
            known[index] = true
        elseif kind and kind ~= "header" then
            local subject = Subject(index)
            local id = spellIDs and spellIDs[index]
            local rank = subject and subject.index
            local highest = rank and top[subject.key]
            if id and (inBook[id] or (bank and C_SpellBook and Try(C_SpellBook.IsSpellKnown, id, bank)))
                or highest and rank <= highest then
                known[index] = true
            end
        end
    end
    return known
end

-- Hunters (DisplayOnly): offers on "nicht lernen" are left out of the list (in the "Ausgeblendet" view
-- all others), and so are categories with nothing left below them. Wildtierausbildung: what the pet knows.
---@type false|string
local hiding = false -- false, "skip" or "pet"
local petKnown = {}  -- [real index] = true (hiding == "pet")
local function Dropped(data)
    if not hiding or not data.skillIndex then return false end
    if hiding == "pet" then return petKnown[data.skillIndex] == true end
    local subject = Subject(data.skillIndex)
    return (subject ~= nil and SR.IsSkipped(subject.key)) ~= showHidden
end

local function HasShown(node)
    for _, child in ipairs(node:GetNodes()) do
        if not Dropped(child:GetData()) then return true end
    end
    return false
end

-- Per parent node (list or category): which rank of a spell is the lowest
local function Lowest(nodes)
    local lowest, ranks, several = {}, {}, false
    for _, node in ipairs(nodes) do
        local shown = node:GetData().skillIndex
        local rank = shown and not Dropped(node:GetData()) and OpenRank(shown)
        if rank then
            ranks[node] = rank
            local best = lowest[rank.key]
            if best then several = true end
            if not best or rank.index < ranks[best].index then lowest[rank.key] = node end
        end
    end
    return lowest, ranks, several
end

local function Rebuild(from, to)
    local lowest, ranks = Lowest(from:GetNodes())
    local placed, higher = {}, {}
    for _, node in ipairs(from:GetNodes()) do
        local data, rank = node:GetData(), ranks[node]
        if Dropped(data) then
            dropped[data.skillIndex] = true
        elseif hiding and data.categoryInfo and not HasShown(node) then
            for _, child in ipairs(node:GetNodes()) do
                if child:GetData().skillIndex then dropped[child:GetData().skillIndex] = true end
            end
        elseif rank and lowest[rank.key] ~= node then
            higher[#higher + 1] = node
        else
            local copy = to:Insert(data)
            if data.categoryInfo then
                Rebuild(node, copy)
                copy:SetCollapsed(node:IsCollapsed(), false, true)
                for _, child in ipairs(copy:GetNodes()) do child:GetData().categoryNode = copy end
            elseif rank then
                placed[rank.key] = copy
            end
        end
    end
    table.sort(higher, function(a, b) return ranks[a].index < ranks[b].index end)
    for _, node in ipairs(higher) do
        local data, key = node:GetData(), ranks[node].key
        local parent = placed[key]
        local shown = parent:GetData().skillIndex
        parent:Insert(data)
        groups[shown] = groups[shown] or { key = key, node = parent, count = 0 }
        groups[shown].count = groups[shown].count + 1
        parentOf[data.skillIndex] = shown
    end
end

local function ResetGroups()
    groups, parentOf, dropped = {}, {}, {}
    -- rows are drawn before this runs: no button may stay from the previous list or trainer
    for row in pairs(toggles) do UpdateToggle(row) end
end

local function GroupRanks(retainScroll)
    ResetGroups()
    local petWindow = LeaveAlone()
    if petWindow and not PET_WINDOW_GROUPING then return end -- Blizzard's list stays untouched
    local box = _G.ClassTrainerFrame and _G.ClassTrainerFrame.ScrollBox
    local list = box and box:GetDataProvider()
    if not list or type(CreateTreeDataProvider) ~= "function" then return end
    -- hunters: real indices; the cache is dropped by buying, filters, collapsing and trainer events
    hiding = false
    if petWindow then
        Forget(false)
        petKnown = PetKnown()
        hiding = next(petKnown) and "pet" or false
    elseif DisplayOnly() and not Try(IsTradeskillTrainer) then
        Forget(false)
        Visible() -- counts the hidden ones
        hiding = (showHidden or hiddenCount > 0) and "skip" or false
    end
    local root = list:GetRootNode()
    local _, _, several = Lowest(root:GetNodes())
    for _, node in ipairs(root:GetNodes()) do
        if several then break end
        if node:GetData().categoryInfo then _, _, several = Lowest(node:GetNodes()) end
    end
    -- nothing to group or hide (e.g. profession trainer): Blizzard's list stays
    if not several and not hiding then return end
    local new = CreateTreeDataProvider()
    Rebuild(root, new:GetRootNode())
    for _, group in pairs(groups) do group.node:SetCollapsed(not expanded[group.key], false, true) end
    box:SetDataProvider(new, retainScroll)
    if not petWindow then FixSelection() end -- Wildtierausbildung: never touch the selection
end

local function HookRow(button)
    UpdateToggle(button)
    if hookedRows[button] then return end
    hookedRows[button] = true
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    SR.AddSkipHint(button, RowKey)
    button:HookScript("OnClick", function(self, mouseButton)
        local subject = mouseButton == "RightButton" and RowSubject(self)
        if not subject then return end
        GameTooltip:Hide()
        SR.SetSkipped(subject.key, not SR.IsSkipped(subject.key), subject.label)
    end)
end

local function HookRows()
    if rowsHooked or type(_G.ClassTrainerFrame_InitServiceButton) ~= "function" then return end
    rowsHooked = true
    hooksecurefunc("ClassTrainerFrame_InitServiceButton", HookRow)
    hooksecurefunc("ClassTrainerFrame_Update", function(retainScroll) Try(GroupRanks, retainScroll) end)
    hooksecurefunc("ClassTrainer_SetSelection", FixSelection)
end

-- Two tabs below the trainer window: "Angebot" (normal list) and "Ausgeblendet (N)" (only the spells on
-- "nicht lernen"; right-click there to learn one again). Without hidden spells the
-- second tab is off.
local viewTabs

local function NewTab(window, name)
    for _, template in ipairs({ "PanelTabButtonTemplate", "CharacterFrameTabButtonTemplate" }) do
        local ok, t = pcall(CreateFrame, "Button", name, window, template)
        if ok and t then return t, true end
    end
    local t = CreateFrame("Button", name, window, "UIPanelButtonTemplate")
    t:SetSize(110, 22)
    return t, false
end

local function UpdateViewTabs()
    if not viewTabs then return end
    local window = _G.ClassTrainerFrame
    if LeaveAlone() then
        viewTabs[1]:Hide()
        viewTabs[2]:Hide()
        return
    end
    if not (window and window:IsShown() and (original.GetNumTrainerServices or DisplayOnly())) then return end
    Visible() -- counts the hidden ones
    if showHidden and hiddenCount == 0 then
        -- nothing hidden anymore: back to the normal list
        showHidden = false
        Forget(false)
        RedrawTrainer()
    end
    local normal, hidden = viewTabs[1], viewTabs[2]
    hidden:SetText(L["Ausgeblendet (%d)"]:format(hiddenCount))
    for i, t in ipairs(viewTabs) do
        local selected = (i == 2) == showHidden
        if t.panelTab then
            Try(PanelTemplates_TabResize, t, 0)
            if selected then Try(PanelTemplates_SelectTab, t) else Try(PanelTemplates_DeselectTab, t) end
        else
            t:SetEnabled(not selected)
        end
    end
    if hiddenCount == 0 then
        if hidden.panelTab then Try(PanelTemplates_SetDisabledTabState, hidden) else hidden:SetEnabled(false) end
    elseif not showHidden then
        if hidden.panelTab then Try(PanelTemplates_DeselectTab, hidden) else hidden:SetEnabled(true) end
    end
    normal:Show()
    hidden:Show()
end
SR.UpdateTrainerTabs = UpdateViewTabs

local function SetView(hidden)
    if showHidden == hidden then return end
    showHidden = hidden
    Forget(false)
    RedrawTrainer()
    UpdateViewTabs()
end
SR.SetTrainerView = SetView

local function CreateViewTabs(window)
    if viewTabs then return end
    local normal, panelTab = NewTab(window, "SpellRankUpTrainerTab1")
    local hidden = NewTab(window, "SpellRankUpTrainerTab2")
    normal.panelTab, hidden.panelTab = panelTab, panelTab
    normal:SetText(L["Angebot"])
    hidden:SetText(L["Ausgeblendet (%d)"]:format(0))
    -- below the window: Blizzard's new window ends at the edge, the old one has a wide shadow at the bottom
    local modern = rawget(window, "NineSlice") ~= nil
    normal:SetPoint("TOPLEFT", window, "BOTTOMLEFT", modern and 12 or 15, modern and 2 or 78)
    hidden:SetPoint("LEFT", normal, "RIGHT", modern and 3 or -15, 0)
    normal:SetScript("OnClick", function() SetView(false) end)
    hidden:SetScript("OnClick", function() SetView(true) end)
    hidden:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L["Ausgeblendet (%d)"]:format(hiddenCount), 1, 1, 1)
        GameTooltip:AddLine(hiddenCount > 0
            and L["Zauber auf „nicht lernen“. Rechtsklick auf einen Zauber, um ihn wieder zu lernen."]
            or L["Noch nichts ausgeblendet. Rechtsklick auf einen Zauber im Angebot, um ihn nicht zu lernen."], 1, 1, 1, true)
        GameTooltip:Show()
    end)
    hidden:SetScript("OnLeave", function() GameTooltip:Hide() end)
    viewTabs = { normal, hidden }
end

table.insert(SR.trainingListeners, UpdateViewTabs)

---------------------------------------------------------------------------------------------------
-- Warlock demons
---------------------------------------------------------------------------------------------------
-- The demon trainer is a vendor: he sells grimoires, and a demon only learns the spell when the
-- grimoire is used. What a demon can do is only visible while it is summoned, and is therefore remembered
-- per char. Lower ranks then count as learned too.
local function MarkDemon(rank)
    local known = SavedChar().petKnown
    if known[rank.spellID] then return false end
    known[rank.spellID] = true
    return true
end

local function ReadDemon()
    if ClassFile() ~= "WARLOCK" then return end
    local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Pet
    if not (C_SpellBook and bank) then return end
    PetSpells()
    local inBook = {}
    for slot = 1, Try(C_SpellBook.HasPetSpells) or 0 do
        local info = Try(C_SpellBook.GetSpellBookItemInfo, slot, bank)
        if type(info) == "table" and info.spellID then inBook[info.spellID] = true end
    end
    local changed = false
    for _, rank in ipairs(demonRanks) do
        if inBook[rank.spellID] or Try(C_SpellBook.IsSpellKnown, rank.spellID, bank) then
            changed = MarkDemon(rank) or changed
        end
    end
    if changed then SR.TrainingChanged() end
end

local demonQueued
local function QueueDemon()
    if demonQueued or ClassFile() ~= "WARLOCK" then return end
    demonQueued = true
    C_Timer.After(0.5, function() demonQueued = nil; ReadDemon() end)
end

-- Vendor: remember grimoire prices; "Bereits bekannt" in the tooltip means the summoned demon knows it
local function ReadMerchant()
    if ClassFile() ~= "WARLOCK" then return end
    PetSpells()
    local db, changed = Saved(), false
    for slot = 1, Try(GetMerchantNumItems) or 0 do
        local rank = demonItems[Try(GetMerchantItemID, slot) or 0]
        if rank then
            local info = C_MerchantFrame and Try(C_MerchantFrame.GetItemInfo, slot)
            if type(info) == "table" and type(info.price) == "number" and info.price > 0 and not info.hasExtendedCost
                and db.trainerCosts[rank.spellID] ~= info.price then
                db.trainerCosts[rank.spellID] = info.price
                changed = true
            end
            local tipData = C_TooltipInfo and Try(C_TooltipInfo.GetMerchantItem, slot)
            for _, line in ipairs(type(tipData) == "table" and tipData.lines or {}) do
                if ITEM_SPELL_KNOWN and line.leftText == ITEM_SPELL_KNOWN then changed = MarkDemon(rank) or changed end
            end
        end
    end
    if changed then SR.TrainingChanged() end
end

---------------------------------------------------------------------------------------------------
-- /spellrankup train
---------------------------------------------------------------------------------------------------
local function Names(offers)
    local t = {}
    for _, offer in ipairs(offers) do t[#t + 1] = SR.OfferLabel(offer) end
    return table.concat(t, ", ")
end

function SR.PrintTraining()
    local plan = SR.TrainingPlan()
    if not plan then SR.Print(L["Für diese Klasse gibt es keine Rangdaten."]) return end
    if #plan.ready == 0 then
        SR.Print(L["Beim Lehrer gibt es gerade nichts Neues."])
    else
        local function Dash(price) return price ~= "" and (" – " .. price) or "" end
        SR.Print(L["Jetzt beim Lehrer lernbar (%d)%s:"]:format(#plan.ready, Dash(SR.Price(plan.ready))))
        for _, offer in ipairs(plan.ready) do
            SR.Print("  " .. SR.OfferLabel(offer) .. Dash(SR.Price({ offer })))
        end
    end
    local nextLevel = plan.upcoming[1] and plan.upcoming[1].level
    if nextLevel then
        local atNext = {}
        for _, offer in ipairs(plan.upcoming) do if offer.level == nextLevel then atNext[#atNext + 1] = offer end end
        SR.Print(L["Ab Stufe %d: %s"]:format(nextLevel, Names(atNext)))
    end
    if #plan.skipped > 0 then
        local t = {}
        for _, offer in ipairs(plan.skipped) do t[#t + 1] = SR.SpellLabel(offer.spell) end
        SR.Print(L["Nicht lernen: %s"]:format(table.concat(t, ", ")))
    end
end

---------------------------------------------------------------------------------------------------
-- Level-up: report in chat what is new at the trainer
---------------------------------------------------------------------------------------------------
local levelBefore -- level before the first not yet reported level-up

local function ReportLevelUp()
    local from = levelBefore
    levelBefore = nil
    if not from then return end -- already reported with an earlier level-up
    SR.TrainingChanged()
    local plan, new = SR.TrainingPlan(), {}
    for _, offer in ipairs(plan and plan.ready or {}) do
        if offer.level > from then new[#new + 1] = offer end
    end
    if #new == 0 then return end
    local price = SR.Price(new)
    SR.Print(L["Stufe %d: beim Lehrer neu (%d)%s: %s"]:format(plan.level, #new, price ~= "" and (" – " .. price) or "", Names(new)))
end

-- Wait a bit: automatically granted ranks only enter the spellbook shortly after leveling up.
local function QueueLevelUp(level)
    if not level then return end
    levelBefore = levelBefore or level - 1
    C_Timer.After(2, ReportLevelUp)
end

---------------------------------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------------------------------
local events = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "PLAYER_LEVEL_UP", "SPELLS_CHANGED",
    "ADDON_LOADED", "TRAINER_SHOW", "TRAINER_UPDATE", "TRAINER_CLOSED",
    "TRAINER_SERVICE_INFO_NAME_UPDATE", "UNIT_PET", "PET_BAR_UPDATE", "MERCHANT_SHOW", "MERCHANT_UPDATE" }) do
    pcall(events.RegisterEvent, events, e)
end
local pending
events:SetScript("OnEvent", function(_, event, arg1)
    if event == "PLAYER_LOGIN" then
        Saved(); SavedChar()
        InstallTrainerFilter()
        SR.TrainingChanged()
    elseif event == "PLAYER_ENTERING_WORLD" then
        levelUpTo = nil
        SR.TrainingChanged()
        QueueDemon()
    elseif event == "PLAYER_LEVEL_UP" then
        levelUpTo = tonumber(arg1)
        SR.TrainingChanged()
        QueueLevelUp(levelUpTo)
    elseif event == "UNIT_PET" or event == "PET_BAR_UPDATE" then
        QueueDemon()
    elseif event == "MERCHANT_SHOW" or event == "MERCHANT_UPDATE" then
        C_Timer.After(0, ReadMerchant)
    elseif event == "SPELLS_CHANGED" then
        QueueDemon()
        if pending then return end
        pending = true
        C_Timer.After(0.5, function() pending = nil; SR.TrainingChanged() end)
    elseif event == "ADDON_LOADED" then
        if arg1 == "Blizzard_TrainerUI" then HookRows() end -- loads only at the first trainer
    elseif event == "TRAINER_SERVICE_INFO_NAME_UPDATE" then
        Forget(true) -- names loaded; Blizzard redraws afterwards
        C_Timer.After(0, ReadPetTrainer)
    elseif event == "TRAINER_CLOSED" then
        -- forget right away: at the next trainer Blizzard may draw before our TRAINER_SHOW
        showHidden = false
        Forget(true)
        ResetGroups()
        wipe(bought)
    else -- Trainer
        HookRows()
        InstallTrainerFilter()
        if event == "TRAINER_SHOW" then showHidden = false end
        Forget(true)
        if _G.ClassTrainerFrame then CreateViewTabs(_G.ClassTrainerFrame) end
        if LeaveAlone() then UpdateViewTabs() end -- hide the tabs right away
        C_Timer.After(0, function() SR.ReadTrainer(); ReadPetTrainer(); UpdateViewTabs() end)
    end
end)
