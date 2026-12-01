-- SpellRankUp: Ränge beim Lehrer.
--   * Welche Ränge der Char jetzt beim Lehrer lernen kann und welche als Nächstes kommen (SR.TrainingPlan).
--   * „Nicht lernen“ je Zauber und Char, mit Sperre beim Lernen (BuyTrainerService), per Rechtsklick.
--   * Beim Lehrer: Preise und Angebot merken (accountweit), beim Tierausbilder auch unbekannte Fähigkeiten.
--   * Hexenmeister: Grimoires des Dämonenausbilders (Händler).
-- Daten: RankData.lua, PetData.lua.
local _, SR = ...
local L = SR.L

---------------------------------------------------------------------------------------------------
-- Hilfen
---------------------------------------------------------------------------------------------------
-- Ruft fn geschützt auf; nil bei Fehler oder fehlender Funktion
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
    SpellRankUpDB.trainerCosts = SpellRankUpDB.trainerCosts or {}   -- [spellID] = Kupfer
    SpellRankUpDB.trainerOffers = SpellRankUpDB.trainerOffers or {} -- [Klassenkürzel] = { [spellID] = Stufe }
    SpellRankUpDB.petSkills = SpellRankUpDB.petSkills or {}         -- [spellID] = { name, rank, level } (Tierausbilder)
    return SpellRankUpDB
end

local function SavedChar()
    SpellRankUpCharDB = SpellRankUpCharDB or {}
    SpellRankUpCharDB.skip = SpellRankUpCharDB.skip or {} -- [Schlüssel] = true
    SpellRankUpCharDB.petKnown = SpellRankUpCharDB.petKnown or {} -- [spellID] = true: beim Tierausbilder gelernt bzw. kann ein Dämon
    return SpellRankUpCharDB
end

local function ClassFile()
    local _, classFile = UnitClass("player")
    return classFile
end

---------------------------------------------------------------------------------------------------
-- Zauber der eigenen Klasse (aus RankData.lua)
---------------------------------------------------------------------------------------------------
-- spells: Liste der Zauber; jeder Rang kennt seinen Zauber (rank.spell) und seine Nummer (rank.index).
-- Gespeicherte Schlüssel tragen das Klassenkürzel: "warrior-rend".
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

-- Rang (aus den Daten) zu einer Zauber-ID, oder nil
function SR.RankByID(spellID)
    ClassSpells()
    return rankByID and rankByID[spellID]
end

---------------------------------------------------------------------------------------------------
-- Fähigkeiten der Begleiter: Tiere des Jägers, Dämonen des Hexenmeisters
---------------------------------------------------------------------------------------------------
-- Gleicher Aufbau wie die Zauber aus RankData.lua, dazu pet = true. Daten: PetData.lua.
--   Jäger: Tierfähigkeiten (Schlüssel "pet-growl"), separate = true: jeder Rang zählt einzeln als gelernt. Was der
--     Tierausbilder darüber hinaus zeigt (ReadPetTrainer), kommt dazu, unter demselben Namen zur selben
--     Fähigkeit, sonst mit dem Schlüssel "name:…" wie beim Ausblenden im Lehrerfenster (Subject).
--   Hexenmeister: Grimoires (Schlüssel "demon-firebolt"), gelernt siehe ReadDemon.
local petSpells
local petRanks, petByName = {}, {} -- Jäger: [spellID] = Rang, [Name im Spiel] = Fähigkeit
local demonRanks = {} -- alle Ränge der Dämonenzauber
local demonItems = {} -- [itemID des Grimoires] = Rang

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
            if s.level > 0 then rank.level = s.level end -- die Stufe des Ausbilders gilt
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

-- Fähigkeit eines Tieres zu einem Angebot (Zauber-ID oder Name), nur beim Jäger
local function PetSkill(id, name)
    if ClassFile() ~= "HUNTER" then return nil end
    PetSpells()
    local rank = id and petRanks[id]
    return rank and rank.spell or petByName[name or ""], rank
end

-- Tierfähigkeit gelernt? Beim Ausbilder gemerkt, oder der Jäger kennt sie bzw. den Zauber, den er dabei lernt
local function IsKnownOrPet(spellID)
    if SavedChar().petKnown[spellID] or IsKnown(spellID) then return true end
    local rank = petRanks[spellID]
    return rank ~= nil and rank.teachID ~= nil and IsKnown(rank.teachID)
end

---------------------------------------------------------------------------------------------------
-- Texte
---------------------------------------------------------------------------------------------------
-- Name in der Spielsprache, sonst der englische aus den Daten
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

-- „Name Rang 3“ (ohne Rang nur der Name)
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

-- Summe der Preise (mitgeliefert oder vom Lehrer gesehen); „+?“ dahinter, wenn welche fehlen
function SR.Price(offers)
    local sum, known, missing = 0, false, false
    for _, offer in ipairs(offers) do
        if offer.cost then sum, known = sum + offer.cost, true else missing = true end
    end
    if not known then return "" end
    return SR.Coins(sum) .. (missing and " +?" or "")
end

---------------------------------------------------------------------------------------------------
-- Plan: was der Lehrer jetzt und demnächst für den Char hat
---------------------------------------------------------------------------------------------------
-- Höchster gelernter Rang eines Zaubers (0 = keiner). Kennt der Char einen Zauber, der ihn im
-- Zauberbuch ersetzt (Terrorbärgestalt für Bärengestalt), gilt er als ganz gelernt.
local function TopKnown(spell, known)
    for i = #spell.ranks, 1, -1 do
        if known(spell.ranks[i].spellID) then return i end
    end
    for _, id in ipairs(spell.replacedBy or {}) do
        if known(id) then return #spell.ranks end
    end
    return 0
end

-- Hat der Lehrer diesen Rang nachweislich nicht? Ja, wenn eine gemerkte Lehrerliste einen höheren Rang
-- desselben Zaubers nennt, ihn selbst aber nicht. (Lehrer im Startgebiet nennen die höheren Ränge gar
-- nicht und sagen deshalb nichts.)
local function NotAtTrainer(spell, index, offers)
    if not offers or offers[spell.ranks[index].spellID] then return false end
    for i = index + 1, #spell.ranks do
        if offers[spell.ranks[i].spellID] then return true end
    end
    return false
end

-- Die Ränge eines Zaubers, die der Char noch beim Lehrer lernen kann (Ränge vom Talent, automatisch beim
-- Stufenaufstieg, aus Quests oder Büchern zählen nicht, außer ein Lehrer hat sie angeboten).
-- Ergebnis: Liste von { spell, rank, level }, Rang aufsteigend, und der höchste gelernte Rang.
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

-- char: level, race, known(spellID), skip { [Schlüssel] = true }, cost(spellID), offers { [spellID] = Stufe }
-- Ergebnis:
--   ready     jetzt lernbar (ohne „nicht lernen“), nach Stufe und Name
--   upcoming  spätere Stufen (ohne „nicht lernen“)
--   learned   schon gelernte Ränge (ohne Ränge vom Talent und ohne „nicht lernen“)
--   skipped   je Zauber auf „nicht lernen“ der erste offene Rang
--   upgrades  [spellID des höchsten gelernten Rangs] = nächster jetzt lernbarer Rang (für den Glow)
-- Ein Eintrag (offer): { spell, rank, level, cost, skipped, new = erster Rang eines neuen Zaubers, learned }
function SR.MakePlan(list, char)
    local plan = { level = char.level, ready = {}, upcoming = {}, learned = {}, skipped = {}, upgrades = {} }
    for _, spell in ipairs(list or {}) do
        local open, top = OpenRanks(spell, char)
        local skipped = char.skip and char.skip[spell.id] or false
        for _, offer in ipairs(open) do
            -- der Preis, den ein Lehrer genannt hat (mit Rabatt), geht dem mitgelieferten vor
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

local levelUpTo -- Stufe aus PLAYER_LEVEL_UP, bis UnitLevel nachzieht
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

-- Plan verwerfen und alle Anzeigen auffrischen
SR.trainingListeners = SR.trainingListeners or {}
function SR.TrainingChanged()
    cached = nil
    for _, fn in ipairs(SR.trainingListeners) do pcall(fn) end
end

---------------------------------------------------------------------------------------------------
-- Nicht lernen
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

-- Hinweis „Rechtsklick: …“ im Tooltip eines Knopfs; find(Knopf) liefert den Schlüssel seines Zaubers oder nil. Er kommt über
-- Blizzards Tooltip-Schnittstelle: lädt das Spiel Zauberdaten nach, baut es den Tooltip neu auf, und einfach
-- angehängte Zeilen gingen dabei verloren.
local hints = setmetatable({}, { __mode = "k" })
function SR.AddSkipHint(button, find) hints[button] = find end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall then
    TooltipDataProcessor.AddTooltipPostCall(TooltipDataProcessor.AllTypes, function(tooltip)
        if tooltip ~= GameTooltip then return end
        local owner = Try(tooltip.GetOwner, tooltip)
        local find = owner and hints[owner]
        local key = find and find(owner)
        if not key then return end
        tooltip:AddLine(" ")
        tooltip:AddLine(SR.IsSkipped(key) and L["Rechtsklick: wieder lernen"] or L["Rechtsklick: nicht lernen"], 0.4, 1, 0.4)
    end)
end

---------------------------------------------------------------------------------------------------
-- Lehrer
---------------------------------------------------------------------------------------------------
local OFFER_KINDS = { available = true, unavailable = true, used = true }

-- Die Lehrer-Abfragen des Spiels. Zauber auf „nicht lernen“ blendet SpellRankUp im Lehrerfenster aus
-- (siehe unten): dafür werden die Spiel-Funktionen ersetzt und zählen nur noch die sichtbaren Angebote.
-- SpellRankUp selbst fragt immer die ursprünglichen Funktionen, mit den echten Nummern.
local original = {}
local function Game(name) return original[name] or _G[name] end

-- Zauber-ID eines Angebots (echte Nummer): über die Tooltip-Daten, sonst über einen versteckten Tooltip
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

-- Art und Stufe eines Angebots. GetTrainerServiceInfo liefert je nach Client (Name, Art, …, Stufe)
-- oder (Name, Rang, Art); die Art ist der Wert, der wie eine Art aussieht.
local function OfferInfo(index)
    local _, second, third, fourth = Try(Game("GetTrainerServiceInfo"), index)
    local kind = (OFFER_KINDS[second] and second) or (OFFER_KINDS[third] and third)
        or ((second == "header" or third == "header") and "header") or nil
    local level = Try(Game("GetTrainerServiceLevelReq"), index)
    if type(level) ~= "number" and OFFER_KINDS[second] and type(fourth) == "number" then level = fourth end
    return kind, type(level) == "number" and level or 0
end

-- Zeigt das Lehrerfenster gerade alles (verfügbar und nicht verfügbar)?
local function ShowsEverything()
    return (Try(GetTrainerServiceTypeFilter, "available") and Try(GetTrainerServiceTypeFilter, "unavailable")) and true or false
end

-- Preise merken; zeigt ein Klassenlehrer alles, auch sein Angebot (alle Lehrer einer Klasse zusammen)
function SR.ReadTrainer()
    if Try(IsTradeskillTrainer) then return end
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
-- Lehrerfenster: Zauber auf „nicht lernen“ ausblenden
---------------------------------------------------------------------------------------------------
-- Das Lehrerfenster (und jedes Addon dafür) liest die Angebote über GetNumTrainerServices und die
-- Nummern 1…n. Diese Funktionen werden ersetzt: sie zählen nur die sichtbaren Angebote und rechnen jede
-- Nummer in die echte um. Überschriften ohne sichtbares Angebot darunter fallen mit weg.
local BY_INDEX = {
    "GetTrainerServiceInfo", "GetTrainerServiceIcon", "GetTrainerServiceCost", "GetTrainerServiceLevelReq",
    "GetTrainerServiceDescription", "GetTrainerServiceSkillReq", "GetTrainerServiceNumAbilityReqs",
    "GetTrainerServiceAbilityReq", "GetTrainerServiceItemLink", "GetTrainerServiceSkillLine",
    "IsTrainerServiceLearnSpell", "SelectTrainerService", "ExpandTrainerSkillLine", "CollapseTrainerSkillLine",
}
-- Aufrufe, nach denen die Liste des Lehrers anders aussieht
local CHANGES_LIST = { "SetTrainerServiceTypeFilter", "ExpandTrainerSkillLine", "CollapseTrainerSkillLine" }

local visible, spellIDs -- visible[sichtbare Nummer] = echte Nummer; spellIDs[echte Nummer] = Zauber-ID oder false
local hiddenCount = 0    -- Angebote auf „nicht lernen“ beim offenen Lehrer
local showHidden = false -- Lehrer-Tab „Ausgeblendet“: nur die Angebote auf „nicht lernen“ zeigen

local function Forget(all)
    visible = nil
    if all then spellIDs = nil end
end

local function IsPetTrainer()
    local pet = Enum and Enum.TrainerType and Enum.TrainerType.Pet
    return pet ~= nil and C_Trainer ~= nil and Try(C_Trainer.GetTrainerType) == pet
end

-- Was ein Angebot (echte Nummer) lehrt: { key = Schlüssel für „nicht lernen“ und Gruppen, label, index = der
-- wievielte Rang oder nil }. Klassenzauber und Tierfähigkeiten kommen aus den Daten. Alles andere mit Rang-Zahl und alles beim
-- Tierausbilder wird am Namen erkannt (Schlüssel "name:Biss", also je Spielsprache). Berufe und der Rest: nil.
local function Subject(real)
    if type(real) ~= "number" or real <= 0 then return nil end
    spellIDs = spellIDs or {}
    if spellIDs[real] == nil then spellIDs[real] = OfferSpellID(real) or false end
    local rank = spellIDs[real] and SR.RankByID(spellIDs[real])
    if rank then return { key = rank.spell.id, label = SR.SpellLabel(rank.spell), index = rank.index } end
    if Try(IsTradeskillTrainer) then return nil end
    local skill, petRank = PetSkill(spellIDs[real] or nil)
    if petRank then return { key = skill.id, label = SR.SpellLabel(skill), index = petRank.rank } end
    -- (Name, Art, Symbol, Stufe, Rang-Text) oder in älteren Clients (Name, Rang-Text, Art)
    local name, second, _, _, fifth = Game("GetTrainerServiceInfo")(real)
    if type(name) ~= "string" or name == "" then return nil end
    local text = OFFER_KINDS[second] and fifth or second
    local index = type(text) == "string" and tonumber(text:match("%d+")) or nil
    if not index and not IsPetTrainer() then return nil end
    skill = PetSkill(nil, name)
    return { key = skill and skill.id or "name:" .. name, label = name, index = index }
end

local function Visible()
    if visible then return visible end
    -- Eine Überschrift kommt in die Liste, sobald ein gezeigtes Angebot unter ihr steht. Zugeklappte
    -- (nichts darunter) bleiben in der normalen Ansicht stehen; solche mit nur nicht gezeigten fallen weg.
    local list, header, onlyOthers = {}, nil, false
    local function CloseHeader()
        if header and not onlyOthers and not showHidden then list[#list + 1] = header end
    end
    hiddenCount = 0
    local count = Try(Game("GetNumTrainerServices")) or 0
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
    visible = list
    return list
end

local function ToReal(shown)
    if type(shown) ~= "number" or shown <= 0 or not original.GetNumTrainerServices then return shown end
    return Visible()[shown] or (shown + 100000) -- unbekannte Nummer: ins Leere
end

local function ToShown(real)
    if type(real) ~= "number" or real <= 0 then return real end
    for shown, r in ipairs(Visible()) do
        if r == real then return shown end
    end
    return 0
end
SR.TrainerVisible = Visible

-- Tierausbilder (NPC, nur Jäger): Fähigkeiten mit Stufe und Preis merken (accountweit) und was der Char dort
-- gelernt hat. Nicht im Fenster „Wildtierausbildung“ (Enum.TrainerType.Pet): dort sind die Kosten
-- Trainingspunkte, es zählt die Stufe des Tiers, und „gelernt“ meint das Tier.
-- Gelernt ist ein Rang, wenn der Ausbilder ihn so zeigt, wenn er nach dem Kauf nicht mehr angeboten wird oder
-- wenn er fehlt, aber ein höherer Rang derselben Fähigkeit noch angeboten wird. Fehlt er ohne das, sagt es
-- nichts: nicht jeder Ausbilder muss alles anbieten.
local bought = {} -- [spellID] = true: gerade gekauft, noch nicht bestätigt

local function ReadPetTrainer()
    if ClassFile() ~= "HUNTER" or Try(IsTradeskillTrainer) or IsPetTrainer() then return end
    local count = Try(Game("GetNumTrainerServices")) or 0
    local found, highest, complete = {}, {}, true
    for index = 1, count do
        local kind, level = OfferInfo(index)
        if kind and kind ~= "header" then
            local subject = Subject(index)
            local id = spellIDs[index]
            if id and SR.RankByID(id) then return end -- Klassenlehrer
            if not id or Try(Game("GetTrainerServiceInfo"), index) == "" then complete = false end -- lädt noch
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
        -- gelernte zeigt das Spiel teils ohne Stufe: dann gilt die schon gemerkte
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

-- Sperre: lernt keinen Zauber auf „nicht lernen“, auch wenn er (z. B. per Makro) direkt gekauft wird
local function Buy(shown, ...)
    local real = ToReal(shown)
    local subject = Subject(real)
    if subject and SR.IsSkipped(subject.key) then
        SR.Print(L["„%s“ steht auf „nicht lernen“ und wurde nicht gelernt."]:format(subject.label))
        return
    end
    local id = spellIDs and spellIDs[real]
    local _, petRank = PetSkill(id or nil)
    if petRank and not IsPetTrainer() then bought[id] = true end
    return original.BuyTrainerService(real, ...)
end

local function InstallTrainerFilter()
    if original.GetNumTrainerServices or type(GetNumTrainerServices) ~= "function" then return end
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
    if type(BuyTrainerService) == "function" then
        original.BuyTrainerService = BuyTrainerService
        BuyTrainerService = Buy
    end
    -- Auch die Tooltip-Daten: andere Addons lesen darüber die Zauber-ID und dazu mit derselben Nummer den Preis.
    -- Blizzards Tooltips nutzen eine eigene Kopie von C_TooltipInfo, dort wird also nichts doppelt umgerechnet.
    if C_TooltipInfo and type(C_TooltipInfo.GetTrainerService) == "function" then
        local get = C_TooltipInfo.GetTrainerService
        original.TooltipInfo = get
        C_TooltipInfo.GetTrainerService = function(shown, ...) return get(ToReal(shown), ...) end
    end
    -- Tooltip im Lehrerfenster: die Nummer kommt aus der Liste
    if GameTooltip and type(GameTooltip.SetTrainerService) == "function" then
        local set = GameTooltip.SetTrainerService
        GameTooltip.SetTrainerService = function(self, shown, ...) return set(self, ToReal(shown), ...) end
    end
end

-- Lehrerfenster neu zeichnen, wenn sich „nicht lernen“ ändert, solange es offen ist. Blizzard merkt sich die
-- Auswahl als Anzeigenummer (selectedService), und „Ausbilden“ kauft, was dort steht. Die Nummern verschieben
-- sich beim Ausblenden, deshalb wird die Auswahl danach neu gesetzt: auf denselben Zauber oder, wenn er weg
-- ist, auf den, der an seine Stelle gerückt ist.
local function RedrawTrainer()
    local window = _G.ClassTrainerFrame
    if not (window and window:IsShown() and original.GetNumTrainerServices) then return end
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

-- Zeilen im Lehrerfenster: Rechtsklick schaltet „nicht lernen“ um (Blizzard nutzt dort nur den Linksklick),
-- dazu der Hinweis im Tooltip. Die Nummer des Angebots steht als ID am Knopf; Zeilen werden wiederverwendet.
local hookedRows, rowsHooked = {}, false
local function RowSubject(button) return Subject(ToReal(button:GetID())) end

local function RowKey(button)
    local subject = RowSubject(button)
    return subject and subject.key
end

---------------------------------------------------------------------------------------------------
-- Lehrerfenster: je Zauber nur der niedrigste nicht gelernte Rang, die höheren darunter aufklappbar
---------------------------------------------------------------------------------------------------
-- Nur die Anzeige ändert sich: Blizzards Liste ist ein Baum, und nach jedem ClassTrainerFrame_Update wird er so
-- nachgebaut, dass die höheren Ränge unter dem niedrigsten hängen. Die Nummern der Angebote bleiben, andere
-- Addons („Alle lernen“, Preise) sehen also weiter alle Ränge.
local expanded = {}              -- [Schlüssel, siehe Subject] = true: aufgeklappt (bis zum Neuladen)
local groups, parentOf = {}, {}  -- groups[Nummer des niedrigsten] = { key, node, count }; parentOf[höherer] = niedrigster
local TOGGLE_ART = "Interface\\AddOns\\SpellRankUp\\Media\\Toggle"
local toggles = {}               -- [Zeile] = Knopf zum Auf- und Zuklappen

-- Was ein gezeigtes, noch nicht gelerntes Angebot mit Rang lehrt; sonst nil (nicht gruppieren)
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
        -- oben links auf dem Zaubersymbol, die Anzahl daneben: der Platz rechts unten gehört „Benötigt: …“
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
    local left = closed and 0 or 0.5 -- links Plus, rechts Minus
    b.arrow:SetTexCoord(left, left + 0.5, 0, 1)
    b.shine:SetTexCoord(left, left + 0.5, 0, 1)
    b.text:SetText(group.count)
    b:Show()
end

-- Ein zugeklappter Rang darf nie ausgewählt sein, sonst kauft „Ausbilden“ etwas Unsichtbares: dann gilt der
-- niedrigste Rang desselben Zaubers.
local function FixSelection()
    local window = _G.ClassTrainerFrame
    local toSkill, toDisplay = window and window.displayIndexToSkillIndex, window and window.skillIndexToDisplayIndex
    if type(toSkill) ~= "table" or type(toDisplay) ~= "table" or not window.selectedService then return end
    local parent = parentOf[toSkill[window.selectedService]]
    if parent and groups[parent].node:IsCollapsed() and toDisplay[parent] then
        _G.ClassTrainer_SetSelection(toDisplay[parent])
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

-- Je Elternknoten (Liste oder Kategorie): welcher Rang eines Zaubers der niedrigste ist
local function Lowest(nodes)
    local lowest, ranks, several = {}, {}, false
    for _, node in ipairs(nodes) do
        local shown = node:GetData().skillIndex
        local rank = shown and OpenRank(shown)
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
        if rank and lowest[rank.key] ~= node then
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

local function GroupRanks(retainScroll)
    groups, parentOf = {}, {}
    local box = _G.ClassTrainerFrame and _G.ClassTrainerFrame.ScrollBox
    local list = box and box:GetDataProvider()
    if not list or type(CreateTreeDataProvider) ~= "function" then return end
    local root = list:GetRootNode()
    local _, _, several = Lowest(root:GetNodes())
    for _, node in ipairs(root:GetNodes()) do
        if several then break end
        if node:GetData().categoryInfo then _, _, several = Lowest(node:GetNodes()) end
    end
    if not several then return end -- nichts zu gruppieren (z. B. Berufslehrer): Blizzards Liste bleibt
    local new = CreateTreeDataProvider()
    Rebuild(root, new:GetRootNode())
    for _, group in pairs(groups) do group.node:SetCollapsed(not expanded[group.key], false, true) end
    box:SetDataProvider(new, retainScroll)
    FixSelection()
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

-- Zwei Tabs unter dem Lehrerfenster: „Angebot“ (normale Liste) und „Ausgeblendet (N)“ (nur die Zauber auf
-- „nicht lernen“; dort Rechtsklick, um einen wieder zu lernen). Ohne ausgeblendete Zauber ist der
-- zweite Tab aus.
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
    if not (window and window:IsShown() and original.GetNumTrainerServices) then return end
    Visible() -- zählt die ausgeblendeten
    if showHidden and hiddenCount == 0 then
        -- nichts mehr ausgeblendet: zurück zur normalen Liste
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
    -- unter dem Fenster: Blizzards neues Fenster endet am Rand, das alte hat unten einen breiten Schatten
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
-- Dämonen des Hexenmeisters
---------------------------------------------------------------------------------------------------
-- Der Dämonenausbilder ist ein Händler: er verkauft Grimoires, und ein Dämon lernt den Zauber erst, wenn das
-- Grimoire benutzt wird. Was ein Dämon kann, ist nur zu sehen, solange er beschworen ist, und wird deshalb je
-- Char gemerkt. Niedrigere Ränge gelten dann auch als gelernt.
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

-- Händler: Preise der Grimoires merken; „Bereits bekannt“ im Tooltip heißt, der beschworene Dämon kann es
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
-- Stufenaufstieg: im Chat melden, was es beim Lehrer neu gibt
---------------------------------------------------------------------------------------------------
local levelBefore -- Stufe vor dem ersten noch nicht gemeldeten Aufstieg

local function ReportLevelUp()
    local from = levelBefore
    levelBefore = nil
    if not from then return end -- mit einem früheren Aufstieg schon gemeldet
    SR.TrainingChanged()
    local plan, new = SR.TrainingPlan(), {}
    for _, offer in ipairs(plan and plan.ready or {}) do
        if offer.level > from then new[#new + 1] = offer end
    end
    if #new == 0 then return end
    local price = SR.Price(new)
    SR.Print(L["Stufe %d: beim Lehrer neu (%d)%s: %s"]:format(plan.level, #new, price ~= "" and (" – " .. price) or "", Names(new)))
end

-- Etwas warten: automatisch vergebene Ränge kommen erst kurz nach dem Aufstieg ins Zauberbuch.
local function QueueLevelUp(level)
    if not level then return end
    levelBefore = levelBefore or level - 1
    C_Timer.After(2, ReportLevelUp)
end

---------------------------------------------------------------------------------------------------
-- Ereignisse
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
        if arg1 == "Blizzard_TrainerUI" then HookRows() end -- lädt erst beim ersten Lehrer
    elseif event == "TRAINER_SERVICE_INFO_NAME_UPDATE" then
        Forget(true) -- Namen nachgeladen; Blizzard zeichnet danach neu
        C_Timer.After(0, ReadPetTrainer)
    elseif event == "TRAINER_CLOSED" then
        -- schon jetzt vergessen: beim nächsten Lehrer zeichnet Blizzard womöglich vor unserem TRAINER_SHOW
        showHidden = false
        Forget(true)
        wipe(bought)
    else -- Lehrer
        HookRows()
        InstallTrainerFilter()
        if event == "TRAINER_SHOW" then showHidden = false end
        Forget(true)
        if _G.ClassTrainerFrame then CreateViewTabs(_G.ClassTrainerFrame) end
        C_Timer.After(0, function() SR.ReadTrainer(); ReadPetTrainer(); UpdateViewTabs() end)
    end
end)
