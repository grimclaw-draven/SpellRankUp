-- SpellRankUp: Rangdaten aller Klassen für WoW Forever (welcher Rang ab welcher Stufe, und woher).
-- Nicht von Hand ändern: neu bauen mit dev/scripts/make_rank_data.py.
--
-- SR.RANK_DATA[Klassenkürzel aus UnitClass]() -> Zauber der Klasse, alphabetisch nach Name:
--   key           Schlüssel, eindeutig in der Klasse ("rend"; gespeichert als "warrior-rend")
--   name, icon    englischer Name und Symbol (im Spiel gelten Name und Symbol des Spiels)
--   classTrainer  true = steht in einem Talentbaum, der Klassenlehrer bringt ihn bei
--   talent        "firstRank" = Rang 1 vom Talent, weitere beim Lehrer; "only" = nur vom Talent
--   races         nur diese Völker (ChrRaces-IDs)
--   variant       Name der Variante ("Turtle")
--   replacedBy    Zauber, die im Zauberbuch an seine Stelle treten (Terrorbärgestalt für Bärengestalt)
--   ranks         je Rang: rank (fehlt bei Zaubern ohne Rang-Text), level, spellID,
--                 source ("trainer", "talent", "levelUp" = automatisch beim Stufenaufstieg, "quest", "book",
--                 "other" = nicht beim Klassenlehrer),
--                 cost (Lehrerpreis in Kupfer ohne Ruf-Rabatt, wo bekannt; gilt, bis ein Lehrer den echten nennt),
--                 name (nur wenn der Rang einen eigenen Namen hat)
local _, SR = ...

SR.RANK_DATA = {}
local R = SR.RANK_DATA

R.DRUID = function()
    return {
        {
            key = "abolish-poison", name = "Abolish Poison", icon = "spell_nature_nullifypoison_02", classTrainer = true,
            ranks = {
                { level = 26, spellID = 2893, source = "trainer", cost = 4400 },
            },
        },
        {
            key = "aquatic-form", name = "Aquatic Form", icon = "ability_druid_aquaticform", classTrainer = true,
            ranks = {
                { level = 16, spellID = 1066, source = "quest" },
            },
        },
        {
            key = "barkskin", name = "Barkskin", icon = "spell_nature_stoneclawtotem", classTrainer = true,
            ranks = {
                { level = 44, spellID = 22812, source = "trainer", cost = 14000 },
            },
        },
        {
            key = "bash", name = "Bash", icon = "ability_druid_bash", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 5211, source = "trainer", cost = 900 },
                { rank = 2, level = 30, spellID = 6798, source = "trainer", cost = 4600 },
                { rank = 3, level = 46, spellID = 8983, source = "trainer", cost = 16000 },
            },
        },
        {
            key = "bear-form", name = "Bear Form", icon = "ability_racial_bearform", classTrainer = true, replacedBy = { 9634 },
            ranks = {
                { level = 10, spellID = 5487, source = "quest" },
            },
        },
        {
            key = "cat-form", name = "Cat Form", icon = "ability_druid_catform", classTrainer = true,
            ranks = {
                { level = 20, spellID = 768, source = "other" },
            },
        },
        {
            key = "challenging-roar", name = "Challenging Roar", icon = "ability_druid_challangingroar", classTrainer = true,
            ranks = {
                { level = 28, spellID = 5209, source = "trainer", cost = 4500 },
            },
        },
        {
            key = "claw", name = "Claw", icon = "ability_druid_rake", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 1082, source = "other" },
                { rank = 2, level = 28, spellID = 3029, source = "trainer", cost = 4500 },
                { rank = 3, level = 38, spellID = 5201, source = "trainer", cost = 9000 },
                { rank = 4, level = 48, spellID = 9849, source = "trainer", cost = 17000 },
                { rank = 5, level = 58, spellID = 9850, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "cower", name = "Cower", icon = "ability_druid_cower", classTrainer = true,
            ranks = {
                { rank = 1, level = 28, spellID = 8998, source = "trainer", cost = 4500 },
                { rank = 2, level = 40, spellID = 9000, source = "trainer", cost = 10000 },
                { rank = 3, level = 52, spellID = 9892, source = "trainer", cost = 23000 },
            },
        },
        {
            key = "cure-poison", name = "Cure Poison", icon = "spell_nature_nullifypoison", classTrainer = true,
            ranks = {
                { level = 14, spellID = 8946, source = "quest" },
            },
        },
        {
            key = "dash", name = "Dash", icon = "ability_druid_dash", classTrainer = true,
            ranks = {
                { rank = 1, level = 26, spellID = 1850, source = "trainer", cost = 4400 },
                { rank = 2, level = 46, spellID = 9821, source = "trainer", cost = 16000 },
            },
        },
        {
            key = "demoralizing-roar", name = "Demoralizing Roar", icon = "ability_druid_demoralizingroar", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 99, source = "trainer", cost = 300 },
                { rank = 2, level = 20, spellID = 1735, source = "trainer", cost = 2400 },
                { rank = 3, level = 32, spellID = 9490, source = "trainer", cost = 6000 },
                { rank = 4, level = 42, spellID = 9747, source = "trainer", cost = 11000 },
                { rank = 5, level = 52, spellID = 9898, source = "trainer", cost = 23000 },
            },
        },
        {
            key = "dire-bear-form", name = "Dire Bear Form", icon = "ability_racial_bearform", classTrainer = true,
            ranks = {
                { level = 40, spellID = 9634, source = "trainer", cost = 10000 },
            },
        },
        {
            key = "enrage", name = "Enrage", icon = "ability_druid_enrage", classTrainer = true,
            ranks = {
                { level = 12, spellID = 5229, source = "trainer", cost = 800 },
            },
        },
        {
            key = "entangling-roots", name = "Entangling Roots", icon = "spell_nature_stranglevines", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 339, source = "trainer", cost = 200 },
                { rank = 2, level = 18, spellID = 1062, source = "trainer", cost = 1500 },
                { rank = 3, level = 28, spellID = 5195, source = "trainer", cost = 4500 },
                { rank = 4, level = 38, spellID = 5196, source = "trainer", cost = 9000 },
                { rank = 5, level = 48, spellID = 9852, source = "trainer", cost = 17000 },
                { rank = 6, level = 58, spellID = 9853, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "faerie-fire", name = "Faerie Fire", icon = "spell_nature_faeriefire", classTrainer = true,
            ranks = {
                { rank = 1, level = 18, spellID = 770, source = "trainer", cost = 1500 },
                { rank = 2, level = 30, spellID = 778, source = "trainer", cost = 4600 },
                { rank = 3, level = 42, spellID = 9749, source = "trainer", cost = 11000 },
                { rank = 4, level = 54, spellID = 9907, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "feline-grace", name = "Feline Grace", icon = "inv_feather_01", classTrainer = true,
            ranks = {
                { level = 40, spellID = 20719, source = "trainer", cost = 10000 },
            },
        },
        {
            key = "feral-charge", name = "Feral Charge", icon = "ability_hunter_pet_bear", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 1238122, source = "talent" },
            },
        },
        {
            key = "ferocious-bite", name = "Ferocious Bite", icon = "ability_druid_ferociousbite", classTrainer = true,
            ranks = {
                { rank = 1, level = 24, spellID = 1328618, source = "trainer", cost = 4300 },
                { rank = 2, level = 32, spellID = 22568, source = "trainer", cost = 6000 },
                { rank = 3, level = 40, spellID = 22827, source = "trainer", cost = 10000 },
                { rank = 4, level = 48, spellID = 22828, source = "trainer", cost = 17000 },
                { rank = 5, level = 56, spellID = 22829, source = "trainer", cost = 25000 },
                { rank = 6, level = 60, spellID = 31018, source = "book" },
            },
        },
        {
            key = "frenzied-regeneration", name = "Frenzied Regeneration", icon = "ability_bullrush", classTrainer = true,
            ranks = {
                { level = 36, spellID = 22842, source = "trainer", cost = 8000 },
            },
        },
        {
            key = "gift-of-the-wild", name = "Gift of the Wild", icon = "spell_nature_regeneration", classTrainer = true,
            ranks = {
                { rank = 1, level = 50, spellID = 21849, source = "book" },
                { rank = 2, level = 60, spellID = 21850, source = "book" },
            },
        },
        {
            key = "growl", name = "Growl", icon = "ability_physical_taunt", classTrainer = true,
            ranks = {
                { level = 10, spellID = 6795, source = "quest" },
            },
        },
        {
            key = "healing-touch", name = "Healing Touch", icon = "spell_nature_healingtouch", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 5185, source = "levelUp" },
                { rank = 2, level = 8, spellID = 5186, source = "trainer", cost = 200 },
                { rank = 3, level = 14, spellID = 5187, source = "trainer", cost = 900 },
                { rank = 4, level = 20, spellID = 5188, source = "trainer", cost = 2400 },
                { rank = 5, level = 26, spellID = 5189, source = "trainer", cost = 4400 },
                { rank = 6, level = 32, spellID = 6778, source = "trainer", cost = 6000 },
                { rank = 7, level = 38, spellID = 8903, source = "trainer", cost = 9000 },
                { rank = 8, level = 44, spellID = 9758, source = "trainer", cost = 14000 },
                { rank = 9, level = 50, spellID = 9888, source = "trainer", cost = 18000 },
                { rank = 10, level = 56, spellID = 9889, source = "trainer", cost = 25000 },
                { rank = 11, level = 60, spellID = 25297, source = "book" },
            },
        },
        {
            key = "hibernate", name = "Hibernate", icon = "spell_nature_sleep", classTrainer = true,
            ranks = {
                { rank = 1, level = 18, spellID = 2637, source = "trainer", cost = 1500 },
                { rank = 2, level = 38, spellID = 18657, source = "trainer", cost = 9000 },
                { rank = 3, level = 58, spellID = 18658, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "hurricane", name = "Hurricane", icon = "spell_nature_cyclone", classTrainer = true,
            ranks = {
                { rank = 1, level = 40, spellID = 16914, source = "trainer", cost = 10000 },
                { rank = 2, level = 50, spellID = 17401, source = "trainer", cost = 18000 },
                { rank = 3, level = 60, spellID = 17402, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "innervate", name = "Innervate", icon = "spell_nature_lightning", classTrainer = true,
            ranks = {
                { level = 40, spellID = 29166, source = "trainer", cost = 10000 },
            },
        },
        {
            key = "insect-swarm", name = "Insect Swarm", icon = "spell_nature_insectswarm", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 25, spellID = 5570, source = "talent" },
                { rank = 2, level = 30, spellID = 24974, source = "trainer", cost = 4600 },
                { rank = 3, level = 40, spellID = 24975, source = "trainer", cost = 10000 },
                { rank = 4, level = 50, spellID = 24976, source = "trainer", cost = 18000 },
                { rank = 5, level = 60, spellID = 24977, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "lacerate", name = "Lacerate", icon = "ability_druid_lacerate", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 25, spellID = 1328617, source = "talent" },
                { rank = 2, level = 34, spellID = 1328616, source = "trainer", cost = 7000 },
                { rank = 3, level = 42, spellID = 414644, source = "trainer", cost = 11000 },
                { rank = 4, level = 50, spellID = 1235826, source = "trainer", cost = 18000 },
                { rank = 5, level = 58, spellID = 1235827, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "mark-of-the-wild", name = "Mark of the Wild", icon = "spell_nature_regeneration", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 1126, source = "trainer", cost = 10 },
                { rank = 2, level = 10, spellID = 5232, source = "trainer", cost = 300 },
                { rank = 3, level = 20, spellID = 6756, source = "trainer", cost = 2400 },
                { rank = 4, level = 30, spellID = 5234, source = "trainer", cost = 4600 },
                { rank = 5, level = 40, spellID = 8907, source = "trainer", cost = 10000 },
                { rank = 6, level = 50, spellID = 9884, source = "trainer", cost = 18000 },
                { rank = 7, level = 60, spellID = 9885, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "maul", name = "Maul", icon = "ability_druid_maul", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 6807, source = "quest" },
                { rank = 2, level = 18, spellID = 6808, source = "trainer", cost = 1500 },
                { rank = 3, level = 26, spellID = 6809, source = "trainer", cost = 4400 },
                { rank = 4, level = 34, spellID = 8972, source = "trainer", cost = 7000 },
                { rank = 5, level = 42, spellID = 9745, source = "trainer", cost = 11000 },
                { rank = 6, level = 50, spellID = 9880, source = "trainer", cost = 18000 },
                { rank = 7, level = 58, spellID = 9881, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "moonfire", name = "Moonfire", icon = "spell_nature_starfall", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 8921, source = "trainer", cost = 100 },
                { rank = 2, level = 10, spellID = 8924, source = "trainer", cost = 300 },
                { rank = 3, level = 16, spellID = 8925, source = "trainer", cost = 1400 },
                { rank = 4, level = 22, spellID = 8926, source = "trainer", cost = 3300 },
                { rank = 5, level = 28, spellID = 8927, source = "trainer", cost = 4500 },
                { rank = 6, level = 34, spellID = 8928, source = "trainer", cost = 7000 },
                { rank = 7, level = 40, spellID = 8929, source = "trainer", cost = 10000 },
                { rank = 8, level = 46, spellID = 9833, source = "trainer", cost = 16000 },
                { rank = 9, level = 52, spellID = 9834, source = "trainer", cost = 23000 },
                { rank = 10, level = 58, spellID = 9835, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "moonkin-form", name = "Moonkin Form", icon = "spell_nature_forceofnature", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 24858, source = "talent" },
            },
        },
        {
            key = "nature-s-grasp", name = "Nature's Grasp", icon = "spell_nature_natureswrath", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 16689, source = "trainer", cost = 300 },
                { rank = 2, level = 18, spellID = 16810, source = "trainer", cost = 1500 },
                { rank = 3, level = 28, spellID = 16811, source = "trainer", cost = 4500 },
                { rank = 4, level = 38, spellID = 16812, source = "trainer", cost = 9000 },
                { rank = 5, level = 48, spellID = 16813, source = "trainer", cost = 17000 },
                { rank = 6, level = 58, spellID = 17329, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "nature-s-swiftness", name = "Nature's Swiftness", icon = "spell_nature_ravenform", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 17116, source = "talent" },
            },
        },
        {
            key = "omen-of-clarity", name = "Omen of Clarity", icon = "spell_nature_crystalball", classTrainer = true,
            ranks = {
                { level = 20, spellID = 16864, source = "trainer", cost = 2400 },
            },
        },
        {
            key = "poised", name = "Poised", icon = "ability_racial_darkflight", classTrainer = true,
            ranks = {
                { level = 32, spellID = 1328829, source = "trainer", cost = 6000 },
            },
        },
        {
            key = "pounce", name = "Pounce", icon = "ability_druid_supriseattack", classTrainer = true,
            ranks = {
                { rank = 1, level = 36, spellID = 9005, source = "trainer", cost = 8000 },
                { rank = 2, level = 46, spellID = 9823, source = "trainer", cost = 16000 },
                { rank = 3, level = 56, spellID = 9827, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "primal-bite", name = "Primal Bite", icon = "ability_racial_cannibalize", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 407995, source = "talent" },
                { rank = 2, level = 50, spellID = 1238069, source = "trainer", cost = 18000 },
                { rank = 3, level = 60, spellID = 1238070, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "prowl", name = "Prowl", icon = "ability_ambush", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 5215, source = "other" },
                { rank = 2, level = 40, spellID = 6783, source = "trainer", cost = 10000 },
                { rank = 3, level = 60, spellID = 9913, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "rake", name = "Rake", icon = "ability_druid_disembowel", classTrainer = true,
            ranks = {
                { rank = 1, level = 24, spellID = 1822, source = "trainer", cost = 4300 },
                { rank = 2, level = 34, spellID = 1823, source = "trainer", cost = 7000 },
                { rank = 3, level = 44, spellID = 1824, source = "trainer", cost = 14000 },
                { rank = 4, level = 54, spellID = 9904, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "ravage", name = "Ravage", icon = "ability_druid_ravage", classTrainer = true,
            ranks = {
                { rank = 1, level = 32, spellID = 6785, source = "trainer", cost = 6000 },
                { rank = 2, level = 42, spellID = 6787, source = "trainer", cost = 11000 },
                { rank = 3, level = 50, spellID = 9866, source = "trainer", cost = 18000 },
                { rank = 4, level = 58, spellID = 9867, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "rebirth", name = "Rebirth", icon = "spell_nature_reincarnation", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 20484, source = "trainer", cost = 2400 },
                { rank = 2, level = 30, spellID = 20739, source = "trainer", cost = 4600 },
                { rank = 3, level = 40, spellID = 20742, source = "trainer", cost = 10000 },
                { rank = 4, level = 50, spellID = 20747, source = "trainer", cost = 18000 },
                { rank = 5, level = 60, spellID = 20748, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "regrowth", name = "Regrowth", icon = "spell_nature_resistnature", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 8936, source = "trainer", cost = 800 },
                { rank = 2, level = 18, spellID = 8938, source = "trainer", cost = 1500 },
                { rank = 3, level = 24, spellID = 8939, source = "trainer", cost = 4300 },
                { rank = 4, level = 30, spellID = 8940, source = "trainer", cost = 4600 },
                { rank = 5, level = 36, spellID = 8941, source = "trainer", cost = 8000 },
                { rank = 6, level = 42, spellID = 9750, source = "trainer", cost = 11000 },
                { rank = 7, level = 48, spellID = 9856, source = "trainer", cost = 17000 },
                { rank = 8, level = 54, spellID = 9857, source = "trainer", cost = 24000 },
                { rank = 9, level = 60, spellID = 9858, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "rejuvenation", name = "Rejuvenation", icon = "spell_nature_rejuvenation", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 774, source = "trainer", cost = 100 },
                { rank = 2, level = 10, spellID = 1058, source = "trainer", cost = 300 },
                { rank = 3, level = 16, spellID = 1430, source = "trainer", cost = 1400 },
                { rank = 4, level = 22, spellID = 2090, source = "trainer", cost = 3300 },
                { rank = 5, level = 28, spellID = 2091, source = "trainer", cost = 4500 },
                { rank = 6, level = 34, spellID = 3627, source = "trainer", cost = 7000 },
                { rank = 7, level = 40, spellID = 8910, source = "trainer", cost = 10000 },
                { rank = 8, level = 46, spellID = 9839, source = "trainer", cost = 16000 },
                { rank = 9, level = 52, spellID = 9840, source = "trainer", cost = 23000 },
                { rank = 10, level = 58, spellID = 9841, source = "trainer", cost = 26000 },
                { rank = 11, level = 60, spellID = 25299, source = "book" },
            },
        },
        {
            key = "remove-curse", name = "Remove Curse", icon = "spell_holy_removecurse", classTrainer = true,
            ranks = {
                { level = 24, spellID = 2782, source = "trainer", cost = 4300 },
            },
        },
        {
            key = "revive", name = "Revive", icon = "ability_druid_lunarguidance", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 437138, source = "trainer", cost = 800 },
                { rank = 2, level = 24, spellID = 1237948, source = "trainer", cost = 4300 },
                { rank = 3, level = 36, spellID = 1237949, source = "trainer", cost = 8000 },
                { rank = 4, level = 48, spellID = 1237950, source = "trainer", cost = 17000 },
                { rank = 5, level = 60, spellID = 1237951, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "rip", name = "Rip", icon = "ability_ghoulfrenzy", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 1079, source = "other" },
                { rank = 2, level = 28, spellID = 9492, source = "trainer", cost = 4500 },
                { rank = 3, level = 36, spellID = 9493, source = "trainer", cost = 8000 },
                { rank = 4, level = 44, spellID = 9752, source = "trainer", cost = 14000 },
                { rank = 5, level = 52, spellID = 9894, source = "trainer", cost = 23000 },
                { rank = 6, level = 60, spellID = 9896, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "shifting-power", name = "Shifting Power", icon = "spell_druid_displacement", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 1322605, source = "talent" },
            },
        },
        {
            key = "shred", name = "Shred", icon = "spell_shadow_vampiricaura", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 5221, source = "trainer", cost = 2400 },
                { rank = 2, level = 30, spellID = 6800, source = "trainer", cost = 4600 },
                { rank = 3, level = 38, spellID = 8992, source = "trainer", cost = 9000 },
                { rank = 4, level = 46, spellID = 9829, source = "trainer", cost = 16000 },
                { rank = 5, level = 54, spellID = 9830, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "soothe-animal", name = "Soothe Animal", icon = "ability_hunter_beastsoothe", classTrainer = true,
            ranks = {
                { rank = 1, level = 22, spellID = 2908, source = "trainer", cost = 3300 },
                { rank = 2, level = 38, spellID = 8955, source = "trainer", cost = 9000 },
                { rank = 3, level = 54, spellID = 9901, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "starfire", name = "Starfire", icon = "spell_arcane_starfire", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 2912, source = "trainer", cost = 2400 },
                { rank = 2, level = 26, spellID = 8949, source = "trainer", cost = 4400 },
                { rank = 3, level = 34, spellID = 8950, source = "trainer", cost = 7000 },
                { rank = 4, level = 42, spellID = 8951, source = "trainer", cost = 11000 },
                { rank = 5, level = 50, spellID = 9875, source = "trainer", cost = 18000 },
                { rank = 6, level = 58, spellID = 9876, source = "trainer", cost = 26000 },
                { rank = 7, level = 60, spellID = 25298, source = "book" },
            },
        },
        {
            key = "swiftmend", name = "Swiftmend", icon = "inv_relics_idolofrejuvenation", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 18562, source = "talent" },
            },
        },
        {
            key = "swipe", name = "Swipe", icon = "inv_misc_monsterclaw_03", classTrainer = true,
            ranks = {
                { rank = 1, level = 16, spellID = 779, source = "trainer", cost = 1400 },
                { rank = 2, level = 24, spellID = 780, source = "trainer", cost = 4300 },
                { rank = 3, level = 34, spellID = 769, source = "trainer", cost = 7000 },
                { rank = 4, level = 44, spellID = 9754, source = "trainer", cost = 14000 },
                { rank = 5, level = 54, spellID = 9908, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "teleport-moonglade", name = "Teleport: Moonglade", icon = "spell_arcane_teleportmoonglade", classTrainer = true,
            ranks = {
                { level = 10, spellID = 18960, source = "other" },
            },
        },
        {
            key = "thorns", name = "Thorns", icon = "spell_nature_thorns", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 467, source = "trainer", cost = 100 },
                { rank = 2, level = 14, spellID = 782, source = "trainer", cost = 900 },
                { rank = 3, level = 24, spellID = 1075, source = "trainer", cost = 4300 },
                { rank = 4, level = 34, spellID = 8914, source = "trainer", cost = 7000 },
                { rank = 5, level = 44, spellID = 9756, source = "trainer", cost = 14000 },
                { rank = 6, level = 54, spellID = 9910, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "track-humanoids", name = "Track Humanoids", icon = "ability_tracking", classTrainer = true,
            ranks = {
                { level = 32, spellID = 5225, source = "trainer", cost = 6000 },
            },
        },
        {
            key = "tranquility", name = "Tranquility", icon = "spell_nature_tranquility", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 740, source = "trainer", cost = 4600 },
                { rank = 2, level = 40, spellID = 8918, source = "trainer", cost = 10000 },
                { rank = 3, level = 50, spellID = 9862, source = "trainer", cost = 18000 },
                { rank = 4, level = 60, spellID = 9863, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "travel-form", name = "Travel Form", icon = "ability_druid_travelform", classTrainer = true,
            ranks = {
                { level = 30, spellID = 783, source = "trainer", cost = 4600 },
            },
        },
        {
            key = "wild-growth", name = "Wild Growth", icon = "ability_druid_flourish", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 408120, source = "talent" },
                { rank = 2, level = 50, spellID = 1238214, source = "trainer", cost = 18000 },
                { rank = 3, level = 60, spellID = 1238215, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "wrath", name = "Wrath", icon = "spell_nature_abolishmagic", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 5176, source = "levelUp" },
                { rank = 2, level = 6, spellID = 5177, source = "trainer", cost = 100 },
                { rank = 3, level = 14, spellID = 5178, source = "trainer", cost = 900 },
                { rank = 4, level = 22, spellID = 5179, source = "trainer", cost = 3300 },
                { rank = 5, level = 30, spellID = 5180, source = "trainer", cost = 4600 },
                { rank = 6, level = 38, spellID = 6780, source = "trainer", cost = 9000 },
                { rank = 7, level = 46, spellID = 8905, source = "trainer", cost = 16000 },
                { rank = 8, level = 54, spellID = 9912, source = "trainer", cost = 24000 },
            },
        },
    }
end

R.HUNTER = function()
    return {
        {
            key = "aimed-shot", name = "Aimed Shot", icon = "inv_spear_07", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 19434, source = "trainer", cost = 2100 },
                { rank = 2, level = 28, spellID = 20900, source = "trainer", cost = 7500 },
                { rank = 3, level = 36, spellID = 20901, source = "trainer", cost = 13000 },
                { rank = 4, level = 44, spellID = 20902, source = "trainer", cost = 23000 },
                { rank = 5, level = 52, spellID = 20903, source = "trainer", cost = 36000 },
                { rank = 6, level = 60, spellID = 20904, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "arcane-shot", name = "Arcane Shot", icon = "ability_impalingbolt", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 3044, source = "trainer", cost = 100 },
                { rank = 2, level = 12, spellID = 14281, source = "trainer", cost = 600 },
                { rank = 3, level = 20, spellID = 14282, source = "trainer", cost = 2100 },
                { rank = 4, level = 28, spellID = 14283, source = "trainer", cost = 7500 },
                { rank = 5, level = 36, spellID = 14284, source = "trainer", cost = 13000 },
                { rank = 6, level = 44, spellID = 14285, source = "trainer", cost = 23000 },
                { rank = 7, level = 52, spellID = 14286, source = "trainer", cost = 36000 },
                { rank = 8, level = 60, spellID = 14287, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "aspect-of-the-beast", name = "Aspect of the Beast", icon = "ability_mount_pinktiger", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 13161, source = "trainer", cost = 7600 },
                { rank = 2, level = 40, spellID = 1299445, source = "trainer", cost = 16000 },
                { rank = 3, level = 50, spellID = 1299446, source = "trainer", cost = 30000 },
                { rank = 4, level = 60, spellID = 1299447, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "aspect-of-the-cheetah", name = "Aspect of the Cheetah", icon = "ability_mount_jungletiger", classTrainer = true,
            ranks = {
                { level = 20, spellID = 5118, source = "trainer", cost = 2100 },
            },
        },
        {
            key = "aspect-of-the-hawk", name = "Aspect of the Hawk", icon = "spell_nature_ravenform", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 13165, source = "trainer", cost = 400 },
                { rank = 2, level = 18, spellID = 14318, source = "trainer", cost = 1600 },
                { rank = 3, level = 28, spellID = 14319, source = "trainer", cost = 7500 },
                { rank = 4, level = 38, spellID = 14320, source = "trainer", cost = 15000 },
                { rank = 5, level = 48, spellID = 14321, source = "trainer", cost = 29000 },
                { rank = 6, level = 58, spellID = 14322, source = "trainer", cost = 39000 },
                { rank = 7, level = 60, spellID = 25296, source = "book" },
            },
        },
        {
            key = "aspect-of-the-monkey", name = "Aspect of the Monkey", icon = "ability_hunter_aspectofthemonkey", classTrainer = true,
            ranks = {
                { level = 4, spellID = 13163, source = "trainer", cost = 100 },
            },
        },
        {
            key = "aspect-of-the-pack", name = "Aspect of the Pack", icon = "ability_mount_whitetiger", classTrainer = true,
            ranks = {
                { level = 40, spellID = 13159, source = "trainer", cost = 16000 },
            },
        },
        {
            key = "aspect-of-the-wild", name = "Aspect of the Wild", icon = "spell_nature_protectionformnature", classTrainer = true,
            ranks = {
                { rank = 1, level = 46, spellID = 20043, source = "trainer", cost = 28000 },
                { rank = 2, level = 56, spellID = 20190, source = "trainer", cost = 38000 },
            },
        },
        {
            key = "auto-shot", name = "Auto Shot", icon = "ability_whirlwind", classTrainer = true,
            ranks = {
                { level = 1, spellID = 75, source = "levelUp" },
            },
        },
        {
            key = "beast-lore", name = "Beast Lore", icon = "ability_physical_taunt", classTrainer = true,
            ranks = {
                { level = 24, spellID = 1462, source = "trainer", cost = 7200 },
            },
        },
        {
            key = "beast-training", name = "Beast Training", icon = "ability_hunter_beastcall02", classTrainer = true,
            ranks = {
                { level = 10, spellID = 5149, source = "quest" },
            },
        },
        {
            key = "bestial-wrath", name = "Bestial Wrath", icon = "ability_druid_ferociousbite", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 19574, source = "talent" },
            },
        },
        {
            key = "call-pet", name = "Call Pet", icon = "ability_hunter_beastcall", classTrainer = true,
            ranks = {
                { level = 10, spellID = 883, source = "quest" },
            },
        },
        {
            key = "concussive-shot", name = "Concussive Shot", icon = "spell_frost_stun", classTrainer = true,
            ranks = {
                { level = 8, spellID = 5116, source = "trainer", cost = 200 },
            },
        },
        {
            key = "counterattack", name = "Counterattack", icon = "ability_warrior_challange", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 25, spellID = 19306, source = "talent" },
                { rank = 2, level = 30, spellID = 1242634, source = "trainer", cost = 7600 },
                { rank = 3, level = 42, spellID = 20909, source = "trainer", cost = 22000 },
                { rank = 4, level = 54, spellID = 20910, source = "trainer", cost = 37000 },
            },
        },
        {
            key = "deterrence", name = "Deterrence", icon = "ability_whirlwind", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 19263, source = "talent" },
            },
        },
        {
            key = "disengage", name = "Disengage", icon = "ability_rogue_feint", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 781, source = "trainer", cost = 2100 },
                { rank = 2, level = 34, spellID = 14272, source = "trainer", cost = 11000 },
                { rank = 3, level = 48, spellID = 14273, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "dismiss-pet", name = "Dismiss Pet", icon = "spell_nature_spiritwolf", classTrainer = true,
            ranks = {
                { level = 10, spellID = 2641, source = "quest" },
            },
        },
        {
            key = "distracting-shot", name = "Distracting Shot", icon = "spell_arcane_blink", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 20736, source = "trainer", cost = 600 },
                { rank = 2, level = 20, spellID = 14274, source = "trainer", cost = 2100 },
                { rank = 3, level = 30, spellID = 15629, source = "trainer", cost = 7600 },
                { rank = 4, level = 40, spellID = 15630, source = "trainer", cost = 16000 },
                { rank = 5, level = 50, spellID = 15631, source = "trainer", cost = 30000 },
                { rank = 6, level = 60, spellID = 15632, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "eagle-eye", name = "Eagle Eye", icon = "ability_hunter_eagleeye", classTrainer = true,
            ranks = {
                { level = 14, spellID = 6197, source = "trainer", cost = 1200 },
            },
        },
        {
            key = "explosive-trap", name = "Explosive Trap", icon = "spell_fire_selfdestruct", classTrainer = true,
            ranks = {
                { rank = 1, level = 34, spellID = 13813, source = "trainer", cost = 11000 },
                { rank = 2, level = 44, spellID = 14316, source = "trainer", cost = 23000 },
                { rank = 3, level = 54, spellID = 14317, source = "trainer", cost = 37000 },
            },
        },
        {
            key = "eyes-of-the-beast", name = "Eyes of the Beast", icon = "ability_eyeoftheowl", classTrainer = true,
            ranks = {
                { level = 14, spellID = 1002, source = "trainer", cost = 1200 },
            },
        },
        {
            key = "feed-pet", name = "Feed Pet", icon = "ability_hunter_beasttraining", classTrainer = true,
            ranks = {
                { level = 10, spellID = 6991, source = "quest" },
            },
        },
        {
            key = "feign-death", name = "Feign Death", icon = "ability_rogue_feigndeath", classTrainer = true,
            ranks = {
                { level = 30, spellID = 5384, source = "trainer", cost = 7600 },
            },
        },
        {
            key = "flare", name = "Flare", icon = "spell_fire_flare", classTrainer = true,
            ranks = {
                { level = 32, spellID = 1543, source = "trainer", cost = 10000 },
            },
        },
        {
            key = "freezing-trap", name = "Freezing Trap", icon = "spell_frost_chainsofice", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 1499, source = "trainer", cost = 2100 },
                { rank = 2, level = 40, spellID = 14310, source = "trainer", cost = 16000 },
                { rank = 3, level = 60, spellID = 14311, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "frost-trap", name = "Frost Trap", icon = "spell_frost_freezingbreath", classTrainer = true,
            ranks = {
                { level = 28, spellID = 13809, source = "trainer", cost = 7500 },
            },
        },
        {
            key = "hunter-s-mark", name = "Hunter's Mark", icon = "ability_hunter_snipershot", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 1130, source = "trainer", cost = 100 },
                { rank = 2, level = 22, spellID = 14323, source = "trainer", cost = 7000 },
                { rank = 3, level = 40, spellID = 14324, source = "trainer", cost = 16000 },
                { rank = 4, level = 58, spellID = 14325, source = "trainer", cost = 39000 },
            },
        },
        {
            key = "immolation-trap", name = "Immolation Trap", icon = "spell_fire_flameshock", classTrainer = true,
            ranks = {
                { rank = 1, level = 16, spellID = 13795, source = "trainer", cost = 1500 },
                { rank = 2, level = 26, spellID = 14302, source = "trainer", cost = 7400 },
                { rank = 3, level = 36, spellID = 14303, source = "trainer", cost = 13000 },
                { rank = 4, level = 46, spellID = 14304, source = "trainer", cost = 28000 },
                { rank = 5, level = 56, spellID = 14305, source = "trainer", cost = 38000 },
            },
        },
        {
            key = "intimidation", name = "Intimidation", icon = "ability_devour", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 19577, source = "talent" },
            },
        },
        {
            key = "lacerate", name = "Lacerate", icon = "ability_gouge", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 24118, source = "other" },
                { rank = 2, level = 40, spellID = 24119, source = "other" },
                { rank = 3, level = 50, spellID = 24120, source = "other" },
                { rank = 4, level = 60, spellID = 1299332, source = "other" },
            },
        },
        {
            key = "mend-pet", name = "Mend Pet", icon = "ability_hunter_mendpet", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 136, source = "trainer", cost = 600 },
                { rank = 2, level = 20, spellID = 3111, source = "trainer", cost = 2100 },
                { rank = 3, level = 28, spellID = 3661, source = "trainer", cost = 7500 },
                { rank = 4, level = 36, spellID = 3662, source = "trainer", cost = 13000 },
                { rank = 5, level = 44, spellID = 13542, source = "trainer", cost = 23000 },
                { rank = 6, level = 52, spellID = 13543, source = "trainer", cost = 36000 },
                { rank = 7, level = 60, spellID = 13544, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "mongoose-bite", name = "Mongoose Bite", icon = "ability_hunter_swiftstrike", classTrainer = true,
            ranks = {
                { rank = 1, level = 16, spellID = 1495, source = "trainer", cost = 1500 },
                { rank = 2, level = 30, spellID = 14269, source = "trainer", cost = 7600 },
                { rank = 3, level = 44, spellID = 14270, source = "trainer", cost = 23000 },
                { rank = 4, level = 58, spellID = 14271, source = "trainer", cost = 39000 },
            },
        },
        {
            key = "multi-shot", name = "Multi-Shot", icon = "ability_upgrademoonglaive", classTrainer = true,
            ranks = {
                { level = 18, spellID = 2643, source = "trainer", cost = 1600 },
            },
        },
        {
            key = "rapid-fire", name = "Rapid Fire", icon = "ability_hunter_runningshot", classTrainer = true,
            ranks = {
                { level = 26, spellID = 3045, source = "trainer", cost = 7400 },
            },
        },
        {
            key = "raptor-strike", name = "Raptor Strike", icon = "ability_meleedamage", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 2973, source = "levelUp" },
                { rank = 2, level = 8, spellID = 14260, source = "trainer", cost = 200 },
                { rank = 3, level = 16, spellID = 14261, source = "trainer", cost = 1500 },
                { rank = 4, level = 24, spellID = 14262, source = "trainer", cost = 7200 },
                { rank = 5, level = 32, spellID = 14263, source = "trainer", cost = 10000 },
                { rank = 6, level = 40, spellID = 14264, source = "trainer", cost = 16000 },
                { rank = 7, level = 48, spellID = 14265, source = "trainer", cost = 29000 },
                { rank = 8, level = 56, spellID = 14266, source = "trainer", cost = 38000 },
            },
        },
        {
            key = "revive-pet", name = "Revive Pet", icon = "ability_hunter_beastsoothe", classTrainer = true,
            ranks = {
                { level = 10, spellID = 982, source = "quest" },
            },
        },
        {
            key = "scare-beast", name = "Scare Beast", icon = "ability_druid_cower", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 1513, source = "trainer", cost = 1200 },
                { rank = 2, level = 30, spellID = 14326, source = "trainer", cost = 7600 },
                { rank = 3, level = 46, spellID = 14327, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "scatter-shot", name = "Scatter Shot", icon = "ability_golemstormbolt", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 19503, source = "talent" },
            },
        },
        {
            key = "scorpid-sting", name = "Scorpid Sting", icon = "ability_hunter_criticalshot", classTrainer = true,
            ranks = {
                { level = 22, spellID = 3043, source = "trainer", cost = 7000 },
            },
        },
        {
            key = "serpent-sting", name = "Serpent Sting", icon = "ability_hunter_quickshot", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 1978, source = "trainer", cost = 100 },
                { rank = 2, level = 10, spellID = 13549, source = "trainer", cost = 400 },
                { rank = 3, level = 18, spellID = 13550, source = "trainer", cost = 1600 },
                { rank = 4, level = 26, spellID = 13551, source = "trainer", cost = 7400 },
                { rank = 5, level = 34, spellID = 13552, source = "trainer", cost = 11000 },
                { rank = 6, level = 42, spellID = 13553, source = "trainer", cost = 22000 },
                { rank = 7, level = 50, spellID = 13554, source = "trainer", cost = 30000 },
                { rank = 8, level = 58, spellID = 13555, source = "trainer", cost = 39000 },
                { rank = 9, level = 60, spellID = 25295, source = "book" },
            },
        },
        {
            key = "sniper-shot", name = "Sniper Shot", icon = "hunter_pvp_snipershot", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 1310687, source = "talent" },
                { rank = 2, level = 48, spellID = 1310785, source = "trainer", cost = 29000 },
                { rank = 3, level = 58, spellID = 1310786, source = "trainer", cost = 39000 },
            },
        },
        {
            key = "strider-kick", name = "Strider Kick", icon = "ability_hunter_pet_tallstrider", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 1317257, source = "talent" },
            },
        },
        {
            key = "summon-hawk", name = "Summon Hawk", icon = "ability_hunter_animalhandler", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 25, spellID = 1293241, source = "talent" },
                { rank = 2, level = 36, spellID = 1293525, source = "trainer", cost = 13000 },
                { rank = 3, level = 48, spellID = 1293526, source = "trainer", cost = 29000 },
                { rank = 4, level = 60, spellID = 1293527, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "tame-beast", name = "Tame Beast", icon = "ability_hunter_beasttaming", classTrainer = true,
            ranks = {
                { level = 10, spellID = 1515, source = "quest" },
            },
        },
        {
            key = "track-beasts", name = "Track Beasts", icon = "ability_tracking", classTrainer = true,
            ranks = {
                { level = 1, spellID = 1494, source = "trainer", cost = 10 },
            },
        },
        {
            key = "track-demons", name = "Track Demons", icon = "spell_shadow_summonfelhunter", classTrainer = true,
            ranks = {
                { level = 32, spellID = 19878, source = "trainer", cost = 10000 },
            },
        },
        {
            key = "track-dragonkin", name = "Track Dragonkin", icon = "inv_misc_head_dragon_01", classTrainer = true,
            ranks = {
                { level = 50, spellID = 19879, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "track-elementals", name = "Track Elementals", icon = "spell_frost_summonwaterelemental", classTrainer = true,
            ranks = {
                { level = 26, spellID = 19880, source = "trainer", cost = 7400 },
            },
        },
        {
            key = "track-giants", name = "Track Giants", icon = "ability_racial_avatar", classTrainer = true,
            ranks = {
                { level = 40, spellID = 19882, source = "trainer", cost = 16000 },
            },
        },
        {
            key = "track-hidden", name = "Track Hidden", icon = "ability_stealth", classTrainer = true,
            ranks = {
                { level = 24, spellID = 19885, source = "trainer", cost = 7200 },
            },
        },
        {
            key = "track-humanoids", name = "Track Humanoids", icon = "spell_holy_prayerofhealing", classTrainer = true,
            ranks = {
                { level = 10, spellID = 19883, source = "trainer", cost = 400 },
            },
        },
        {
            key = "track-undead", name = "Track Undead", icon = "spell_shadow_darksummoning", classTrainer = true,
            ranks = {
                { level = 18, spellID = 19884, source = "trainer", cost = 1600 },
            },
        },
        {
            key = "tranquilizing-shot", name = "Tranquilizing Shot", icon = "spell_nature_drowsy", classTrainer = true,
            ranks = {
                { level = 60, spellID = 19801, source = "book" },
            },
        },
        {
            key = "trueshot-aura", name = "Trueshot Aura", icon = "ability_trueshot", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 25, spellID = 1299346, source = "talent" },
                { rank = 2, level = 32, spellID = 1299348, source = "trainer", cost = 10000 },
                { rank = 3, level = 40, spellID = 19506, source = "trainer", cost = 16000 },
                { rank = 4, level = 50, spellID = 20905, source = "trainer", cost = 30000 },
                { rank = 5, level = 60, spellID = 20906, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "viper-sting", name = "Viper Sting", icon = "ability_hunter_aimedshot", classTrainer = true,
            ranks = {
                { rank = 1, level = 36, spellID = 3034, source = "trainer", cost = 13000 },
                { rank = 2, level = 46, spellID = 14279, source = "trainer", cost = 28000 },
                { rank = 3, level = 56, spellID = 14280, source = "trainer", cost = 38000 },
            },
        },
        {
            key = "volley", name = "Volley", icon = "ability_marksmanship", classTrainer = true,
            ranks = {
                { rank = 1, level = 40, spellID = 1510, source = "trainer", cost = 16000 },
                { rank = 2, level = 50, spellID = 14294, source = "trainer", cost = 30000 },
                { rank = 3, level = 58, spellID = 14295, source = "trainer", cost = 39000 },
            },
        },
        {
            key = "wing-clip", name = "Wing Clip", icon = "ability_rogue_trip", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 2974, source = "trainer", cost = 600 },
                { rank = 2, level = 38, spellID = 14267, source = "trainer", cost = 15000 },
                { rank = 3, level = 60, spellID = 14268, source = "trainer", cost = 42000 },
            },
        },
    }
end

R.MAGE = function()
    return {
        {
            key = "amplify-magic", name = "Amplify Magic", icon = "spell_holy_flashheal", classTrainer = true,
            ranks = {
                { rank = 1, level = 18, spellID = 1008, source = "trainer", cost = 1800 },
                { rank = 2, level = 30, spellID = 8455, source = "trainer", cost = 6200 },
                { rank = 3, level = 42, spellID = 10169, source = "trainer", cost = 14000 },
                { rank = 4, level = 54, spellID = 10170, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "arcane-blast", name = "Arcane Blast", icon = "spell_arcane_blast", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 20, spellID = 400574, source = "talent" },
                { rank = 2, level = 30, spellID = 1239696, source = "trainer", cost = 6200 },
                { rank = 3, level = 40, spellID = 1239697, source = "trainer", cost = 13000 },
                { rank = 4, level = 50, spellID = 1239699, source = "trainer", cost = 23000 },
                { rank = 5, level = 60, spellID = 1239700, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "arcane-brilliance", name = "Arcane Brilliance", icon = "spell_holy_arcaneintellect", classTrainer = true,
            ranks = {
                { level = 56, spellID = 23028, source = "book" },
            },
        },
        {
            key = "arcane-explosion", name = "Arcane Explosion", icon = "spell_nature_wispsplode", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 1449, source = "trainer", cost = 900 },
                { rank = 2, level = 22, spellID = 8437, source = "trainer", cost = 3300 },
                { rank = 3, level = 30, spellID = 8438, source = "trainer", cost = 6200 },
                { rank = 4, level = 38, spellID = 8439, source = "trainer", cost = 12000 },
                { rank = 5, level = 46, spellID = 10201, source = "trainer", cost = 20000 },
                { rank = 6, level = 54, spellID = 10202, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "arcane-intellect", name = "Arcane Intellect", icon = "spell_holy_magicalsentry", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 1459, source = "trainer" },
                { rank = 2, level = 14, spellID = 1460, source = "trainer", cost = 900 },
                { rank = 3, level = 28, spellID = 1461, source = "trainer", cost = 5500 },
                { rank = 4, level = 42, spellID = 10156, source = "trainer", cost = 14000 },
                { rank = 5, level = 56, spellID = 10157, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "arcane-missiles", name = "Arcane Missiles", icon = "spell_nature_starfall", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 5143, source = "trainer" },
                { rank = 2, level = 16, spellID = 5144, source = "trainer", cost = 1700 },
                { rank = 3, level = 24, spellID = 5145, source = "trainer", cost = 4300 },
                { rank = 4, level = 32, spellID = 8416, source = "trainer", cost = 8000 },
                { rank = 5, level = 40, spellID = 8417, source = "trainer", cost = 13000 },
                { rank = 6, level = 48, spellID = 10211, source = "trainer", cost = 21000 },
                { rank = 7, level = 56, spellID = 10212, source = "trainer", cost = 28000 },
                { rank = 8, level = 56, spellID = 25345, source = "book" },
            },
        },
        {
            key = "arcane-power", name = "Arcane Power", icon = "spell_nature_lightning", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 12042, source = "talent" },
            },
        },
        {
            key = "arcane-wrath", name = "Arcane Wrath", icon = "ability_mage_netherwindpresence", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 25, spellID = 1326079, source = "talent" },
                { rank = 2, level = 36, spellID = 1326080, source = "trainer", cost = 11000 },
                { rank = 3, level = 48, spellID = 1326081, source = "trainer", cost = 22000 },
                { rank = 4, level = 60, spellID = 1326082, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "blast-wave", name = "Blast Wave", icon = "spell_holy_excorcism_02", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 30, spellID = 11113, source = "talent" },
                { rank = 2, level = 36, spellID = 13018, source = "trainer", cost = 11000 },
                { rank = 3, level = 44, spellID = 13019, source = "trainer", cost = 15000 },
                { rank = 4, level = 52, spellID = 13020, source = "trainer", cost = 24000 },
                { rank = 5, level = 60, spellID = 13021, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "blink", name = "Blink", icon = "spell_arcane_blink", classTrainer = true,
            ranks = {
                { level = 20, spellID = 1953, source = "trainer", cost = 2100 },
            },
        },
        {
            key = "blizzard", name = "Blizzard", icon = "spell_frost_icestorm", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 10, source = "trainer", cost = 2100 },
                { rank = 2, level = 28, spellID = 6141, source = "trainer", cost = 5500 },
                { rank = 3, level = 36, spellID = 8427, source = "trainer", cost = 11000 },
                { rank = 4, level = 44, spellID = 10185, source = "trainer", cost = 15000 },
                { rank = 5, level = 52, spellID = 10186, source = "trainer", cost = 24000 },
                { rank = 6, level = 60, spellID = 10187, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "cold-snap", name = "Cold Snap", icon = "spell_frost_wizardmark", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 12472, source = "talent" },
            },
        },
        {
            key = "combustion", name = "Combustion", icon = "spell_fire_sealoffire", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 11129, source = "talent" },
            },
        },
        {
            key = "comprehend-scroll", name = "Comprehend Scroll", icon = "8188276",
            ranks = {
                { level = 6, spellID = 1309965, source = "trainer" },
            },
        },
        {
            key = "comprehend-scroll-comprehension", name = "Comprehend Scroll", icon = "8188276", variant = "Comprehension",
            ranks = {
                { level = 6, spellID = 1296017, source = "trainer" },
            },
        },
        {
            key = "cone-of-cold", name = "Cone of Cold", icon = "spell_frost_glacier", classTrainer = true,
            ranks = {
                { rank = 1, level = 26, spellID = 120, source = "trainer", cost = 4800 },
                { rank = 2, level = 34, spellID = 8492, source = "trainer", cost = 9000 },
                { rank = 3, level = 42, spellID = 10159, source = "trainer", cost = 14000 },
                { rank = 4, level = 50, spellID = 10160, source = "trainer", cost = 23000 },
                { rank = 5, level = 58, spellID = 10161, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "conjure-food", name = "Conjure Food", icon = "inv_misc_food_73cinnamonroll", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 587, source = "trainer" },
                { rank = 2, level = 12, spellID = 597, source = "trainer", cost = 600 },
                { rank = 3, level = 22, spellID = 990, source = "trainer", cost = 3300 },
                { rank = 4, level = 32, spellID = 6129, source = "trainer", cost = 8000 },
                { rank = 5, level = 42, spellID = 10144, source = "trainer", cost = 14000 },
                { rank = 6, level = 52, spellID = 10145, source = "trainer", cost = 24000 },
                { rank = 7, level = 60, spellID = 28612, source = "book" },
            },
        },
        {
            key = "conjure-mana-agate", name = "Conjure Mana Agate", icon = "inv_misc_gem_emerald_01", classTrainer = true,
            ranks = {
                { level = 28, spellID = 759, source = "trainer", cost = 5500 },
            },
        },
        {
            key = "conjure-mana-citrine", name = "Conjure Mana Citrine", icon = "inv_misc_gem_opal_01", classTrainer = true,
            ranks = {
                { level = 48, spellID = 10053, source = "trainer", cost = 21000 },
            },
        },
        {
            key = "conjure-mana-jade", name = "Conjure Mana Jade", icon = "inv_misc_gem_emerald_02", classTrainer = true,
            ranks = {
                { level = 38, spellID = 3552, source = "trainer", cost = 12000 },
            },
        },
        {
            key = "conjure-mana-ruby", name = "Conjure Mana Ruby", icon = "inv_misc_gem_ruby_01", classTrainer = true,
            ranks = {
                { level = 58, spellID = 10054, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "conjure-water", name = "Conjure Water", icon = "inv_drink_18", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 5504, source = "trainer" },
                { rank = 2, level = 10, spellID = 5505, source = "trainer", cost = 300 },
                { rank = 3, level = 20, spellID = 5506, source = "trainer", cost = 2100 },
                { rank = 4, level = 30, spellID = 6127, source = "trainer", cost = 6200 },
                { rank = 5, level = 40, spellID = 10138, source = "trainer", cost = 13000 },
                { rank = 6, level = 50, spellID = 10139, source = "trainer", cost = 23000 },
                { rank = 7, level = 60, spellID = 10140, source = "quest" },
            },
        },
        {
            key = "counterspell", name = "Counterspell", icon = "spell_frost_iceshock", classTrainer = true,
            ranks = {
                { level = 24, spellID = 2139, source = "trainer", cost = 4300 },
            },
        },
        {
            key = "dampen-magic", name = "Dampen Magic", icon = "spell_nature_abolishmagic", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 604, source = "trainer", cost = 600 },
                { rank = 2, level = 24, spellID = 8450, source = "trainer", cost = 4300 },
                { rank = 3, level = 36, spellID = 8451, source = "trainer", cost = 11000 },
                { rank = 4, level = 48, spellID = 10173, source = "trainer", cost = 21000 },
                { rank = 5, level = 60, spellID = 10174, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "evocation", name = "Evocation", icon = "spell_nature_purge", classTrainer = true,
            ranks = {
                { level = 20, spellID = 12051, source = "trainer", cost = 2100 },
            },
        },
        {
            key = "fire-blast", name = "Fire Blast", icon = "spell_fire_fireball", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 2136, source = "trainer" },
                { rank = 2, level = 14, spellID = 2137, source = "trainer", cost = 900 },
                { rank = 3, level = 22, spellID = 2138, source = "trainer", cost = 3300 },
                { rank = 4, level = 30, spellID = 8412, source = "trainer", cost = 6200 },
                { rank = 5, level = 38, spellID = 8413, source = "trainer", cost = 12000 },
                { rank = 6, level = 46, spellID = 10197, source = "trainer", cost = 20000 },
                { rank = 7, level = 54, spellID = 10199, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "fire-ward", name = "Fire Ward", icon = "spell_fire_firearmor", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 543, source = "trainer", cost = 2100 },
                { rank = 2, level = 30, spellID = 8457, source = "trainer", cost = 6200 },
                { rank = 3, level = 40, spellID = 8458, source = "trainer", cost = 13000 },
                { rank = 4, level = 50, spellID = 10223, source = "trainer", cost = 23000 },
                { rank = 5, level = 60, spellID = 10225, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "fireball", name = "Fireball", icon = "spell_fire_flamebolt", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 133, source = "levelUp" },
                { rank = 2, level = 6, spellID = 143, source = "trainer" },
                { rank = 3, level = 12, spellID = 145, source = "trainer", cost = 600 },
                { rank = 4, level = 18, spellID = 3140, source = "trainer", cost = 1800 },
                { rank = 5, level = 24, spellID = 8400, source = "trainer", cost = 4300 },
                { rank = 6, level = 30, spellID = 8401, source = "trainer", cost = 6200 },
                { rank = 7, level = 36, spellID = 8402, source = "trainer", cost = 11000 },
                { rank = 8, level = 42, spellID = 10148, source = "trainer", cost = 14000 },
                { rank = 9, level = 48, spellID = 10149, source = "trainer", cost = 21000 },
                { rank = 10, level = 54, spellID = 10150, source = "trainer", cost = 26000 },
                { rank = 11, level = 60, spellID = 10151, source = "trainer", cost = 30000 },
                { rank = 12, level = 60, spellID = 25306, source = "book" },
            },
        },
        {
            key = "flamestrike", name = "Flamestrike", icon = "spell_fire_selfdestruct", classTrainer = true,
            ranks = {
                { rank = 1, level = 16, spellID = 2120, source = "trainer", cost = 1700 },
                { rank = 2, level = 24, spellID = 2121, source = "trainer", cost = 4300 },
                { rank = 3, level = 32, spellID = 8422, source = "trainer", cost = 8000 },
                { rank = 4, level = 40, spellID = 8423, source = "trainer", cost = 13000 },
                { rank = 5, level = 48, spellID = 10215, source = "trainer", cost = 21000 },
                { rank = 6, level = 56, spellID = 10216, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "frost-armor", name = "Frost Armor", icon = "spell_frost_frostarmor02", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 168, source = "levelUp" },
                { rank = 2, level = 10, spellID = 7300, source = "trainer", cost = 300 },
                { rank = 3, level = 20, spellID = 7301, source = "trainer", cost = 2100 },
            },
        },
        {
            key = "frost-nova", name = "Frost Nova", icon = "spell_frost_frostnova", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 122, source = "trainer", cost = 300 },
                { rank = 2, level = 26, spellID = 865, source = "trainer", cost = 4800 },
                { rank = 3, level = 40, spellID = 6131, source = "trainer", cost = 13000 },
                { rank = 4, level = 54, spellID = 10230, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "frost-ward", name = "Frost Ward", icon = "spell_frost_frostward", classTrainer = true,
            ranks = {
                { rank = 1, level = 22, spellID = 6143, source = "trainer", cost = 3300 },
                { rank = 2, level = 32, spellID = 8461, source = "trainer", cost = 8000 },
                { rank = 3, level = 42, spellID = 8462, source = "trainer", cost = 14000 },
                { rank = 4, level = 52, spellID = 10177, source = "trainer", cost = 24000 },
                { rank = 5, level = 60, spellID = 28609, source = "book" },
            },
        },
        {
            key = "frostbolt", name = "Frostbolt", icon = "spell_frost_frostbolt02", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 116, source = "trainer" },
                { rank = 2, level = 8, spellID = 205, source = "trainer" },
                { rank = 3, level = 14, spellID = 837, source = "trainer", cost = 900 },
                { rank = 4, level = 20, spellID = 7322, source = "trainer", cost = 2100 },
                { rank = 5, level = 26, spellID = 8406, source = "trainer", cost = 4800 },
                { rank = 6, level = 32, spellID = 8407, source = "trainer", cost = 8000 },
                { rank = 7, level = 38, spellID = 8408, source = "trainer", cost = 12000 },
                { rank = 8, level = 44, spellID = 10179, source = "trainer", cost = 15000 },
                { rank = 9, level = 50, spellID = 10180, source = "trainer", cost = 23000 },
                { rank = 10, level = 56, spellID = 10181, source = "trainer", cost = 28000 },
                { rank = 11, level = 60, spellID = 25304, source = "book" },
            },
        },
        {
            key = "frostfire-bolt", name = "Frostfire Bolt", icon = "ability_mage_frostfirebolt", classTrainer = true,
            ranks = {
                { rank = 1, level = 40, spellID = 401502, source = "trainer", cost = 13000 },
                { rank = 2, level = 50, spellID = 1237312, source = "trainer", cost = 23000 },
                { rank = 3, level = 60, spellID = 1237313, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "ice-armor", name = "Ice Armor", icon = "spell_frost_frostarmor02", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 7302, source = "trainer", cost = 6200 },
                { rank = 2, level = 40, spellID = 7320, source = "trainer", cost = 13000 },
                { rank = 3, level = 50, spellID = 10219, source = "trainer", cost = 23000 },
                { rank = 4, level = 60, spellID = 10220, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "ice-barrier", name = "Ice Barrier", icon = "spell_ice_lament", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 11426, source = "talent" },
                { rank = 2, level = 46, spellID = 13031, source = "trainer", cost = 20000 },
                { rank = 3, level = 52, spellID = 13032, source = "trainer", cost = 24000 },
                { rank = 4, level = 58, spellID = 13033, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "ice-block", name = "Ice Block", icon = "spell_frost_frost", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 11958, source = "talent" },
            },
        },
        {
            key = "ice-lance", name = "Ice Lance", icon = "spell_frost_frostblast", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 20, spellID = 1312002, source = "talent" },
                { rank = 2, level = 28, spellID = 400640, source = "trainer", cost = 5500 },
                { rank = 3, level = 34, spellID = 1240044, source = "trainer", cost = 9000 },
                { rank = 4, level = 42, spellID = 1240045, source = "trainer", cost = 14000 },
                { rank = 5, level = 48, spellID = 1240046, source = "trainer", cost = 21000 },
                { rank = 6, level = 56, spellID = 1240047, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "mage-armor", name = "Mage Armor", icon = "spell_magearmor", classTrainer = true,
            ranks = {
                { rank = 1, level = 34, spellID = 6117, source = "trainer", cost = 9000 },
                { rank = 2, level = 46, spellID = 22782, source = "trainer", cost = 21000 },
                { rank = 3, level = 58, spellID = 22783, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "mana-shield", name = "Mana Shield", icon = "spell_shadow_detectlesserinvisibility", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 1463, source = "trainer", cost = 2100 },
                { rank = 2, level = 28, spellID = 8494, source = "trainer", cost = 5500 },
                { rank = 3, level = 36, spellID = 8495, source = "trainer", cost = 11000 },
                { rank = 4, level = 44, spellID = 10191, source = "trainer", cost = 15000 },
                { rank = 5, level = 52, spellID = 10192, source = "trainer", cost = 24000 },
                { rank = 6, level = 60, spellID = 10193, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "polymorph", name = "Polymorph", icon = "spell_nature_polymorph", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 118, source = "trainer" },
                { rank = 2, level = 20, spellID = 12824, source = "trainer", cost = 2100 },
                { rank = 3, level = 40, spellID = 12825, source = "trainer", cost = 13000 },
                { rank = 4, level = 60, spellID = 12826, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "polymorph-pig", name = "Polymorph", icon = "spell_magic_polymorphpig", classTrainer = true, variant = "Pig",
            ranks = {
                { level = 60, spellID = 28272, source = "quest" },
            },
        },
        {
            key = "polymorph-turtle", name = "Polymorph", icon = "ability_hunter_pet_turtle", classTrainer = true, variant = "Turtle",
            ranks = {
                { level = 60, spellID = 28271, source = "book" },
            },
        },
        {
            key = "polymorph-cow", name = "Polymorph: Cow", icon = "spell_nature_polymorph_cow", classTrainer = true,
            ranks = {
                { level = 60, spellID = 28270, source = "book" },
            },
        },
        {
            key = "portal-darnassus", name = "Portal: Darnassus", icon = "spell_arcane_portaldarnassus", classTrainer = true, races = { 7, 95, 1 },
            ranks = {
                { level = 50, spellID = 11419, source = "trainer", cost = 32000 },
            },
        },
        {
            key = "portal-ironforge", name = "Portal: Ironforge", icon = "spell_arcane_portalironforge", classTrainer = true, races = { 7, 95, 1 },
            ranks = {
                { level = 40, spellID = 11416, source = "trainer", cost = 15000 },
            },
        },
        {
            key = "portal-orgrimmar", name = "Portal: Orgrimmar", icon = "spell_arcane_portalorgrimmar", classTrainer = true, races = { 2, 8, 5 },
            ranks = {
                { level = 40, spellID = 11417, source = "trainer" },
            },
        },
        {
            key = "portal-stormwind", name = "Portal: Stormwind", icon = "spell_arcane_portalstormwind", classTrainer = true, races = { 7, 95, 1 },
            ranks = {
                { level = 40, spellID = 10059, source = "trainer", cost = 15000 },
            },
        },
        {
            key = "portal-thunder-bluff", name = "Portal: Thunder Bluff", icon = "spell_arcane_portalthunderbluff", classTrainer = true, races = { 2, 8, 5 },
            ranks = {
                { level = 50, spellID = 11420, source = "trainer" },
            },
        },
        {
            key = "portal-undercity", name = "Portal: Undercity", icon = "spell_arcane_portalundercity", classTrainer = true, races = { 2, 8, 5 },
            ranks = {
                { level = 40, spellID = 11418, source = "trainer" },
            },
        },
        {
            key = "presence-of-mind", name = "Presence of Mind", icon = "spell_nature_enchantarmor", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 12043, source = "talent" },
            },
        },
        {
            key = "pyroblast", name = "Pyroblast", icon = "spell_fire_fireball02", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 20, spellID = 11366, source = "talent" },
                { rank = 2, level = 24, spellID = 12505, source = "trainer", cost = 4300 },
                { rank = 3, level = 30, spellID = 12522, source = "trainer", cost = 6200 },
                { rank = 4, level = 36, spellID = 12523, source = "trainer", cost = 11000 },
                { rank = 5, level = 42, spellID = 12524, source = "trainer", cost = 14000 },
                { rank = 6, level = 48, spellID = 12525, source = "trainer", cost = 21000 },
                { rank = 7, level = 54, spellID = 12526, source = "trainer", cost = 26000 },
                { rank = 8, level = 60, spellID = 18809, source = "trainer", cost = 30000 },
            },
        },
        {
            key = "remove-lesser-curse", name = "Remove Lesser Curse", icon = "spell_nature_removecurse", classTrainer = true,
            ranks = {
                { level = 18, spellID = 475, source = "trainer", cost = 1800 },
            },
        },
        {
            key = "scorch", name = "Scorch", icon = "spell_fire_soulburn", classTrainer = true,
            ranks = {
                { rank = 1, level = 22, spellID = 2948, source = "trainer", cost = 3300 },
                { rank = 2, level = 28, spellID = 8444, source = "trainer", cost = 5500 },
                { rank = 3, level = 34, spellID = 8445, source = "trainer", cost = 9000 },
                { rank = 4, level = 40, spellID = 8446, source = "trainer", cost = 13000 },
                { rank = 5, level = 46, spellID = 10205, source = "trainer", cost = 20000 },
                { rank = 6, level = 52, spellID = 10206, source = "trainer", cost = 24000 },
                { rank = 7, level = 58, spellID = 10207, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "slow-fall", name = "Slow Fall", icon = "spell_magic_featherfall", classTrainer = true,
            ranks = {
                { level = 12, spellID = 130, source = "trainer", cost = 600 },
            },
        },
        {
            key = "study-comprehension", name = "Study", icon = "inv_misc_book_08", variant = "Comprehension",
            ranks = {
                { level = 6, spellID = 1302508, source = "trainer" },
            },
        },
        {
            key = "teleport-dalaran", name = "Teleport: Dalaran", icon = "spell_arcane_teleporthalloftheguardian", classTrainer = true, races = { 7, 95, 1 },
            ranks = {
                { level = 50, spellID = 1297659, source = "trainer" },
            },
        },
        {
            key = "teleport-darnassus", name = "Teleport: Darnassus", icon = "spell_arcane_teleportdarnassus", classTrainer = true, races = { 7, 95, 1 },
            ranks = {
                { level = 30, spellID = 3565, source = "trainer", cost = 8000 },
            },
        },
        {
            key = "teleport-ironforge", name = "Teleport: Ironforge", icon = "spell_arcane_teleportironforge", classTrainer = true, races = { 7, 95, 1 },
            ranks = {
                { level = 20, spellID = 3562, source = "trainer", cost = 2000 },
            },
        },
        {
            key = "teleport-orgrimmar", name = "Teleport: Orgrimmar", icon = "spell_arcane_teleportorgrimmar", classTrainer = true, races = { 2, 8, 5 },
            ranks = {
                { level = 20, spellID = 3567, source = "trainer" },
            },
        },
        {
            key = "teleport-stormwind", name = "Teleport: Stormwind", icon = "spell_arcane_teleportstormwind", classTrainer = true, races = { 7, 95, 1 },
            ranks = {
                { level = 20, spellID = 3561, source = "trainer", cost = 2000 },
            },
        },
        {
            key = "teleport-thunder-bluff", name = "Teleport: Thunder Bluff", icon = "spell_arcane_teleportthunderbluff", classTrainer = true, races = { 2, 8, 5 },
            ranks = {
                { level = 30, spellID = 3566, source = "trainer" },
            },
        },
        {
            key = "teleport-undercity", name = "Teleport: Undercity", icon = "spell_arcane_teleportundercity", classTrainer = true, races = { 2, 8, 5 },
            ranks = {
                { level = 20, spellID = 3563, source = "trainer" },
            },
        },
    }
end

R.PALADIN = function()
    return {
        {
            key = "blessing-of-freedom", name = "Blessing of Freedom", icon = "spell_holy_sealofvalor", classTrainer = true,
            ranks = {
                { level = 18, spellID = 1044, source = "trainer", cost = 1600 },
            },
        },
        {
            key = "blessing-of-kings", name = "Blessing of Kings", icon = "spell_magic_magearmor", classTrainer = true,
            ranks = {
                { level = 20, spellID = 20217, source = "trainer", cost = 3100 },
            },
        },
        {
            key = "blessing-of-might", name = "Blessing of Might", icon = "spell_holy_fistofjustice", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 19740, source = "trainer", cost = 100 },
                { rank = 2, level = 12, spellID = 19834, source = "trainer", cost = 800 },
                { rank = 3, level = 22, spellID = 19835, source = "trainer", cost = 3400 },
                { rank = 4, level = 32, spellID = 19836, source = "trainer", cost = 10000 },
                { rank = 5, level = 42, spellID = 19837, source = "trainer", cost = 16000 },
                { rank = 6, level = 52, spellID = 19838, source = "trainer", cost = 24000 },
                { rank = 7, level = 60, spellID = 25291, source = "book" },
            },
        },
        {
            key = "blessing-of-protection", name = "Blessing of Protection", icon = "spell_holy_sealofprotection", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 1022, source = "trainer", cost = 300 },
                { rank = 2, level = 24, spellID = 5599, source = "trainer", cost = 4800 },
                { rank = 3, level = 38, spellID = 10278, source = "trainer", cost = 13000 },
            },
        },
        {
            key = "blessing-of-sacrifice", name = "Blessing of Sacrifice", icon = "spell_holy_sealofsacrifice", classTrainer = true,
            ranks = {
                { rank = 1, level = 46, spellID = 6940, source = "trainer", cost = 21000 },
                { rank = 2, level = 54, spellID = 20729, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "blessing-of-wisdom", name = "Blessing of Wisdom", icon = "spell_holy_sealofwisdom", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 19742, source = "trainer", cost = 1400 },
                { rank = 2, level = 24, spellID = 19850, source = "trainer", cost = 4800 },
                { rank = 3, level = 34, spellID = 19852, source = "trainer", cost = 11000 },
                { rank = 4, level = 44, spellID = 19853, source = "trainer", cost = 17000 },
                { rank = 5, level = 54, spellID = 19854, source = "trainer", cost = 25000 },
                { rank = 6, level = 60, spellID = 25290, source = "book" },
            },
        },
        {
            key = "cleanse", name = "Cleanse", icon = "spell_holy_renew", classTrainer = true,
            ranks = {
                { level = 42, spellID = 4987, source = "trainer", cost = 16000 },
            },
        },
        {
            key = "concentration-aura", name = "Concentration Aura", icon = "spell_holy_mindsooth", classTrainer = true,
            ranks = {
                { level = 22, spellID = 19746, source = "trainer", cost = 3400 },
            },
        },
        {
            key = "consecration", name = "Consecration", icon = "spell_holy_innerfire", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 26573, source = "trainer", cost = 3100 },
                { rank = 2, level = 30, spellID = 20116, source = "trainer", cost = 9000 },
                { rank = 3, level = 40, spellID = 20922, source = "trainer", cost = 15000 },
                { rank = 4, level = 50, spellID = 20923, source = "trainer", cost = 23000 },
                { rank = 5, level = 60, spellID = 20924, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "devotion-aura", name = "Devotion Aura", icon = "spell_holy_devotionaura", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 465, source = "trainer", cost = 10 },
                { rank = 2, level = 10, spellID = 10290, source = "trainer", cost = 300 },
                { rank = 3, level = 20, spellID = 643, source = "trainer", cost = 3100 },
                { rank = 4, level = 30, spellID = 10291, source = "trainer", cost = 9000 },
                { rank = 5, level = 40, spellID = 1032, source = "trainer", cost = 15000 },
                { rank = 6, level = 50, spellID = 10292, source = "trainer", cost = 23000 },
                { rank = 7, level = 60, spellID = 10293, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "divine-favor", name = "Divine Favor", icon = "spell_holy_heal", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 20216, source = "talent" },
            },
        },
        {
            key = "divine-intervention", name = "Divine Intervention", icon = "spell_nature_timestop", classTrainer = true,
            ranks = {
                { level = 30, spellID = 19752, source = "trainer", cost = 9000 },
            },
        },
        {
            key = "divine-protection", name = "Divine Protection", icon = "spell_holy_restoration", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 498, source = "trainer", cost = 100 },
                { rank = 2, level = 18, spellID = 5573, source = "trainer", cost = 1600 },
            },
        },
        {
            key = "divine-shield", name = "Divine Shield", icon = "spell_holy_divineintervention", classTrainer = true,
            ranks = {
                { rank = 1, level = 34, spellID = 642, source = "trainer", cost = 11000 },
                { rank = 2, level = 50, spellID = 1020, source = "trainer", cost = 23000 },
            },
        },
        {
            key = "divine-steed", name = "Divine Steed", icon = "spell_holy_crusaderaura",
            ranks = {
                { level = 45, spellID = 461607, source = "other" },
            },
        },
        {
            key = "exorcism", name = "Exorcism", icon = "spell_holy_excorcism_02", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 879, source = "trainer", cost = 3100 },
                { rank = 2, level = 28, spellID = 5614, source = "trainer", cost = 8000 },
                { rank = 3, level = 36, spellID = 5615, source = "trainer", cost = 12000 },
                { rank = 4, level = 44, spellID = 10312, source = "trainer", cost = 17000 },
                { rank = 5, level = 52, spellID = 10313, source = "trainer", cost = 24000 },
                { rank = 6, level = 60, spellID = 10314, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "fire-resistance-aura", name = "Fire Resistance Aura", icon = "spell_fire_sealoffire", classTrainer = true,
            ranks = {
                { rank = 1, level = 36, spellID = 19891, source = "trainer", cost = 12000 },
                { rank = 2, level = 48, spellID = 19899, source = "trainer", cost = 22000 },
                { rank = 3, level = 60, spellID = 19900, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "flash-of-light", name = "Flash of Light", icon = "spell_holy_flashheal", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 19750, source = "trainer", cost = 3100 },
                { rank = 2, level = 26, spellID = 19939, source = "trainer", cost = 6100 },
                { rank = 3, level = 34, spellID = 19940, source = "trainer", cost = 11000 },
                { rank = 4, level = 42, spellID = 19941, source = "trainer", cost = 16000 },
                { rank = 5, level = 50, spellID = 19942, source = "trainer", cost = 23000 },
                { rank = 6, level = 58, spellID = 19943, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "frost-resistance-aura", name = "Frost Resistance Aura", icon = "spell_frost_wizardmark", classTrainer = true,
            ranks = {
                { rank = 1, level = 32, spellID = 19888, source = "trainer", cost = 10000 },
                { rank = 2, level = 44, spellID = 19897, source = "trainer", cost = 17000 },
                { rank = 3, level = 56, spellID = 19898, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "greater-blessing-of-kings", name = "Greater Blessing of Kings", icon = "spell_magic_greaterblessingofkings", classTrainer = true,
            ranks = {
                { level = 60, spellID = 25898, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "greater-blessing-of-might", name = "Greater Blessing of Might", icon = "spell_holy_greaterblessingofkings", classTrainer = true,
            ranks = {
                { rank = 1, level = 52, spellID = 25782, source = "trainer", cost = 24000 },
                { rank = 2, level = 60, spellID = 25916, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "greater-blessing-of-wisdom", name = "Greater Blessing of Wisdom", icon = "spell_holy_greaterblessingofwisdom", classTrainer = true,
            ranks = {
                { rank = 1, level = 54, spellID = 25894, source = "trainer", cost = 25000 },
                { rank = 2, level = 60, spellID = 25918, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "hammer-of-justice", name = "Hammer of Justice", icon = "spell_holy_sealofmight", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 853, source = "trainer", cost = 100 },
                { rank = 2, level = 24, spellID = 5588, source = "trainer", cost = 4800 },
                { rank = 3, level = 40, spellID = 5589, source = "trainer", cost = 15000 },
                { rank = 4, level = 54, spellID = 10308, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "hammer-of-the-righteous", name = "Hammer of the Righteous", icon = "ability_paladin_hammeroftherighteous", classTrainer = true,
            ranks = {
                { level = 40, spellID = 407632, source = "other" },
            },
        },
        {
            key = "hammer-of-wrath", name = "Hammer of Wrath", icon = "ability_thunderclap", classTrainer = true,
            ranks = {
                { rank = 1, level = 44, spellID = 24275, source = "trainer", cost = 17000 },
                { rank = 2, level = 52, spellID = 24274, source = "trainer", cost = 24000 },
                { rank = 3, level = 60, spellID = 24239, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "holy-light", name = "Holy Light", icon = "spell_holy_holybolt", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 635, source = "levelUp" },
                { rank = 2, level = 6, spellID = 639, source = "trainer", cost = 100 },
                { rank = 3, level = 14, spellID = 647, source = "trainer", cost = 1400 },
                { rank = 4, level = 22, spellID = 1026, source = "trainer", cost = 3400 },
                { rank = 5, level = 30, spellID = 1042, source = "trainer", cost = 9000 },
                { rank = 6, level = 38, spellID = 3472, source = "trainer", cost = 13000 },
                { rank = 7, level = 46, spellID = 10328, source = "trainer", cost = 21000 },
                { rank = 8, level = 54, spellID = 10329, source = "trainer", cost = 25000 },
                { rank = 9, level = 60, spellID = 25292, source = "book" },
            },
        },
        {
            key = "holy-shield", name = "Holy Shield", icon = "spell_holy_blessingofprotection", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 30, spellID = 20925, source = "talent" },
                { rank = 2, level = 40, spellID = 20927, source = "trainer", cost = 15000 },
                { rank = 3, level = 50, spellID = 20928, source = "trainer", cost = 23000 },
                { rank = 4, level = 60, spellID = 1239570, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "holy-shock", name = "Holy Shock", icon = "spell_holy_searinglight", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 30, spellID = 1311606, source = "talent" },
                { rank = 2, level = 40, spellID = 20473, source = "trainer", cost = 15000 },
                { rank = 3, level = 48, spellID = 20929, source = "trainer", cost = 22000 },
                { rank = 4, level = 56, spellID = 20930, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "holy-strike", name = "Holy Strike", icon = "classicon_paladin", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 679, source = "trainer", cost = 100 },
                { rank = 2, level = 12, spellID = 678, source = "trainer", cost = 800 },
                { rank = 3, level = 20, spellID = 1866, source = "trainer", cost = 3100 },
                { rank = 4, level = 28, spellID = 680, source = "trainer", cost = 8000 },
                { rank = 5, level = 36, spellID = 2495, source = "trainer", cost = 12000 },
                { rank = 6, level = 44, spellID = 5569, source = "trainer", cost = 17000 },
                { rank = 7, level = 52, spellID = 10332, source = "trainer", cost = 24000 },
                { rank = 8, level = 60, spellID = 10333, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "holy-wrath", name = "Holy Wrath", icon = "spell_holy_excorcism", classTrainer = true,
            ranks = {
                { rank = 1, level = 50, spellID = 2812, source = "trainer", cost = 23000 },
                { rank = 2, level = 60, spellID = 10318, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "judgement", name = "Judgement", icon = "spell_holy_righteousfury", classTrainer = true,
            ranks = {
                { level = 4, spellID = 20271, source = "trainer", cost = 100 },
            },
        },
        {
            key = "lay-on-hands", name = "Lay on Hands", icon = "spell_holy_layonhands", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 633, source = "trainer", cost = 300 },
                { rank = 2, level = 30, spellID = 2800, source = "trainer", cost = 9000 },
                { rank = 3, level = 50, spellID = 10310, source = "trainer", cost = 23000 },
            },
        },
        {
            key = "light-s-vigil", name = "Light's Vigil", icon = "ability_paladin_judgementofthepure", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 1310911, source = "talent" },
                { rank = 2, level = 50, spellID = 1311590, source = "trainer", cost = 23000 },
                { rank = 3, level = 60, spellID = 1311595, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "oath-of-light", name = "Oath of Light", icon = "spell_holy_greaterblessingoflight", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 1328548, source = "talent" },
            },
        },
        {
            key = "purify", name = "Purify", icon = "spell_holy_purify", classTrainer = true,
            ranks = {
                { level = 8, spellID = 1152, source = "trainer", cost = 100 },
            },
        },
        {
            key = "redemption", name = "Redemption", icon = "spell_holy_resurrection", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 7328, source = "quest" },
                { rank = 2, level = 24, spellID = 10322, source = "trainer", cost = 4800 },
                { rank = 3, level = 36, spellID = 10324, source = "trainer", cost = 12000 },
                { rank = 4, level = 48, spellID = 20772, source = "trainer", cost = 21000 },
                { rank = 5, level = 60, spellID = 20773, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "repentance", name = "Repentance", icon = "spell_holy_prayerofhealing", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 20066, source = "talent" },
            },
        },
        {
            key = "retribution-aura", name = "Retribution Aura", icon = "spell_holy_auraoflight", classTrainer = true,
            ranks = {
                { rank = 1, level = 16, spellID = 7294, source = "trainer", cost = 1500 },
                { rank = 2, level = 26, spellID = 10298, source = "trainer", cost = 6100 },
                { rank = 3, level = 36, spellID = 10299, source = "trainer", cost = 12000 },
                { rank = 4, level = 46, spellID = 10300, source = "trainer", cost = 21000 },
                { rank = 5, level = 56, spellID = 10301, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "righteous-fury", name = "Righteous Fury", icon = "spell_holy_sealoffury", classTrainer = true,
            ranks = {
                { level = 10, spellID = 25780, source = "trainer", cost = 300 },
            },
        },
        {
            key = "seal-of-command", name = "Seal of Command", icon = "ability_warrior_innerrage", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 20, spellID = 20375, source = "talent" },
                { rank = 2, level = 30, spellID = 20915, source = "trainer", cost = 9000 },
                { rank = 3, level = 40, spellID = 20918, source = "trainer", cost = 15000 },
                { rank = 4, level = 50, spellID = 20919, source = "trainer", cost = 23000 },
                { rank = 5, level = 60, spellID = 20920, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "seal-of-fury", name = "Seal of Fury", icon = "spell_holy_retributionaura", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 1311649, source = "trainer", cost = 300 },
                { rank = 2, level = 18, spellID = 1311656, source = "trainer", cost = 1600 },
                { rank = 3, level = 26, spellID = 20163, source = "trainer", cost = 6100 },
                { rank = 4, level = 34, spellID = 20419, source = "trainer", cost = 11000 },
                { rank = 5, level = 42, spellID = 20421, source = "trainer", cost = 16000 },
                { rank = 6, level = 50, spellID = 20422, source = "trainer", cost = 23000 },
                { rank = 7, level = 58, spellID = 20423, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "seal-of-justice", name = "Seal of Justice", icon = "spell_holy_sealofwrath", classTrainer = true,
            ranks = {
                { level = 22, spellID = 20164, source = "trainer", cost = 3400 },
            },
        },
        {
            key = "seal-of-light", name = "Seal of Light", icon = "spell_holy_healingaura", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 20165, source = "trainer", cost = 9000 },
                { rank = 2, level = 40, spellID = 20347, source = "trainer", cost = 15000 },
                { rank = 3, level = 50, spellID = 20348, source = "trainer", cost = 23000 },
                { rank = 4, level = 60, spellID = 20349, source = "trainer", cost = 29000 },
            },
        },
        {
            key = "seal-of-righteousness", name = "Seal of Righteousness", icon = "ability_thunderbolt", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 21084, source = "trainer" },
                { rank = 2, level = 10, spellID = 20287, source = "trainer", cost = 300 },
                { rank = 3, level = 18, spellID = 20288, source = "trainer", cost = 1600 },
                { rank = 4, level = 26, spellID = 20289, source = "trainer", cost = 6100 },
                { rank = 5, level = 34, spellID = 20290, source = "trainer", cost = 11000 },
                { rank = 6, level = 42, spellID = 20291, source = "trainer", cost = 16000 },
                { rank = 7, level = 50, spellID = 20292, source = "trainer", cost = 23000 },
                { rank = 8, level = 58, spellID = 20293, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "seal-of-the-crusader", name = "Seal of the Crusader", icon = "spell_holy_holysmite", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 21082, source = "trainer", cost = 100 },
                { rank = 2, level = 12, spellID = 20162, source = "trainer", cost = 800 },
                { rank = 3, level = 22, spellID = 20305, source = "trainer", cost = 3400 },
                { rank = 4, level = 32, spellID = 20306, source = "trainer", cost = 10000 },
                { rank = 5, level = 42, spellID = 20307, source = "trainer", cost = 16000 },
                { rank = 6, level = 52, spellID = 20308, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "seal-of-wisdom", name = "Seal of Wisdom", icon = "spell_holy_righteousnessaura", classTrainer = true,
            ranks = {
                { rank = 1, level = 38, spellID = 20166, source = "trainer", cost = 13000 },
                { rank = 2, level = 48, spellID = 20356, source = "trainer", cost = 22000 },
                { rank = 3, level = 58, spellID = 20357, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "shadow-resistance-aura", name = "Shadow Resistance Aura", icon = "spell_shadow_sealofkings", classTrainer = true,
            ranks = {
                { rank = 1, level = 28, spellID = 19876, source = "trainer", cost = 8000 },
                { rank = 2, level = 40, spellID = 19895, source = "trainer", cost = 15000 },
                { rank = 3, level = 52, spellID = 19896, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "summon-charger", name = "Summon Charger", icon = "ability_mount_charger",
            ranks = {
                { level = 60, spellID = 23214, source = "quest" },
            },
        },
        {
            key = "summon-warhorse", name = "Summon Warhorse", icon = "spell_nature_swiftness",
            ranks = {
                { level = 40, spellID = 13819, source = "quest" },
            },
        },
        {
            key = "swift-judgement", name = "Swift Judgement", icon = "ability_paladin_judgementred", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 1310994, source = "talent" },
            },
        },
        {
            key = "templar-s-bulwark", name = "Templar's Bulwark", icon = "ability_paladin_shieldofthetemplar", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 1311015, source = "talent" },
            },
        },
        {
            key = "turn-undead", name = "Turn Undead", icon = "spell_holy_turnundead", classTrainer = true,
            ranks = {
                { rank = 1, level = 24, spellID = 2878, source = "trainer", cost = 4800 },
                { rank = 2, level = 38, spellID = 5627, source = "trainer", cost = 13000 },
                { rank = 3, level = 52, spellID = 10326, source = "trainer", cost = 24000 },
            },
        },
    }
end

R.PRIEST = function()
    return {
        {
            key = "abolish-disease", name = "Abolish Disease", icon = "spell_nature_nullifydisease", classTrainer = true,
            ranks = {
                { level = 32, spellID = 552, source = "trainer", cost = 8000 },
            },
        },
        {
            key = "chastise", name = "Chastise", icon = "spell_holy_chastise", classTrainer = true, races = { 3 },
            ranks = {
                { rank = 1, level = 20, spellID = 1277331, source = "trainer" },
                { rank = 2, level = 30, spellID = 1277332, source = "trainer" },
                { rank = 3, level = 40, spellID = 1277333, source = "trainer" },
                { rank = 4, level = 50, spellID = 1277334, source = "trainer" },
                { rank = 5, level = 60, spellID = 1277335, source = "trainer" },
            },
        },
        {
            key = "confounding-flash", name = "Confounding Flash", icon = "ability_paladin_blindinglight2", classTrainer = true, races = { 7 },
            ranks = {
                { level = 10, spellID = 1277455, source = "trainer" },
            },
        },
        {
            key = "contingency-plan", name = "Contingency Plan", icon = "ability_priest_soulwarding", classTrainer = true, races = { 7 },
            ranks = {
                { rank = 1, level = 20, spellID = 1277462, source = "trainer" },
                { rank = 2, level = 30, spellID = 1277634, source = "trainer" },
                { rank = 3, level = 40, spellID = 1277638, source = "trainer" },
                { rank = 4, level = 50, spellID = 1277639, source = "trainer" },
                { rank = 5, level = 60, spellID = 1277640, source = "trainer" },
            },
        },
        {
            key = "cure-disease", name = "Cure Disease", icon = "spell_holy_nullifydisease", classTrainer = true,
            ranks = {
                { level = 14, spellID = 528, source = "trainer", cost = 900 },
            },
        },
        {
            key = "dark-sacrifice", name = "Dark Sacrifice", icon = "spell_holy_powerinfusion_shadow", classTrainer = true, races = { 5 },
            ranks = {
                { rank = 1, level = 20, spellID = 1277324, source = "trainer" },
                { rank = 2, level = 30, spellID = 1277325, source = "trainer" },
                { rank = 3, level = 40, spellID = 1277326, source = "trainer" },
                { rank = 4, level = 50, spellID = 1277327, source = "trainer" },
                { rank = 5, level = 60, spellID = 1277328, source = "trainer" },
            },
        },
        {
            key = "desperate-prayer", name = "Desperate Prayer", icon = "spell_holy_restoration", classTrainer = true, races = { 3 },
            ranks = {
                { rank = 1, level = 10, spellID = 13908, source = "quest" },
                { rank = 2, level = 18, spellID = 19236, source = "trainer" },
                { rank = 3, level = 26, spellID = 19238, source = "trainer" },
                { rank = 4, level = 34, spellID = 19240, source = "trainer" },
                { rank = 5, level = 42, spellID = 19241, source = "trainer" },
                { rank = 6, level = 50, spellID = 19242, source = "trainer" },
                { rank = 7, level = 58, spellID = 19243, source = "trainer" },
            },
        },
        {
            key = "devouring-plague", name = "Devouring Plague", icon = "spell_shadow_devouringplague", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 2944, source = "trainer", cost = 2100 },
                { rank = 2, level = 28, spellID = 19276, source = "trainer", cost = 5300 },
                { rank = 3, level = 36, spellID = 19277, source = "trainer", cost = 10000 },
                { rank = 4, level = 44, spellID = 19278, source = "trainer", cost = 16000 },
                { rank = 5, level = 52, spellID = 19279, source = "trainer", cost = 24000 },
                { rank = 6, level = 60, spellID = 19280, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "dispel-magic", name = "Dispel Magic", icon = "spell_holy_dispelmagic", classTrainer = true,
            ranks = {
                { rank = 1, level = 18, spellID = 527, source = "trainer", cost = 1500 },
                { rank = 2, level = 36, spellID = 988, source = "trainer", cost = 10000 },
            },
        },
        {
            key = "divine-grace", name = "Divine Grace", icon = "ability_priest_savinggrace", classTrainer = true, races = { 1 },
            ranks = {
                { rank = 1, level = 10, spellID = 1277370, source = "trainer" },
                { rank = 2, level = 18, spellID = 1277371, source = "trainer" },
                { rank = 3, level = 26, spellID = 1277372, source = "trainer" },
                { rank = 4, level = 34, spellID = 1277374, source = "trainer" },
                { rank = 5, level = 42, spellID = 1277376, source = "trainer" },
                { rank = 6, level = 50, spellID = 1277377, source = "trainer" },
                { rank = 7, level = 58, spellID = 1277378, source = "trainer" },
            },
        },
        {
            key = "divine-spirit", name = "Divine Spirit", icon = "spell_holy_divinespirit", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 14752, source = "trainer", cost = 5600 },
                { rank = 2, level = 40, spellID = 14818, source = "trainer", cost = 13000 },
                { rank = 3, level = 50, spellID = 14819, source = "trainer", cost = 20000 },
                { rank = 4, level = 60, spellID = 27841, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "elune-s-grace", name = "Elune's Grace", icon = "spell_holy_elunesgrace", classTrainer = true, races = { 4 },
            ranks = {
                { level = 20, spellID = 2651, source = "quest" },
            },
        },
        {
            key = "fade", name = "Fade", icon = "spell_magic_lesserinvisibilty", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 586, source = "trainer", cost = 200 },
                { rank = 2, level = 20, spellID = 9578, source = "trainer", cost = 2100 },
                { rank = 3, level = 30, spellID = 9579, source = "trainer", cost = 5600 },
                { rank = 4, level = 40, spellID = 9592, source = "trainer", cost = 13000 },
                { rank = 5, level = 50, spellID = 10941, source = "trainer", cost = 20000 },
                { rank = 6, level = 60, spellID = 10942, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "fear-ward", name = "Fear Ward", icon = "spell_holy_excorcism", classTrainer = true,
            ranks = {
                { level = 20, spellID = 6346, source = "trainer", cost = 2100 },
            },
        },
        {
            key = "feedback", name = "Feedback", icon = "spell_shadow_ritualofsacrifice", classTrainer = true, races = { 1 },
            ranks = {
                { rank = 1, level = 20, spellID = 13896, source = "quest" },
                { rank = 2, level = 30, spellID = 19271, source = "trainer" },
                { rank = 3, level = 40, spellID = 19273, source = "trainer" },
                { rank = 4, level = 50, spellID = 19274, source = "trainer" },
                { rank = 5, level = 60, spellID = 19275, source = "trainer" },
            },
        },
        {
            key = "flash-heal", name = "Flash Heal", icon = "spell_holy_flashheal", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 2061, source = "trainer", cost = 2100 },
                { rank = 2, level = 26, spellID = 9472, source = "trainer", cost = 5200 },
                { rank = 3, level = 32, spellID = 9473, source = "trainer", cost = 8000 },
                { rank = 4, level = 38, spellID = 9474, source = "trainer", cost = 12000 },
                { rank = 5, level = 44, spellID = 10915, source = "trainer", cost = 16000 },
                { rank = 6, level = 50, spellID = 10916, source = "trainer", cost = 20000 },
                { rank = 7, level = 56, spellID = 10917, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "greater-heal", name = "Greater Heal", icon = "spell_holy_greaterheal", classTrainer = true,
            ranks = {
                { rank = 1, level = 40, spellID = 2060, source = "trainer", cost = 13000 },
                { rank = 2, level = 46, spellID = 10963, source = "trainer", cost = 17000 },
                { rank = 3, level = 52, spellID = 10964, source = "trainer", cost = 24000 },
                { rank = 4, level = 58, spellID = 10965, source = "trainer", cost = 27000 },
                { rank = 5, level = 60, spellID = 25314, source = "book" },
            },
        },
        {
            key = "heal", name = "Heal", icon = "spell_holy_heal02", classTrainer = true,
            ranks = {
                { rank = 1, level = 16, spellID = 2054, source = "trainer", cost = 1400 },
                { rank = 2, level = 22, spellID = 2055, source = "trainer", cost = 3300 },
                { rank = 3, level = 28, spellID = 6063, source = "trainer", cost = 5300 },
                { rank = 4, level = 34, spellID = 6064, source = "trainer", cost = 9000 },
            },
        },
        {
            key = "hex-of-weakness", name = "Hex of Weakness", icon = "spell_shadow_fingerofdeath", classTrainer = true, races = { 8 },
            ranks = {
                { rank = 1, level = 10, spellID = 9035, source = "quest" },
                { rank = 2, level = 20, spellID = 19281, source = "trainer", cost = 3000 },
                { rank = 3, level = 30, spellID = 19282, source = "trainer", cost = 5000 },
                { rank = 4, level = 40, spellID = 19283, source = "trainer", cost = 12000 },
                { rank = 5, level = 50, spellID = 19284, source = "trainer", cost = 18000 },
                { rank = 6, level = 60, spellID = 19285, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "holy-fire", name = "Holy Fire", icon = "spell_holy_searinglight", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 14914, source = "trainer", cost = 2100 },
                { rank = 2, level = 24, spellID = 15262, source = "trainer", cost = 5000 },
                { rank = 3, level = 30, spellID = 15263, source = "trainer", cost = 5600 },
                { rank = 4, level = 36, spellID = 15264, source = "trainer", cost = 10000 },
                { rank = 5, level = 42, spellID = 15265, source = "trainer", cost = 14000 },
                { rank = 6, level = 48, spellID = 15266, source = "trainer", cost = 18000 },
                { rank = 7, level = 54, spellID = 15267, source = "trainer", cost = 25000 },
                { rank = 8, level = 60, spellID = 15261, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "holy-nova", name = "Holy Nova", icon = "spell_holy_holynova", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 20, spellID = 15237, source = "talent" },
                { rank = 2, level = 28, spellID = 15430, source = "trainer", cost = 5300 },
                { rank = 3, level = 36, spellID = 15431, source = "trainer", cost = 10000 },
                { rank = 4, level = 44, spellID = 27799, source = "trainer", cost = 16000 },
                { rank = 5, level = 52, spellID = 27800, source = "trainer", cost = 24000 },
                { rank = 6, level = 60, spellID = 27801, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "inner-fire", name = "Inner Fire", icon = "spell_holy_innerfire", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 588, source = "trainer", cost = 800 },
                { rank = 2, level = 20, spellID = 7128, source = "trainer", cost = 2100 },
                { rank = 3, level = 30, spellID = 602, source = "trainer", cost = 5600 },
                { rank = 4, level = 40, spellID = 1006, source = "trainer", cost = 13000 },
                { rank = 5, level = 50, spellID = 10951, source = "trainer", cost = 20000 },
                { rank = 6, level = 60, spellID = 10952, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "inner-focus", name = "Inner Focus", icon = "spell_frost_windwalkon", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 14751, source = "talent" },
            },
        },
        {
            key = "lesser-heal", name = "Lesser Heal", icon = "spell_holy_lesserheal", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 2050, source = "levelUp" },
                { rank = 2, level = 4, spellID = 2052, source = "trainer", cost = 100 },
                { rank = 3, level = 10, spellID = 2053, source = "trainer", cost = 300 },
            },
        },
        {
            key = "levitate", name = "Levitate", icon = "spell_holy_layonhands", classTrainer = true,
            ranks = {
                { level = 34, spellID = 1706, source = "trainer", cost = 9000 },
            },
        },
        {
            key = "lightwell", name = "Lightwell", icon = "spell_holy_summonlightwell", classTrainer = true,
            ranks = {
                { rank = 1, level = 40, spellID = 724, source = "other" },
                { rank = 2, level = 50, spellID = 27870, source = "other" },
                { rank = 3, level = 60, spellID = 27871, source = "other" },
            },
        },
        {
            key = "mana-burn", name = "Mana Burn", icon = "spell_shadow_manaburn", classTrainer = true,
            ranks = {
                { rank = 1, level = 24, spellID = 8129, source = "trainer", cost = 5000 },
                { rank = 2, level = 32, spellID = 8131, source = "trainer", cost = 8000 },
                { rank = 3, level = 40, spellID = 10874, source = "trainer", cost = 13000 },
                { rank = 4, level = 48, spellID = 10875, source = "trainer", cost = 18000 },
                { rank = 5, level = 56, spellID = 10876, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "mind-blast", name = "Mind Blast", icon = "spell_shadow_unholyfrenzy", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 8092, source = "trainer", cost = 300 },
                { rank = 2, level = 16, spellID = 8102, source = "trainer", cost = 1400 },
                { rank = 3, level = 22, spellID = 8103, source = "trainer", cost = 3300 },
                { rank = 4, level = 28, spellID = 8104, source = "trainer", cost = 5300 },
                { rank = 5, level = 34, spellID = 8105, source = "trainer", cost = 9000 },
                { rank = 6, level = 40, spellID = 8106, source = "trainer", cost = 13000 },
                { rank = 7, level = 46, spellID = 10945, source = "trainer", cost = 17000 },
                { rank = 8, level = 52, spellID = 10946, source = "trainer", cost = 24000 },
                { rank = 9, level = 58, spellID = 10947, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "mind-control", name = "Mind Control", icon = "spell_shadow_shadowworddominate", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 605, source = "trainer", cost = 5600 },
                { rank = 2, level = 44, spellID = 10911, source = "trainer", cost = 16000 },
                { rank = 3, level = 58, spellID = 10912, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "mind-flay", name = "Mind Flay", icon = "spell_shadow_siphonmana", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 20, spellID = 15407, source = "talent" },
                { rank = 2, level = 28, spellID = 17311, source = "trainer", cost = 5300 },
                { rank = 3, level = 36, spellID = 17312, source = "trainer", cost = 10000 },
                { rank = 4, level = 44, spellID = 17313, source = "trainer", cost = 16000 },
                { rank = 5, level = 52, spellID = 17314, source = "trainer", cost = 24000 },
                { rank = 6, level = 60, spellID = 18807, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "mind-soothe", name = "Mind Soothe", icon = "spell_holy_mindsooth", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 453, source = "trainer", cost = 2100 },
                { rank = 2, level = 36, spellID = 8192, source = "trainer", cost = 10000 },
                { rank = 3, level = 52, spellID = 10953, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "mind-vision", name = "Mind Vision", icon = "spell_holy_mindvision", classTrainer = true,
            ranks = {
                { rank = 1, level = 22, spellID = 2096, source = "trainer", cost = 3300 },
                { rank = 2, level = 44, spellID = 10909, source = "trainer", cost = 16000 },
            },
        },
        {
            key = "penance", name = "Penance", icon = "spell_holy_penance", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 30, spellID = 402174, source = "talent" },
                { rank = 2, level = 40, spellID = 1240720, source = "trainer", cost = 13000 },
                { rank = 3, level = 50, spellID = 1240721, source = "trainer", cost = 20000 },
                { rank = 4, level = 60, spellID = 1316995, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "power-infusion", name = "Power Infusion", icon = "spell_holy_powerinfusion", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 10060, source = "talent" },
            },
        },
        {
            key = "power-word-fortitude", name = "Power Word: Fortitude", icon = "spell_holy_wordfortitude", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 1243, source = "trainer", cost = 10 },
                { rank = 2, level = 12, spellID = 1244, source = "trainer", cost = 800 },
                { rank = 3, level = 24, spellID = 1245, source = "trainer", cost = 5000 },
                { rank = 4, level = 36, spellID = 2791, source = "trainer", cost = 10000 },
                { rank = 5, level = 48, spellID = 10937, source = "trainer", cost = 18000 },
                { rank = 6, level = 60, spellID = 10938, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "power-word-shield", name = "Power Word: Shield", icon = "spell_holy_powerwordshield", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 17, source = "trainer", cost = 100 },
                { rank = 2, level = 12, spellID = 592, source = "trainer", cost = 800 },
                { rank = 3, level = 18, spellID = 600, source = "trainer", cost = 1500 },
                { rank = 4, level = 24, spellID = 3747, source = "trainer", cost = 5000 },
                { rank = 5, level = 30, spellID = 6065, source = "trainer", cost = 5600 },
                { rank = 6, level = 36, spellID = 6066, source = "trainer", cost = 10000 },
                { rank = 7, level = 42, spellID = 10898, source = "trainer", cost = 14000 },
                { rank = 8, level = 48, spellID = 10899, source = "trainer", cost = 18000 },
                { rank = 9, level = 54, spellID = 10900, source = "trainer", cost = 25000 },
                { rank = 10, level = 60, spellID = 10901, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "prayer-of-fortitude", name = "Prayer of Fortitude", icon = "spell_holy_prayeroffortitude", classTrainer = true,
            ranks = {
                { rank = 1, level = 48, spellID = 21562, source = "book" },
                { rank = 2, level = 60, spellID = 21564, source = "book" },
            },
        },
        {
            key = "prayer-of-healing", name = "Prayer of Healing", icon = "spell_holy_prayerofhealing02", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 596, source = "trainer", cost = 5600 },
                { rank = 2, level = 40, spellID = 996, source = "trainer", cost = 13000 },
                { rank = 3, level = 50, spellID = 10960, source = "trainer", cost = 20000 },
                { rank = 4, level = 60, spellID = 10961, source = "trainer", cost = 28000 },
                { rank = 5, level = 60, spellID = 25316, source = "book" },
            },
        },
        {
            key = "prayer-of-mending", name = "Prayer of Mending", icon = "spell_holy_prayerofmendingtga", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 401859, source = "talent" },
                { rank = 2, level = 50, spellID = 1240826, source = "trainer", cost = 20000 },
                { rank = 3, level = 60, spellID = 1240827, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "prayer-of-shadow-protection", name = "Prayer of Shadow Protection", icon = "spell_holy_prayerofshadowprotection", classTrainer = true,
            ranks = {
                { level = 56, spellID = 27683, source = "book" },
            },
        },
        {
            key = "prayer-of-spirit", name = "Prayer of Spirit", icon = "spell_holy_prayerofspirit", classTrainer = true,
            ranks = {
                { rank = 1, level = 60, spellID = 27681, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "psychic-scream", name = "Psychic Scream", icon = "spell_shadow_psychicscream", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 8122, source = "trainer", cost = 900 },
                { rank = 2, level = 28, spellID = 8124, source = "trainer", cost = 5300 },
                { rank = 3, level = 42, spellID = 10888, source = "trainer", cost = 14000 },
                { rank = 4, level = 56, spellID = 10890, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "renew", name = "Renew", icon = "spell_holy_renew", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 139, source = "trainer", cost = 200 },
                { rank = 2, level = 14, spellID = 6074, source = "trainer", cost = 900 },
                { rank = 3, level = 20, spellID = 6075, source = "trainer", cost = 2100 },
                { rank = 4, level = 26, spellID = 6076, source = "trainer", cost = 5200 },
                { rank = 5, level = 32, spellID = 6077, source = "trainer", cost = 8000 },
                { rank = 6, level = 38, spellID = 6078, source = "trainer", cost = 12000 },
                { rank = 7, level = 44, spellID = 10927, source = "trainer", cost = 16000 },
                { rank = 8, level = 50, spellID = 10928, source = "trainer", cost = 20000 },
                { rank = 9, level = 56, spellID = 10929, source = "trainer", cost = 26000 },
                { rank = 10, level = 60, spellID = 25315, source = "book" },
            },
        },
        {
            key = "resurrection", name = "Resurrection", icon = "spell_holy_resurrection", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 2006, source = "trainer", cost = 300 },
                { rank = 2, level = 22, spellID = 2010, source = "trainer", cost = 3300 },
                { rank = 3, level = 34, spellID = 10880, source = "trainer", cost = 9000 },
                { rank = 4, level = 46, spellID = 10881, source = "trainer", cost = 17000 },
                { rank = 5, level = 58, spellID = 20770, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "shackle-undead", name = "Shackle Undead", icon = "spell_nature_slow", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 9484, source = "trainer", cost = 2100 },
                { rank = 2, level = 40, spellID = 9485, source = "trainer", cost = 13000 },
                { rank = 3, level = 60, spellID = 10955, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "shadow-protection", name = "Shadow Protection", icon = "spell_shadow_antishadow", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 976, source = "trainer", cost = 5600 },
                { rank = 2, level = 42, spellID = 10957, source = "trainer", cost = 14000 },
                { rank = 3, level = 56, spellID = 10958, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "shadow-word-death", name = "Shadow Word: Death", icon = "spell_shadow_demonicfortitude", classTrainer = true,
            ranks = {
                { rank = 1, level = 32, spellID = 1309595, source = "trainer", cost = 8000 },
                { rank = 2, level = 40, spellID = 1309633, source = "trainer", cost = 13000 },
                { rank = 3, level = 48, spellID = 1309635, source = "trainer", cost = 18000 },
                { rank = 4, level = 56, spellID = 1309636, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "shadow-word-pain", name = "Shadow Word: Pain", icon = "spell_shadow_shadowwordpain", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 589, source = "trainer", cost = 100 },
                { rank = 2, level = 10, spellID = 594, source = "trainer", cost = 300 },
                { rank = 3, level = 18, spellID = 970, source = "trainer", cost = 1500 },
                { rank = 4, level = 26, spellID = 992, source = "trainer", cost = 5200 },
                { rank = 5, level = 34, spellID = 2767, source = "trainer", cost = 9000 },
                { rank = 6, level = 42, spellID = 10892, source = "trainer", cost = 14000 },
                { rank = 7, level = 50, spellID = 10893, source = "trainer", cost = 20000 },
                { rank = 8, level = 58, spellID = 10894, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "shadowform", name = "Shadowform", icon = "spell_shadow_shadowform", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 15473, source = "talent" },
            },
        },
        {
            key = "shadowguard", name = "Shadowguard", icon = "spell_nature_lightningshield", classTrainer = true, races = { 8 },
            ranks = {
                { rank = 1, level = 20, spellID = 18137, source = "quest" },
                { rank = 2, level = 28, spellID = 19308, source = "trainer", cost = 5000 },
                { rank = 3, level = 36, spellID = 19309, source = "trainer", cost = 9000 },
                { rank = 4, level = 44, spellID = 19310, source = "trainer", cost = 14000 },
                { rank = 5, level = 52, spellID = 19311, source = "trainer", cost = 22000 },
                { rank = 6, level = 60, spellID = 19312, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "silence", name = "Silence", icon = "spell_shadow_impphaseshift", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 15487, source = "talent" },
            },
        },
        {
            key = "smite", name = "Smite", icon = "spell_holy_holysmite", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 585, source = "levelUp" },
                { rank = 2, level = 6, spellID = 591, source = "trainer", cost = 100 },
                { rank = 3, level = 14, spellID = 598, source = "trainer", cost = 900 },
                { rank = 4, level = 22, spellID = 984, source = "trainer", cost = 3300 },
                { rank = 5, level = 30, spellID = 1004, source = "trainer", cost = 5600 },
                { rank = 6, level = 38, spellID = 6060, source = "trainer", cost = 12000 },
                { rank = 7, level = 46, spellID = 10933, source = "trainer", cost = 17000 },
                { rank = 8, level = 54, spellID = 10934, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "starshards", name = "Starshards", icon = "spell_arcane_starfire", classTrainer = true, races = { 4 },
            ranks = {
                { rank = 1, level = 10, spellID = 10797, source = "quest" },
                { rank = 2, level = 18, spellID = 19296, source = "trainer" },
                { rank = 3, level = 26, spellID = 19299, source = "trainer" },
                { rank = 4, level = 34, spellID = 19302, source = "trainer" },
                { rank = 5, level = 42, spellID = 19303, source = "trainer" },
                { rank = 6, level = 50, spellID = 19304, source = "trainer" },
                { rank = 7, level = 58, spellID = 19305, source = "trainer" },
            },
        },
        {
            key = "touch-of-weakness", name = "Touch of Weakness", icon = "spell_shadow_deadofnight", classTrainer = true, races = { 5 },
            ranks = {
                { rank = 1, level = 10, spellID = 2652, source = "quest" },
                { rank = 2, level = 20, spellID = 19261, source = "trainer" },
                { rank = 3, level = 30, spellID = 19262, source = "trainer" },
                { rank = 4, level = 40, spellID = 19264, source = "trainer" },
                { rank = 5, level = 50, spellID = 19265, source = "trainer" },
                { rank = 6, level = 60, spellID = 19266, source = "trainer" },
            },
        },
        {
            key = "vampiric-embrace", name = "Vampiric Embrace", icon = "spell_shadow_unsummonbuilding", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 15286, source = "talent" },
            },
        },
    }
end

R.ROGUE = function()
    return {
        {
            key = "adrenaline-rush", name = "Adrenaline Rush", icon = "spell_shadow_shadowworddominate", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 13750, source = "talent" },
            },
        },
        {
            key = "ambush", name = "Ambush", icon = "ability_rogue_ambush", classTrainer = true,
            ranks = {
                { rank = 1, level = 18, spellID = 8676, source = "trainer", cost = 1600 },
                { rank = 2, level = 26, spellID = 8724, source = "trainer", cost = 7000 },
                { rank = 3, level = 34, spellID = 8725, source = "trainer", cost = 14000 },
                { rank = 4, level = 42, spellID = 11267, source = "trainer", cost = 22000 },
                { rank = 5, level = 50, spellID = 11268, source = "trainer", cost = 44000 },
                { rank = 6, level = 58, spellID = 11269, source = "trainer", cost = 50000 },
            },
        },
        {
            key = "backstab", name = "Backstab", icon = "ability_backstab", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 53, source = "trainer", cost = 100 },
                { rank = 2, level = 12, spellID = 2589, source = "trainer", cost = 900 },
                { rank = 3, level = 20, spellID = 2590, source = "trainer", cost = 4300 },
                { rank = 4, level = 28, spellID = 2591, source = "trainer", cost = 8000 },
                { rank = 5, level = 36, spellID = 8721, source = "trainer", cost = 15000 },
                { rank = 6, level = 44, spellID = 11279, source = "trainer", cost = 23000 },
                { rank = 7, level = 52, spellID = 11280, source = "trainer", cost = 45000 },
                { rank = 8, level = 60, spellID = 11281, source = "trainer", cost = 51000 },
                { rank = 9, level = 60, spellID = 25300, source = "book" },
            },
        },
        {
            key = "blade-flurry", name = "Blade Flurry", icon = "ability_warrior_punishingblow", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 13877, source = "talent" },
            },
        },
        {
            key = "blind", name = "Blind", icon = "spell_shadow_mindsteal", classTrainer = true,
            ranks = {
                { level = 34, spellID = 2094, source = "trainer", cost = 14000 },
            },
        },
        {
            key = "blinding-powder", name = "Blinding Powder", icon = "inv_misc_ammo_gunpowder_02",
            ranks = {
                { level = 34, spellID = 6510, source = "trainer", cost = 14000 },
            },
        },
        {
            key = "cheap-shot", name = "Cheap Shot", icon = "ability_cheapshot", classTrainer = true,
            ranks = {
                { level = 26, spellID = 1833, source = "trainer", cost = 7000 },
            },
        },
        {
            key = "cold-blood", name = "Cold Blood", icon = "spell_ice_lament", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 14177, source = "talent" },
            },
        },
        {
            key = "crippling-poison", name = "Crippling Poison", icon = "ability_poisonsting",
            ranks = {
                { rank = 1, level = 20, spellID = 3420, source = "trainer", cost = 4300 },
                { rank = 2, level = 50, spellID = 3421, source = "trainer", cost = 44000, name = "Crippling Poison II" },
            },
        },
        {
            key = "deadly-poison", name = "Deadly Poison", icon = "ability_rogue_dualweild",
            ranks = {
                { rank = 1, level = 30, spellID = 2835, source = "trainer", cost = 9000 },
                { rank = 2, level = 38, spellID = 2837, source = "trainer", cost = 16000, name = "Deadly Poison II" },
                { rank = 3, level = 46, spellID = 11357, source = "trainer", cost = 25000, name = "Deadly Poison III" },
                { rank = 4, level = 54, spellID = 11358, source = "trainer", cost = 46000, name = "Deadly Poison IV" },
                { rank = 5, level = 60, spellID = 25347, source = "book", name = "Deadly Poison V" },
            },
        },
        {
            key = "death-mark", name = "Death Mark", icon = "ability_creature_cursed_02", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 1316709, source = "talent" },
                { rank = 2, level = 48, spellID = 1325756, source = "trainer", cost = 43000 },
                { rank = 3, level = 56, spellID = 1325757, source = "trainer", cost = 48000 },
                { rank = 4, level = 60, spellID = 1325758, source = "trainer", cost = 51000 },
            },
        },
        {
            key = "detect-traps", name = "Detect Traps", icon = "ability_spy", classTrainer = true,
            ranks = {
                { level = 24, spellID = 2836, source = "trainer", cost = 6000 },
            },
        },
        {
            key = "disarm-trap", name = "Disarm Trap", icon = "spell_shadow_grimward", classTrainer = true,
            ranks = {
                { level = 30, spellID = 1842, source = "trainer", cost = 9000 },
            },
        },
        {
            key = "distract", name = "Distract", icon = "ability_rogue_distract", classTrainer = true,
            ranks = {
                { level = 22, spellID = 1725, source = "trainer", cost = 4500 },
            },
        },
        {
            key = "evasion", name = "Evasion", icon = "spell_shadow_shadowward", classTrainer = true,
            ranks = {
                { level = 8, spellID = 5277, source = "trainer" },
            },
        },
        {
            key = "eviscerate", name = "Eviscerate", icon = "ability_rogue_eviscerate", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 2098, source = "levelUp" },
                { rank = 2, level = 8, spellID = 6760, source = "trainer" },
                { rank = 3, level = 16, spellID = 6761, source = "trainer", cost = 1500 },
                { rank = 4, level = 24, spellID = 6762, source = "trainer", cost = 6000 },
                { rank = 5, level = 32, spellID = 8623, source = "trainer", cost = 13000 },
                { rank = 6, level = 40, spellID = 8624, source = "trainer", cost = 19000 },
                { rank = 7, level = 48, spellID = 11299, source = "trainer", cost = 43000 },
                { rank = 8, level = 56, spellID = 11300, source = "trainer", cost = 48000 },
                { rank = 9, level = 60, spellID = 31016, source = "book" },
            },
        },
        {
            key = "expose-armor", name = "Expose Armor", icon = "ability_warrior_riposte", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 8647, source = "trainer", cost = 1100 },
                { rank = 2, level = 26, spellID = 8649, source = "trainer", cost = 7000 },
                { rank = 3, level = 36, spellID = 8650, source = "trainer", cost = 15000 },
                { rank = 4, level = 46, spellID = 11197, source = "trainer", cost = 25000 },
                { rank = 5, level = 56, spellID = 11198, source = "trainer", cost = 48000 },
            },
        },
        {
            key = "feint", name = "Feint", icon = "ability_rogue_feint", classTrainer = true,
            ranks = {
                { rank = 1, level = 16, spellID = 1966, source = "trainer", cost = 1500 },
                { rank = 2, level = 28, spellID = 6768, source = "trainer", cost = 8000 },
                { rank = 3, level = 40, spellID = 8637, source = "trainer", cost = 19000 },
                { rank = 4, level = 52, spellID = 11303, source = "trainer", cost = 45000 },
                { rank = 5, level = 60, spellID = 25302, source = "book" },
            },
        },
        {
            key = "garrote", name = "Garrote", icon = "ability_rogue_garrote", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 703, source = "trainer", cost = 1100 },
                { rank = 2, level = 22, spellID = 8631, source = "trainer", cost = 4500 },
                { rank = 3, level = 30, spellID = 8632, source = "trainer", cost = 9000 },
                { rank = 4, level = 38, spellID = 8633, source = "trainer", cost = 16000 },
                { rank = 5, level = 46, spellID = 11289, source = "trainer", cost = 25000 },
                { rank = 6, level = 54, spellID = 11290, source = "trainer", cost = 46000 },
            },
        },
        {
            key = "ghostly-strike", name = "Ghostly Strike", icon = "spell_shadow_curse", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 14278, source = "talent" },
            },
        },
        {
            key = "gouge", name = "Gouge", icon = "ability_gouge", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 1776, source = "trainer", cost = 100 },
                { rank = 2, level = 18, spellID = 1777, source = "trainer", cost = 1600 },
                { rank = 3, level = 32, spellID = 8629, source = "trainer", cost = 13000 },
                { rank = 4, level = 46, spellID = 11285, source = "trainer", cost = 25000 },
                { rank = 5, level = 60, spellID = 11286, source = "trainer", cost = 51000 },
            },
        },
        {
            key = "hemorrhage", name = "Hemorrhage", icon = "spell_shadow_lifedrain", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 16511, source = "talent" },
            },
        },
        {
            key = "instant-poison", name = "Instant Poison", icon = "ability_poisons",
            ranks = {
                { rank = 1, level = 20, spellID = 8681, source = "other" },
                { rank = 2, level = 28, spellID = 8687, source = "trainer", cost = 8000, name = "Instant Poison II" },
                { rank = 3, level = 36, spellID = 8691, source = "trainer", cost = 15000, name = "Instant Poison III" },
                { rank = 4, level = 44, spellID = 11341, source = "trainer", cost = 23000, name = "Instant Poison IV" },
                { rank = 5, level = 52, spellID = 11342, source = "trainer", cost = 45000, name = "Instant Poison V" },
                { rank = 6, level = 60, spellID = 11343, source = "trainer", cost = 51000, name = "Instant Poison VI" },
            },
        },
        {
            key = "kick", name = "Kick", icon = "ability_kick", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 1766, source = "trainer", cost = 900 },
                { rank = 2, level = 26, spellID = 1767, source = "trainer", cost = 7000 },
                { rank = 3, level = 42, spellID = 1768, source = "trainer", cost = 22000 },
                { rank = 4, level = 58, spellID = 1769, source = "trainer", cost = 50000 },
            },
        },
        {
            key = "kidney-shot", name = "Kidney Shot", icon = "ability_rogue_kidneyshot", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 408, source = "trainer", cost = 9000 },
                { rank = 2, level = 50, spellID = 8643, source = "trainer", cost = 44000 },
            },
        },
        {
            key = "mind-numbing-poison", name = "Mind-numbing Poison", icon = "spell_nature_nullifydisease",
            ranks = {
                { rank = 1, level = 24, spellID = 5763, source = "trainer", cost = 6000 },
                { rank = 2, level = 38, spellID = 8694, source = "trainer", cost = 16000, name = "Mind-numbing Poison II" },
                { rank = 3, level = 52, spellID = 11400, source = "trainer", cost = 45000, name = "Mind-numbing Poison III" },
            },
        },
        {
            key = "mutilate", name = "Mutilate", icon = "ability_rogue_deadlybrew", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 399956, source = "talent" },
                { rank = 2, level = 50, spellID = 1241582, source = "trainer", cost = 44000 },
                { rank = 3, level = 60, spellID = 1241584, source = "trainer", cost = 51000 },
            },
        },
        {
            key = "pick-lock", name = "Pick Lock", icon = "spell_nature_moonkey",
            ranks = {
                { level = 16, spellID = 1804, source = "trainer", cost = 1500 },
            },
        },
        {
            key = "pick-pocket", name = "Pick Pocket", icon = "inv_misc_bag_11", classTrainer = true,
            ranks = {
                { level = 4, spellID = 921, source = "trainer", cost = 100 },
            },
        },
        {
            key = "poised", name = "Poised", icon = "ability_rogue_fleetfooted", classTrainer = true,
            ranks = {
                { level = 18, spellID = 1328825, source = "trainer", cost = 2200 },
            },
        },
        {
            key = "poisons", name = "Poisons", icon = "trade_brewpoison",
            ranks = {
                { level = 20, spellID = 2842, source = "quest" },
            },
        },
        {
            key = "premeditation", name = "Premeditation", icon = "spell_shadow_possession", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 14183, source = "talent" },
            },
        },
        {
            key = "preparation", name = "Preparation", icon = "spell_shadow_antishadow", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 14185, source = "talent" },
            },
        },
        {
            key = "riposte", name = "Riposte", icon = "ability_warrior_challange", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 14251, source = "talent" },
            },
        },
        {
            key = "rupture", name = "Rupture", icon = "ability_rogue_rupture", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 1943, source = "trainer", cost = 4300 },
                { rank = 2, level = 28, spellID = 8639, source = "trainer", cost = 8000 },
                { rank = 3, level = 36, spellID = 8640, source = "trainer", cost = 15000 },
                { rank = 4, level = 44, spellID = 11273, source = "trainer", cost = 23000 },
                { rank = 5, level = 52, spellID = 11274, source = "trainer", cost = 45000 },
                { rank = 6, level = 60, spellID = 11275, source = "trainer", cost = 51000 },
            },
        },
        {
            key = "safe-fall", name = "Safe Fall", icon = "inv_feather_01", classTrainer = true,
            ranks = {
                { level = 40, spellID = 1860, source = "trainer", cost = 19000 },
            },
        },
        {
            key = "sap", name = "Sap", icon = "ability_sap", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 6770, source = "trainer" },
                { rank = 2, level = 28, spellID = 2070, source = "trainer", cost = 8000 },
                { rank = 3, level = 48, spellID = 11297, source = "trainer", cost = 43000 },
            },
        },
        {
            key = "shank", name = "Shank", icon = "ability_theblackarrow", classTrainer = true,
            ranks = {
                { rank = 1, level = 24, spellID = 1329283, source = "trainer", cost = 6000 },
                { rank = 2, level = 44, spellID = 1329549, source = "trainer", cost = 23000 },
            },
        },
        {
            key = "sinister-strike", name = "Sinister Strike", icon = "spell_shadow_ritualofsacrifice", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 1752, source = "levelUp" },
                { rank = 2, level = 6, spellID = 1757, source = "trainer", cost = 100 },
                { rank = 3, level = 14, spellID = 1758, source = "trainer", cost = 1100 },
                { rank = 4, level = 22, spellID = 1759, source = "trainer", cost = 4500 },
                { rank = 5, level = 30, spellID = 1760, source = "trainer", cost = 9000 },
                { rank = 6, level = 38, spellID = 8621, source = "trainer", cost = 16000 },
                { rank = 7, level = 46, spellID = 11293, source = "trainer", cost = 25000 },
                { rank = 8, level = 54, spellID = 11294, source = "trainer", cost = 46000 },
            },
        },
        {
            key = "slice-and-dice", name = "Slice and Dice", icon = "ability_rogue_slicedice", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 5171, source = "trainer" },
                { rank = 2, level = 42, spellID = 6774, source = "trainer", cost = 22000 },
            },
        },
        {
            key = "sprint", name = "Sprint", icon = "ability_rogue_sprint", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 2983, source = "trainer" },
                { rank = 2, level = 34, spellID = 8696, source = "trainer", cost = 14000 },
                { rank = 3, level = 58, spellID = 11305, source = "trainer", cost = 50000 },
            },
        },
        {
            key = "stealth", name = "Stealth", icon = "ability_stealth", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 1784, source = "trainer", cost = 10 },
                { rank = 2, level = 20, spellID = 1785, source = "trainer", cost = 4300 },
                { rank = 3, level = 40, spellID = 1786, source = "trainer", cost = 19000 },
                { rank = 4, level = 60, spellID = 1787, source = "trainer", cost = 51000 },
            },
        },
        {
            key = "vanish", name = "Vanish", icon = "ability_vanish", classTrainer = true,
            ranks = {
                { rank = 1, level = 22, spellID = 1856, source = "trainer", cost = 4500 },
                { rank = 2, level = 42, spellID = 1857, source = "trainer", cost = 22000 },
            },
        },
        {
            key = "wound-poison", name = "Wound Poison", icon = "inv_misc_herb_16",
            ranks = {
                { rank = 1, level = 32, spellID = 13220, source = "trainer", cost = 13000 },
                { rank = 2, level = 40, spellID = 13228, source = "trainer", cost = 19000, name = "Wound Poison II" },
                { rank = 3, level = 48, spellID = 13229, source = "trainer", cost = 43000, name = "Wound Poison III" },
                { rank = 4, level = 56, spellID = 13230, source = "trainer", cost = 48000, name = "Wound Poison IV" },
            },
        },
    }
end

R.SHAMAN = function()
    return {
        {
            key = "ancestral-spirit", name = "Ancestral Spirit", icon = "spell_nature_regenerate", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 2008, source = "trainer", cost = 700 },
                { rank = 2, level = 24, spellID = 20609, source = "trainer", cost = 3400 },
                { rank = 3, level = 36, spellID = 20610, source = "trainer", cost = 9000 },
                { rank = 4, level = 48, spellID = 20776, source = "trainer", cost = 21000 },
                { rank = 5, level = 60, spellID = 20777, source = "trainer", cost = 33000 },
            },
        },
        {
            key = "astral-recall", name = "Astral Recall", icon = "spell_nature_astralrecal", classTrainer = true,
            ranks = {
                { level = 30, spellID = 556, source = "trainer", cost = 5700 },
            },
        },
        {
            key = "call-of-the-ancestors", name = "Call of the Ancestors", icon = "spell_shaman_dropall_02", classTrainer = true,
            ranks = {
                { level = 30, spellID = 66843, source = "trainer", cost = 5700 },
            },
        },
        {
            key = "call-of-the-elements", name = "Call of the Elements", icon = "spell_shaman_dropall_01", classTrainer = true,
            ranks = {
                { level = 20, spellID = 66842, source = "trainer", cost = 2300 },
            },
        },
        {
            key = "call-of-the-spirits", name = "Call of the Spirits", icon = "spell_shaman_dropall_03", classTrainer = true,
            ranks = {
                { level = 40, spellID = 66844, source = "trainer", cost = 12000 },
            },
        },
        {
            key = "chain-heal", name = "Chain Heal", icon = "spell_nature_healingwavegreater", classTrainer = true,
            ranks = {
                { rank = 1, level = 40, spellID = 1064, source = "trainer", cost = 12000 },
                { rank = 2, level = 46, spellID = 10622, source = "trainer", cost = 20000 },
                { rank = 3, level = 54, spellID = 10623, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "chain-lightning", name = "Chain Lightning", icon = "spell_nature_chainlightning", classTrainer = true,
            ranks = {
                { rank = 1, level = 32, spellID = 421, source = "trainer", cost = 7000 },
                { rank = 2, level = 40, spellID = 930, source = "trainer", cost = 12000 },
                { rank = 3, level = 48, spellID = 2860, source = "trainer", cost = 21000 },
                { rank = 4, level = 56, spellID = 10605, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "cure-disease", name = "Cure Disease", icon = "spell_nature_removedisease", classTrainer = true,
            ranks = {
                { level = 22, spellID = 2870, source = "trainer", cost = 3300 },
            },
        },
        {
            key = "cure-poison", name = "Cure Poison", icon = "spell_nature_nullifypoison", classTrainer = true,
            ranks = {
                { level = 16, spellID = 526, source = "trainer", cost = 1100 },
            },
        },
        {
            key = "disease-cleansing-totem", name = "Disease Cleansing Totem", icon = "spell_nature_diseasecleansingtotem", classTrainer = true,
            ranks = {
                { level = 38, spellID = 8170, source = "trainer", cost = 10000 },
            },
        },
        {
            key = "earth-shock", name = "Earth Shock", icon = "spell_nature_earthshock", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 8042, source = "trainer", cost = 100 },
                { rank = 2, level = 8, spellID = 8044, source = "trainer", cost = 100 },
                { rank = 3, level = 14, spellID = 8045, source = "trainer", cost = 900 },
                { rank = 4, level = 24, spellID = 8046, source = "trainer", cost = 3400 },
                { rank = 5, level = 36, spellID = 10412, source = "trainer", cost = 9000 },
                { rank = 6, level = 48, spellID = 10413, source = "trainer", cost = 21000 },
                { rank = 7, level = 60, spellID = 10414, source = "trainer", cost = 33000 },
            },
        },
        {
            key = "earthbind-totem", name = "Earthbind Totem", icon = "spell_nature_strengthofearthtotem02", classTrainer = true,
            ranks = {
                { level = 6, spellID = 2484, source = "trainer", cost = 100 },
            },
        },
        {
            key = "far-sight", name = "Far Sight", icon = "spell_nature_farsight", classTrainer = true,
            ranks = {
                { level = 26, spellID = 6196, source = "trainer", cost = 4300 },
            },
        },
        {
            key = "fire-nova", name = "Fire Nova", icon = "spell_fire_sealoffire", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 408341, source = "trainer", cost = 700 },
                { rank = 2, level = 22, spellID = 408342, source = "trainer", cost = 3300 },
                { rank = 3, level = 32, spellID = 408343, source = "trainer", cost = 7000 },
                { rank = 4, level = 42, spellID = 408344, source = "trainer", cost = 18000 },
                { rank = 5, level = 52, spellID = 408345, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "fire-resistance-totem", name = "Fire Resistance Totem", icon = "spell_fireresistancetotem_01", classTrainer = true,
            ranks = {
                { rank = 1, level = 28, spellID = 8184, source = "trainer", cost = 5000 },
                { rank = 2, level = 42, spellID = 10537, source = "trainer", cost = 18000 },
                { rank = 3, level = 58, spellID = 10538, source = "trainer", cost = 32000 },
            },
        },
        {
            key = "flame-shock", name = "Flame Shock", icon = "spell_fire_flameshock", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 8050, source = "trainer", cost = 400 },
                { rank = 2, level = 18, spellID = 8052, source = "trainer", cost = 1200 },
                { rank = 3, level = 28, spellID = 8053, source = "trainer", cost = 5000 },
                { rank = 4, level = 40, spellID = 10447, source = "trainer", cost = 12000 },
                { rank = 5, level = 52, spellID = 10448, source = "trainer", cost = 26000 },
                { rank = 6, level = 60, spellID = 29228, source = "book" },
            },
        },
        {
            key = "flametongue-totem", name = "Flametongue Totem", icon = "spell_nature_guardianward", classTrainer = true,
            ranks = {
                { rank = 1, level = 28, spellID = 8227, source = "trainer", cost = 5000 },
                { rank = 2, level = 38, spellID = 8249, source = "trainer", cost = 10000 },
                { rank = 3, level = 48, spellID = 10526, source = "trainer", cost = 21000 },
                { rank = 4, level = 58, spellID = 16387, source = "trainer", cost = 32000 },
            },
        },
        {
            key = "flametongue-weapon", name = "Flametongue Weapon", icon = "spell_fire_flametounge", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 8024, source = "trainer", cost = 400 },
                { rank = 2, level = 18, spellID = 8027, source = "trainer", cost = 1200 },
                { rank = 3, level = 26, spellID = 8030, source = "trainer", cost = 4300 },
                { rank = 4, level = 36, spellID = 16339, source = "trainer", cost = 9000 },
                { rank = 5, level = 46, spellID = 16341, source = "trainer", cost = 20000 },
                { rank = 6, level = 56, spellID = 16342, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "frost-resistance-totem", name = "Frost Resistance Totem", icon = "spell_frostresistancetotem_01", classTrainer = true,
            ranks = {
                { rank = 1, level = 24, spellID = 8181, source = "trainer", cost = 3400 },
                { rank = 2, level = 38, spellID = 10478, source = "trainer", cost = 10000 },
                { rank = 3, level = 54, spellID = 10479, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "frost-shock", name = "Frost Shock", icon = "spell_frost_frostshock", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 8056, source = "trainer", cost = 2300 },
                { rank = 2, level = 34, spellID = 8058, source = "trainer", cost = 8000 },
                { rank = 3, level = 46, spellID = 10472, source = "trainer", cost = 20000 },
                { rank = 4, level = 58, spellID = 10473, source = "trainer", cost = 32000 },
            },
        },
        {
            key = "frostbrand-weapon", name = "Frostbrand Weapon", icon = "spell_frost_frostbrand", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 8033, source = "trainer", cost = 2300 },
                { rank = 2, level = 28, spellID = 8038, source = "trainer", cost = 5000 },
                { rank = 3, level = 38, spellID = 10456, source = "trainer", cost = 10000 },
                { rank = 4, level = 48, spellID = 16355, source = "trainer", cost = 21000 },
                { rank = 5, level = 58, spellID = 16356, source = "trainer", cost = 32000 },
            },
        },
        {
            key = "ghost-wolf", name = "Ghost Wolf", icon = "spell_nature_spiritwolf", classTrainer = true,
            ranks = {
                { level = 20, spellID = 2645, source = "trainer", cost = 2300 },
            },
        },
        {
            key = "grace-of-air-totem", name = "Grace of Air Totem", icon = "spell_nature_invisibilitytotem", classTrainer = true,
            ranks = {
                { rank = 1, level = 42, spellID = 8835, source = "trainer", cost = 18000 },
                { rank = 2, level = 56, spellID = 10627, source = "trainer", cost = 28000 },
                { rank = 3, level = 60, spellID = 25359, source = "book" },
            },
        },
        {
            key = "grounding-totem", name = "Grounding Totem", icon = "spell_nature_groundingtotem", classTrainer = true,
            ranks = {
                { level = 30, spellID = 8177, source = "trainer", cost = 5700 },
            },
        },
        {
            key = "healing-stream-totem", name = "Healing Stream Totem", icon = "inv_spear_04", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 5394, source = "quest" },
                { rank = 2, level = 30, spellID = 6375, source = "trainer", cost = 5700 },
                { rank = 3, level = 40, spellID = 6377, source = "trainer", cost = 12000 },
                { rank = 4, level = 50, spellID = 10462, source = "trainer", cost = 25000 },
                { rank = 5, level = 60, spellID = 10463, source = "trainer", cost = 33000 },
            },
        },
        {
            key = "healing-wave", name = "Healing Wave", icon = "spell_nature_magicimmunity", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 331, source = "levelUp" },
                { rank = 2, level = 6, spellID = 332, source = "trainer", cost = 100 },
                { rank = 3, level = 12, spellID = 547, source = "trainer", cost = 700 },
                { rank = 4, level = 18, spellID = 913, source = "trainer", cost = 1200 },
                { rank = 5, level = 24, spellID = 939, source = "trainer", cost = 3400 },
                { rank = 6, level = 32, spellID = 959, source = "trainer", cost = 7000 },
                { rank = 7, level = 40, spellID = 8005, source = "trainer", cost = 12000 },
                { rank = 8, level = 48, spellID = 10395, source = "trainer", cost = 21000 },
                { rank = 9, level = 56, spellID = 10396, source = "trainer", cost = 28000 },
                { rank = 10, level = 60, spellID = 25357, source = "book" },
            },
        },
        {
            key = "lesser-healing-wave", name = "Lesser Healing Wave", icon = "spell_nature_healingwavelesser", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 8004, source = "trainer", cost = 2300 },
                { rank = 2, level = 28, spellID = 8008, source = "trainer", cost = 5000 },
                { rank = 3, level = 36, spellID = 8010, source = "trainer", cost = 9000 },
                { rank = 4, level = 44, spellID = 10466, source = "trainer", cost = 19000 },
                { rank = 5, level = 52, spellID = 10467, source = "trainer", cost = 26000 },
                { rank = 6, level = 60, spellID = 10468, source = "trainer", cost = 33000 },
            },
        },
        {
            key = "lightning-bolt", name = "Lightning Bolt", icon = "spell_nature_lightning", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 403, source = "levelUp" },
                { rank = 2, level = 8, spellID = 529, source = "trainer", cost = 100 },
                { rank = 3, level = 14, spellID = 548, source = "trainer", cost = 900 },
                { rank = 4, level = 20, spellID = 915, source = "trainer", cost = 2300 },
                { rank = 5, level = 26, spellID = 943, source = "trainer", cost = 4300 },
                { rank = 6, level = 32, spellID = 6041, source = "trainer", cost = 7000 },
                { rank = 7, level = 38, spellID = 10391, source = "trainer", cost = 10000 },
                { rank = 8, level = 44, spellID = 10392, source = "trainer", cost = 19000 },
                { rank = 9, level = 50, spellID = 15207, source = "trainer", cost = 25000 },
                { rank = 10, level = 56, spellID = 15208, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "lightning-mastery", name = "Lightning Mastery", icon = "spell_nature_unrelentingstorm", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 16166, source = "talent" },
            },
        },
        {
            key = "lightning-shield", name = "Lightning Shield", icon = "spell_nature_lightningshield", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 324, source = "trainer", cost = 100 },
                { rank = 2, level = 16, spellID = 325, source = "trainer", cost = 1100 },
                { rank = 3, level = 24, spellID = 905, source = "trainer", cost = 3400 },
                { rank = 4, level = 32, spellID = 945, source = "trainer", cost = 7000 },
                { rank = 5, level = 40, spellID = 8134, source = "trainer", cost = 12000 },
                { rank = 6, level = 48, spellID = 10431, source = "trainer", cost = 21000 },
                { rank = 7, level = 56, spellID = 10432, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "magma-totem", name = "Magma Totem", icon = "spell_fire_selfdestruct", classTrainer = true,
            ranks = {
                { rank = 1, level = 26, spellID = 8190, source = "trainer", cost = 4300 },
                { rank = 2, level = 36, spellID = 10585, source = "trainer", cost = 9000 },
                { rank = 3, level = 46, spellID = 10586, source = "trainer", cost = 20000 },
                { rank = 4, level = 56, spellID = 10587, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "mana-spring-totem", name = "Mana Spring Totem", icon = "spell_nature_manaregentotem", classTrainer = true,
            ranks = {
                { rank = 1, level = 26, spellID = 5675, source = "trainer", cost = 4300 },
                { rank = 2, level = 36, spellID = 10495, source = "trainer", cost = 9000 },
                { rank = 3, level = 46, spellID = 10496, source = "trainer", cost = 20000 },
                { rank = 4, level = 56, spellID = 10497, source = "trainer", cost = 28000 },
            },
        },
        {
            key = "mana-tide-totem", name = "Mana Tide Totem", icon = "spell_frost_summonwaterelemental", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 25, spellID = 16190, source = "talent" },
                { rank = 2, level = 38, spellID = 17354, source = "trainer", cost = 10000 },
                { rank = 3, level = 48, spellID = 17359, source = "trainer", cost = 21000 },
                { rank = 4, level = 58, spellID = 1325256, source = "trainer", cost = 32000 },
            },
        },
        {
            key = "nature-resistance-totem", name = "Nature Resistance Totem", icon = "spell_nature_natureresistancetotem", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 10595, source = "trainer", cost = 5700 },
                { rank = 2, level = 44, spellID = 10600, source = "trainer", cost = 19000 },
                { rank = 3, level = 60, spellID = 10601, source = "trainer", cost = 33000 },
            },
        },
        {
            key = "nature-s-swiftness", name = "Nature's Swiftness", icon = "spell_nature_ravenform", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 16188, source = "talent" },
            },
        },
        {
            key = "poison-cleansing-totem", name = "Poison Cleansing Totem", icon = "spell_nature_poisoncleansingtotem", classTrainer = true,
            ranks = {
                { level = 22, spellID = 8166, source = "trainer", cost = 3300 },
            },
        },
        {
            key = "purge", name = "Purge", icon = "spell_nature_purge", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 370, source = "trainer", cost = 700 },
                { rank = 2, level = 32, spellID = 8012, source = "trainer", cost = 7000 },
            },
        },
        {
            key = "rage-of-the-farseer", name = "Rage of the Farseer", icon = "spell_nature_bloodlust", classTrainer = true, talent = "only",
            ranks = {
                { level = 40, spellID = 425336, source = "talent" },
            },
        },
        {
            key = "reincarnation", name = "Reincarnation", icon = "spell_nature_reincarnation", classTrainer = true,
            ranks = {
                { level = 30, spellID = 20608, source = "trainer", cost = 5700 },
            },
        },
        {
            key = "riptide", name = "Riptide", icon = "spell_nature_riptide", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 408521, source = "talent" },
                { rank = 2, level = 50, spellID = 1239242, source = "trainer", cost = 25000 },
                { rank = 3, level = 60, spellID = 1239243, source = "trainer", cost = 33000 },
            },
        },
        {
            key = "rockbiter-weapon", name = "Rockbiter Weapon", icon = "spell_nature_rockbiter", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 8017, source = "trainer", cost = 10 },
                { rank = 2, level = 8, spellID = 8018, source = "trainer", cost = 100 },
                { rank = 3, level = 16, spellID = 8019, source = "trainer", cost = 1100 },
                { rank = 4, level = 24, spellID = 10399, source = "trainer", cost = 3400 },
                { rank = 5, level = 34, spellID = 16314, source = "trainer", cost = 8000 },
                { rank = 6, level = 44, spellID = 16315, source = "trainer", cost = 19000 },
                { rank = 7, level = 54, spellID = 16316, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "searing-totem", name = "Searing Totem", icon = "spell_fire_searingtotem", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 3599, source = "quest" },
                { rank = 2, level = 20, spellID = 6363, source = "trainer", cost = 2300 },
                { rank = 3, level = 30, spellID = 6364, source = "trainer", cost = 5700 },
                { rank = 4, level = 40, spellID = 6365, source = "trainer", cost = 12000 },
                { rank = 5, level = 50, spellID = 10437, source = "trainer", cost = 25000 },
                { rank = 6, level = 60, spellID = 10438, source = "trainer", cost = 33000 },
            },
        },
        {
            key = "sentry-totem", name = "Sentry Totem", icon = "spell_nature_removecurse", classTrainer = true,
            ranks = {
                { level = 34, spellID = 6495, source = "trainer", cost = 8000 },
            },
        },
        {
            key = "stoneclaw-totem", name = "Stoneclaw Totem", icon = "spell_nature_stoneclawtotem", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 5730, source = "trainer", cost = 100 },
                { rank = 2, level = 18, spellID = 6390, source = "trainer", cost = 1200 },
                { rank = 3, level = 28, spellID = 6391, source = "trainer", cost = 5000 },
                { rank = 4, level = 38, spellID = 6392, source = "trainer", cost = 10000 },
                { rank = 5, level = 48, spellID = 10427, source = "trainer", cost = 21000 },
                { rank = 6, level = 58, spellID = 10428, source = "trainer", cost = 32000 },
            },
        },
        {
            key = "stoneskin-totem", name = "Stoneskin Totem", icon = "spell_nature_stoneskintotem", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 8071, source = "quest" },
                { rank = 2, level = 14, spellID = 8154, source = "trainer", cost = 900 },
                { rank = 3, level = 24, spellID = 8155, source = "trainer", cost = 3400 },
                { rank = 4, level = 34, spellID = 10406, source = "trainer", cost = 8000 },
                { rank = 5, level = 44, spellID = 10407, source = "trainer", cost = 19000 },
                { rank = 6, level = 54, spellID = 10408, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "stormstrike", name = "Stormstrike", icon = "ability_shaman_stormstrike", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 17364, source = "talent" },
            },
        },
        {
            key = "strength-of-earth-totem", name = "Strength of Earth Totem", icon = "spell_nature_earthbindtotem", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 8075, source = "trainer", cost = 400 },
                { rank = 2, level = 24, spellID = 8160, source = "trainer", cost = 3400 },
                { rank = 3, level = 38, spellID = 8161, source = "trainer", cost = 10000 },
                { rank = 4, level = 52, spellID = 10442, source = "trainer", cost = 26000 },
                { rank = 5, level = 60, spellID = 25361, source = "book" },
            },
        },
        {
            key = "totemic-call", name = "Totemic Call", icon = "ability_shaman_totemrelocation", classTrainer = true,
            ranks = {
                { level = 22, spellID = 437009, source = "trainer", cost = 3300 },
            },
        },
        {
            key = "totemic-recall", name = "Totemic Recall", icon = "spell_shaman_totemrecall", classTrainer = true,
            ranks = {
                { level = 20, spellID = 36936, source = "trainer", cost = 2300 },
            },
        },
        {
            key = "tremor-totem", name = "Tremor Totem", icon = "spell_nature_tremortotem", classTrainer = true,
            ranks = {
                { level = 18, spellID = 8143, source = "trainer", cost = 1200 },
            },
        },
        {
            key = "water-breathing", name = "Water Breathing", icon = "spell_shadow_demonbreath", classTrainer = true,
            ranks = {
                { level = 22, spellID = 131, source = "trainer", cost = 3300 },
            },
        },
        {
            key = "water-shield", name = "Water Shield", icon = "ability_shaman_watershield", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 408510, source = "talent" },
            },
        },
        {
            key = "water-walking", name = "Water Walking", icon = "spell_frost_windwalkon", classTrainer = true,
            ranks = {
                { level = 28, spellID = 546, source = "trainer", cost = 5000 },
            },
        },
        {
            key = "windfury-totem", name = "Windfury Totem", icon = "spell_nature_windfury", classTrainer = true,
            ranks = {
                { rank = 1, level = 32, spellID = 8512, source = "trainer", cost = 7000 },
                { rank = 2, level = 42, spellID = 10613, source = "trainer", cost = 18000 },
                { rank = 3, level = 52, spellID = 10614, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "windfury-weapon", name = "Windfury Weapon", icon = "spell_nature_cyclone", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 8232, source = "trainer", cost = 5700 },
                { rank = 2, level = 40, spellID = 8235, source = "trainer", cost = 12000 },
                { rank = 3, level = 50, spellID = 10486, source = "trainer", cost = 25000 },
                { rank = 4, level = 60, spellID = 16362, source = "trainer", cost = 33000 },
            },
        },
        {
            key = "windwall-totem", name = "Windwall Totem", icon = "spell_nature_earthbind", classTrainer = true,
            ranks = {
                { rank = 1, level = 36, spellID = 15107, source = "trainer", cost = 9000 },
                { rank = 2, level = 46, spellID = 15111, source = "trainer", cost = 20000 },
                { rank = 3, level = 56, spellID = 15112, source = "trainer", cost = 28000 },
            },
        },
    }
end

R.WARLOCK = function()
    return {
        {
            key = "amplify-curse", name = "Amplify Curse", icon = "spell_shadow_contagion", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 18288, source = "talent" },
            },
        },
        {
            key = "bane-of-agony", name = "Bane of Agony", icon = "spell_shadow_curseofsargeras", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 980, source = "trainer", cost = 200 },
                { rank = 2, level = 18, spellID = 1014, source = "trainer", cost = 1700 },
                { rank = 3, level = 28, spellID = 6217, source = "trainer", cost = 6000 },
                { rank = 4, level = 38, spellID = 11711, source = "trainer", cost = 11000 },
                { rank = 5, level = 48, spellID = 11712, source = "trainer", cost = 21000 },
                { rank = 6, level = 58, spellID = 11713, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "bane-of-doom", name = "Bane of Doom", icon = "spell_shadow_auraofdarkness", classTrainer = true,
            ranks = {
                { level = 60, spellID = 603, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "bane-of-havoc", name = "Bane of Havoc", icon = "ability_warlock_baneofhavoc", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 1225228, source = "talent" },
            },
        },
        {
            key = "banish", name = "Banish", icon = "spell_shadow_cripple", classTrainer = true,
            ranks = {
                { rank = 1, level = 28, spellID = 710, source = "trainer", cost = 6000 },
                { rank = 2, level = 48, spellID = 18647, source = "trainer", cost = 21000 },
            },
        },
        {
            key = "conflagrate", name = "Conflagrate", icon = "spell_fire_fireball", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 25, spellID = 1293817, source = "talent" },
                { rank = 2, level = 32, spellID = 1293818, source = "trainer", cost = 8000 },
                { rank = 3, level = 40, spellID = 17962, source = "trainer", cost = 14000 },
                { rank = 4, level = 48, spellID = 18930, source = "trainer", cost = 21000 },
                { rank = 5, level = 54, spellID = 18931, source = "trainer", cost = 24000 },
                { rank = 6, level = 60, spellID = 18932, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "corruption", name = "Corruption", icon = "spell_shadow_abominationexplosion", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 172, source = "trainer", cost = 100 },
                { rank = 2, level = 14, spellID = 6222, source = "trainer", cost = 1000 },
                { rank = 3, level = 24, spellID = 6223, source = "trainer", cost = 4800 },
                { rank = 4, level = 34, spellID = 7648, source = "trainer", cost = 9000 },
                { rank = 5, level = 44, spellID = 11671, source = "trainer", cost = 16000 },
                { rank = 6, level = 54, spellID = 11672, source = "trainer", cost = 24000 },
                { rank = 7, level = 60, spellID = 25311, source = "book" },
            },
        },
        {
            key = "create-firestone", name = "Create Firestone", icon = "inv_misc_gem_bloodstone_02", classTrainer = true,
            ranks = {
                { rank = 1, level = 28, spellID = 6366, source = "trainer", cost = 6000 },
                { rank = 2, level = 36, spellID = 17951, source = "trainer", cost = 10000 },
                { rank = 3, level = 46, spellID = 17952, source = "trainer", cost = 20000 },
                { rank = 4, level = 56, spellID = 17953, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "create-healthstone", name = "Create Healthstone", icon = "inv_stone_04", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 6201, source = "trainer", cost = 300 },
                { rank = 2, level = 22, spellID = 6202, source = "trainer", cost = 3800 },
                { rank = 3, level = 34, spellID = 5699, source = "trainer", cost = 9000 },
                { rank = 4, level = 46, spellID = 11729, source = "trainer", cost = 20000 },
                { rank = 5, level = 58, spellID = 11730, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "create-soulstone", name = "Create Soulstone", icon = "spell_shadow_soulgem", classTrainer = true,
            ranks = {
                { rank = 1, level = 18, spellID = 693, source = "trainer", cost = 1700 },
                { rank = 2, level = 30, spellID = 20752, source = "trainer", cost = 7000 },
                { rank = 3, level = 40, spellID = 20755, source = "trainer", cost = 14000 },
                { rank = 4, level = 50, spellID = 20756, source = "trainer", cost = 22000 },
                { rank = 5, level = 60, spellID = 20757, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "create-spellstone", name = "Create Spellstone", icon = "inv_misc_gem_sapphire_01", classTrainer = true,
            ranks = {
                { rank = 1, level = 36, spellID = 2362, source = "trainer", cost = 10000 },
                { rank = 2, level = 48, spellID = 17727, source = "trainer", cost = 21000 },
                { rank = 3, level = 60, spellID = 17728, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "curse-of-exhaustion", name = "Curse of Exhaustion", icon = "spell_shadow_grimward", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 18223, source = "talent" },
            },
        },
        {
            key = "curse-of-recklessness", name = "Curse of Recklessness", icon = "spell_shadow_unholystrength", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 704, source = "trainer", cost = 1000 },
                { rank = 2, level = 28, spellID = 7658, source = "trainer", cost = 6000 },
                { rank = 3, level = 42, spellID = 7659, source = "trainer", cost = 15000 },
                { rank = 4, level = 56, spellID = 11717, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "curse-of-the-elements", name = "Curse of the Elements", icon = "warlock_curse_shadow", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 440892, source = "trainer", cost = 2500 },
                { rank = 2, level = 30, spellID = 1311676, source = "trainer", cost = 7000 },
                { rank = 3, level = 40, spellID = 1311677, source = "trainer", cost = 14000 },
                { rank = 4, level = 50, spellID = 1311680, source = "trainer", cost = 22000 },
            },
        },
        {
            key = "curse-of-tongues", name = "Curse of Tongues", icon = "spell_shadow_curseoftounges", classTrainer = true,
            ranks = {
                { rank = 1, level = 26, spellID = 1714, source = "trainer", cost = 5000 },
                { rank = 2, level = 50, spellID = 11719, source = "trainer", cost = 22000 },
            },
        },
        {
            key = "curse-of-weakness", name = "Curse of Weakness", icon = "spell_shadow_curseofmannoroth", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 702, source = "trainer", cost = 100 },
                { rank = 2, level = 12, spellID = 1108, source = "trainer", cost = 800 },
                { rank = 3, level = 22, spellID = 6205, source = "trainer", cost = 3800 },
                { rank = 4, level = 32, spellID = 7646, source = "trainer", cost = 8000 },
                { rank = 5, level = 42, spellID = 11707, source = "trainer", cost = 15000 },
                { rank = 6, level = 52, spellID = 11708, source = "trainer", cost = 23000 },
            },
        },
        {
            key = "death-coil", name = "Death Coil", icon = "spell_shadow_deathcoil", classTrainer = true,
            ranks = {
                { rank = 1, level = 42, spellID = 6789, source = "trainer", cost = 15000 },
                { rank = 2, level = 50, spellID = 17925, source = "trainer", cost = 22000 },
                { rank = 3, level = 58, spellID = 17926, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "demon-armor", name = "Demon Armor", icon = "spell_shadow_ragingscream", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 706, source = "trainer", cost = 2500 },
                { rank = 2, level = 30, spellID = 1086, source = "trainer", cost = 7000 },
                { rank = 3, level = 40, spellID = 11733, source = "trainer", cost = 14000 },
                { rank = 4, level = 50, spellID = 11734, source = "trainer", cost = 22000 },
                { rank = 5, level = 60, spellID = 11735, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "demon-skin", name = "Demon Skin", icon = "spell_shadow_ragingscream", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 687, source = "levelUp" },
                { rank = 2, level = 10, spellID = 696, source = "trainer", cost = 300 },
            },
        },
        {
            key = "demonic-sacrifice", name = "Demonic Sacrifice", icon = "spell_shadow_psychicscream", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 18788, source = "talent" },
            },
        },
        {
            key = "detect-invisibility", name = "Detect Invisibility", icon = "spell_shadow_detectinvisibility", classTrainer = true,
            ranks = {
                { rank = 1, level = 26, spellID = 132, source = "trainer", cost = 5000 },
                { rank = 2, level = 38, spellID = 2970, source = "trainer", cost = 11000 },
                { rank = 3, level = 50, spellID = 11743, source = "trainer", cost = 22000 },
            },
        },
        {
            key = "drain-life", name = "Drain Life", icon = "spell_shadow_lifedrain02", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 689, source = "trainer", cost = 1000 },
                { rank = 2, level = 22, spellID = 699, source = "trainer", cost = 3800 },
                { rank = 3, level = 30, spellID = 709, source = "trainer", cost = 7000 },
                { rank = 4, level = 38, spellID = 7651, source = "trainer", cost = 11000 },
                { rank = 5, level = 46, spellID = 11699, source = "trainer", cost = 20000 },
                { rank = 6, level = 54, spellID = 11700, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "drain-mana", name = "Drain Mana", icon = "spell_shadow_siphonmana", classTrainer = true,
            ranks = {
                { rank = 1, level = 24, spellID = 5138, source = "trainer", cost = 4800 },
                { rank = 2, level = 34, spellID = 6226, source = "trainer", cost = 9000 },
                { rank = 3, level = 44, spellID = 11703, source = "trainer", cost = 16000 },
                { rank = 4, level = 54, spellID = 11704, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "drain-soul", name = "Drain Soul", icon = "spell_shadow_haunting", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 1120, source = "trainer", cost = 300 },
                { rank = 2, level = 24, spellID = 8288, source = "trainer", cost = 4800 },
                { rank = 3, level = 38, spellID = 8289, source = "trainer", cost = 11000 },
                { rank = 4, level = 52, spellID = 11675, source = "trainer", cost = 23000 },
            },
        },
        {
            key = "eye-of-kilrogg", name = "Eye of Kilrogg", icon = "spell_shadow_evileye", classTrainer = true,
            ranks = {
                { level = 22, spellID = 126, source = "trainer", cost = 3800 },
            },
        },
        {
            key = "fear", name = "Fear", icon = "spell_shadow_possession", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 5782, source = "trainer", cost = 200 },
                { rank = 2, level = 32, spellID = 6213, source = "trainer", cost = 8000 },
                { rank = 3, level = 56, spellID = 6215, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "fel-domination", name = "Fel Domination", icon = "spell_nature_removecurse", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 18708, source = "talent" },
            },
        },
        {
            key = "health-funnel", name = "Health Funnel", icon = "spell_shadow_lifedrain", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 755, source = "trainer", cost = 800 },
                { rank = 2, level = 20, spellID = 3698, source = "trainer", cost = 2500 },
                { rank = 3, level = 28, spellID = 3699, source = "trainer", cost = 6000 },
                { rank = 4, level = 36, spellID = 3700, source = "trainer", cost = 10000 },
                { rank = 5, level = 44, spellID = 11693, source = "trainer", cost = 16000 },
                { rank = 6, level = 52, spellID = 11694, source = "trainer", cost = 23000 },
                { rank = 7, level = 60, spellID = 11695, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "hellfire", name = "Hellfire", icon = "spell_fire_incinerate", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 1949, source = "trainer", cost = 7000 },
                { rank = 2, level = 42, spellID = 11683, source = "trainer", cost = 15000 },
                { rank = 3, level = 54, spellID = 11684, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "howl-of-terror", name = "Howl of Terror", icon = "spell_shadow_deathscream", classTrainer = true,
            ranks = {
                { rank = 1, level = 40, spellID = 5484, source = "trainer", cost = 14000 },
                { rank = 2, level = 54, spellID = 17928, source = "trainer", cost = 24000 },
            },
        },
        {
            key = "immolate", name = "Immolate", icon = "spell_fire_immolation", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 348, source = "trainer", cost = 10 },
                { rank = 2, level = 10, spellID = 707, source = "trainer", cost = 300 },
                { rank = 3, level = 20, spellID = 1094, source = "trainer", cost = 2500 },
                { rank = 4, level = 30, spellID = 2941, source = "trainer", cost = 7000 },
                { rank = 5, level = 40, spellID = 11665, source = "trainer", cost = 14000 },
                { rank = 6, level = 50, spellID = 11667, source = "trainer", cost = 22000 },
                { rank = 7, level = 60, spellID = 11668, source = "trainer", cost = 27000 },
                { rank = 8, level = 60, spellID = 25309, source = "book" },
            },
        },
        {
            key = "incinerate", name = "Incinerate", icon = "spell_fire_burnout", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 412758, source = "talent" },
                { rank = 2, level = 50, spellID = 1293812, source = "trainer", cost = 22000 },
                { rank = 3, level = 60, spellID = 1293813, source = "trainer", cost = 27000 },
            },
        },
        {
            key = "inferno", name = "Inferno", icon = "spell_shadow_summoninfernal", classTrainer = true,
            ranks = {
                { level = 50, spellID = 1122, source = "quest" },
            },
        },
        {
            key = "life-tap", name = "Life Tap", icon = "spell_shadow_burningspirit", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 1454, source = "trainer", cost = 100 },
                { rank = 2, level = 16, spellID = 1455, source = "trainer", cost = 1600 },
                { rank = 3, level = 26, spellID = 1456, source = "trainer", cost = 5000 },
                { rank = 4, level = 36, spellID = 11687, source = "trainer", cost = 10000 },
                { rank = 5, level = 46, spellID = 11688, source = "trainer", cost = 20000 },
                { rank = 6, level = 56, spellID = 11689, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "portal-of-summoning", name = "Portal of Summoning", icon = "inv_misc_rune_10", classTrainer = true,
            ranks = {
                { level = 60, spellID = 437169, source = "other" },
            },
        },
        {
            key = "rain-of-fire", name = "Rain of Fire", icon = "spell_shadow_rainoffire", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 5740, source = "trainer", cost = 2500 },
                { rank = 2, level = 34, spellID = 6219, source = "trainer", cost = 9000 },
                { rank = 3, level = 46, spellID = 11677, source = "trainer", cost = 20000 },
                { rank = 4, level = 58, spellID = 11678, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "ritual-of-doom", name = "Ritual of Doom", icon = "spell_shadow_antimagicshell", classTrainer = true,
            ranks = {
                { level = 60, spellID = 18540, source = "quest" },
            },
        },
        {
            key = "ritual-of-summoning", name = "Ritual of Summoning", icon = "spell_shadow_twilight", classTrainer = true,
            ranks = {
                { level = 20, spellID = 698, source = "trainer", cost = 2500 },
            },
        },
        {
            key = "searing-pain", name = "Searing Pain", icon = "spell_fire_soulburn", classTrainer = true,
            ranks = {
                { rank = 1, level = 18, spellID = 5676, source = "trainer", cost = 1700 },
                { rank = 2, level = 26, spellID = 17919, source = "trainer", cost = 5000 },
                { rank = 3, level = 34, spellID = 17920, source = "trainer", cost = 9000 },
                { rank = 4, level = 42, spellID = 17921, source = "trainer", cost = 15000 },
                { rank = 5, level = 50, spellID = 17922, source = "trainer", cost = 22000 },
                { rank = 6, level = 58, spellID = 17923, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "sense-demons", name = "Sense Demons", icon = "spell_shadow_metamorphosis", classTrainer = true,
            ranks = {
                { level = 24, spellID = 5500, source = "trainer", cost = 4800 },
            },
        },
        {
            key = "shadow-bolt", name = "Shadow Bolt", icon = "spell_shadow_shadowbolt", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 686, source = "levelUp" },
                { rank = 2, level = 6, spellID = 695, source = "trainer", cost = 100 },
                { rank = 3, level = 12, spellID = 705, source = "trainer", cost = 800 },
                { rank = 4, level = 20, spellID = 1088, source = "trainer", cost = 2500 },
                { rank = 5, level = 28, spellID = 1106, source = "trainer", cost = 6000 },
                { rank = 6, level = 36, spellID = 7641, source = "trainer", cost = 10000 },
                { rank = 7, level = 44, spellID = 11659, source = "trainer", cost = 16000 },
                { rank = 8, level = 52, spellID = 11660, source = "trainer", cost = 23000 },
                { rank = 9, level = 60, spellID = 11661, source = "trainer", cost = 27000 },
                { rank = 10, level = 60, spellID = 25307, source = "book" },
            },
        },
        {
            key = "shadow-ward", name = "Shadow Ward", icon = "spell_shadow_antishadow", classTrainer = true,
            ranks = {
                { rank = 1, level = 32, spellID = 6229, source = "trainer", cost = 8000 },
                { rank = 2, level = 42, spellID = 11739, source = "trainer", cost = 15000 },
                { rank = 3, level = 52, spellID = 11740, source = "trainer", cost = 23000 },
                { rank = 4, level = 60, spellID = 28610, source = "book" },
            },
        },
        {
            key = "shadowburn", name = "Shadowburn", icon = "spell_shadow_scourgebuild", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 20, spellID = 17877, source = "talent" },
                { rank = 2, level = 24, spellID = 18867, source = "trainer", cost = 4800 },
                { rank = 3, level = 32, spellID = 18868, source = "trainer", cost = 8000 },
                { rank = 4, level = 40, spellID = 18869, source = "trainer", cost = 14000 },
                { rank = 5, level = 48, spellID = 18870, source = "trainer", cost = 21000 },
                { rank = 6, level = 56, spellID = 18871, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "siphon-life", name = "Siphon Life", icon = "spell_shadow_requiem", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 30, spellID = 18265, source = "talent" },
                { rank = 2, level = 38, spellID = 18879, source = "trainer", cost = 11000 },
                { rank = 3, level = 48, spellID = 18880, source = "trainer", cost = 21000 },
                { rank = 4, level = 58, spellID = 18881, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "soul-fire", name = "Soul Fire", icon = "spell_fire_fireball02", classTrainer = true,
            ranks = {
                { rank = 1, level = 48, spellID = 6353, source = "trainer", cost = 21000 },
                { rank = 2, level = 56, spellID = 17924, source = "trainer", cost = 25000 },
            },
        },
        {
            key = "soul-link", name = "Soul Link", icon = "spell_shadow_gathershadows", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 19028, source = "talent" },
            },
        },
        {
            key = "subjugate-demon", name = "Subjugate Demon", icon = "spell_shadow_enslavedemon", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 1098, source = "trainer", cost = 7000 },
                { rank = 2, level = 44, spellID = 11725, source = "trainer", cost = 16000 },
                { rank = 3, level = 58, spellID = 11726, source = "trainer", cost = 26000 },
            },
        },
        {
            key = "summon-dreadsteed", name = "Summon Dreadsteed", icon = "ability_mount_dreadsteed",
            ranks = {
                { level = 60, spellID = 23161, source = "quest" },
            },
        },
        {
            key = "summon-felhunter", name = "Summon Felhunter", icon = "spell_shadow_summonfelhunter", classTrainer = true,
            ranks = {
                { level = 30, spellID = 691, source = "quest" },
            },
        },
        {
            key = "summon-felsteed", name = "Summon Felsteed", icon = "spell_nature_swiftness",
            ranks = {
                { level = 40, spellID = 5784, source = "quest" },
            },
        },
        {
            key = "summon-imp", name = "Summon Imp", icon = "spell_shadow_summonimp", classTrainer = true,
            ranks = {
                { level = 1, spellID = 688, source = "quest" },
            },
        },
        {
            key = "summon-incubus", name = "Summon Incubus", icon = "ability_warlock_incubus", classTrainer = true,
            ranks = {
                { level = 20, spellID = 713, source = "other" },
            },
        },
        {
            key = "summon-succubus", name = "Summon Succubus", icon = "spell_shadow_summonsuccubus", classTrainer = true,
            ranks = {
                { level = 20, spellID = 712, source = "quest" },
            },
        },
        {
            key = "summon-voidwalker", name = "Summon Voidwalker", icon = "spell_shadow_summonvoidwalker", classTrainer = true,
            ranks = {
                { level = 10, spellID = 697, source = "quest" },
            },
        },
        {
            key = "unending-breath", name = "Unending Breath", icon = "spell_shadow_demonbreath", classTrainer = true,
            ranks = {
                { level = 16, spellID = 5697, source = "trainer", cost = 1600 },
            },
        },
        {
            key = "wrack", name = "Wrack", icon = "ability_deathknight_hemorrhagicfever", classTrainer = true, talent = "only",
            ranks = {
                { rank = 1, level = 40, spellID = 1316697, source = "talent" },
            },
        },
    }
end

R.WARRIOR = function()
    return {
        {
            key = "battle-shout", name = "Battle Shout", icon = "ability_warrior_battleshout", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 6673, source = "trainer", cost = 10 },
                { rank = 2, level = 12, spellID = 5242, source = "trainer", cost = 900 },
                { rank = 3, level = 22, spellID = 6192, source = "trainer", cost = 5500 },
                { rank = 4, level = 32, spellID = 11549, source = "trainer", cost = 13000 },
                { rank = 5, level = 42, spellID = 11550, source = "trainer", cost = 30000 },
                { rank = 6, level = 52, spellID = 11551, source = "trainer", cost = 39000 },
                { rank = 7, level = 60, spellID = 25289, source = "book" },
            },
        },
        {
            key = "battle-stance", name = "Battle Stance", icon = "ability_warrior_offensivestance", classTrainer = true,
            ranks = {
                { level = 1, spellID = 2457, source = "levelUp" },
            },
        },
        {
            key = "berserker-rage", name = "Berserker Rage", icon = "spell_nature_ancestralguardian", classTrainer = true,
            ranks = {
                { level = 30, spellID = 18499, source = "trainer", cost = 12000 },
            },
        },
        {
            key = "berserker-stance", name = "Berserker Stance", icon = "ability_racial_avatar", classTrainer = true,
            ranks = {
                { level = 30, spellID = 2458, source = "quest" },
            },
        },
        {
            key = "bloodrage", name = "Bloodrage", icon = "ability_racial_bloodrage", classTrainer = true,
            ranks = {
                { level = 10, spellID = 2687, source = "trainer", cost = 700 },
            },
        },
        {
            key = "bloodthirst", name = "Bloodthirst", icon = "spell_nature_bloodlust", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 23881, source = "talent" },
                { rank = 2, level = 48, spellID = 23892, source = "trainer", cost = 33000 },
                { rank = 3, level = 54, spellID = 23893, source = "trainer", cost = 40000 },
                { rank = 4, level = 60, spellID = 23894, source = "trainer", cost = 49000 },
            },
        },
        {
            key = "challenging-shout", name = "Challenging Shout", icon = "ability_bullrush", classTrainer = true,
            ranks = {
                { level = 26, spellID = 1161, source = "trainer", cost = 7600 },
            },
        },
        {
            key = "charge", name = "Charge", icon = "ability_warrior_charge", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 100, source = "trainer", cost = 100 },
                { rank = 2, level = 26, spellID = 6178, source = "trainer", cost = 7600 },
                { rank = 3, level = 46, spellID = 11578, source = "trainer", cost = 32000 },
            },
        },
        {
            key = "cleave", name = "Cleave", icon = "ability_warrior_cleave", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 845, source = "trainer", cost = 3400 },
                { rank = 2, level = 30, spellID = 7369, source = "trainer", cost = 12000 },
                { rank = 3, level = 40, spellID = 11608, source = "trainer", cost = 23000 },
                { rank = 4, level = 50, spellID = 11609, source = "trainer", cost = 36000 },
                { rank = 5, level = 60, spellID = 20569, source = "trainer", cost = 49000 },
            },
        },
        {
            key = "concussion-blow", name = "Concussion Blow", icon = "ability_thunderbolt", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 12809, source = "talent" },
            },
        },
        {
            key = "death-wish", name = "Death Wish", icon = "spell_shadow_deathpact", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 12328, source = "talent" },
            },
        },
        {
            key = "defensive-stance", name = "Defensive Stance", icon = "ability_warrior_defensivestance", classTrainer = true,
            ranks = {
                { level = 10, spellID = 71, source = "quest" },
            },
        },
        {
            key = "demoralizing-shout", name = "Demoralizing Shout", icon = "ability_warrior_warcry", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 1160, source = "trainer", cost = 1100 },
                { rank = 2, level = 24, spellID = 6190, source = "trainer", cost = 6400 },
                { rank = 3, level = 34, spellID = 11554, source = "trainer", cost = 14000 },
                { rank = 4, level = 44, spellID = 11555, source = "trainer", cost = 31000 },
                { rank = 5, level = 54, spellID = 11556, source = "trainer", cost = 40000 },
            },
        },
        {
            key = "disarm", name = "Disarm", icon = "ability_warrior_disarm", classTrainer = true,
            ranks = {
                { level = 18, spellID = 676, source = "trainer", cost = 3200 },
            },
        },
        {
            key = "execute", name = "Execute", icon = "inv_sword_48", classTrainer = true,
            ranks = {
                { rank = 1, level = 24, spellID = 5308, source = "trainer", cost = 6400 },
                { rank = 2, level = 32, spellID = 20658, source = "trainer", cost = 13000 },
                { rank = 3, level = 40, spellID = 20660, source = "trainer", cost = 23000 },
                { rank = 4, level = 48, spellID = 20661, source = "trainer", cost = 33000 },
                { rank = 5, level = 56, spellID = 20662, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "hamstring", name = "Hamstring", icon = "ability_shockwave", classTrainer = true,
            ranks = {
                { rank = 1, level = 8, spellID = 1715, source = "trainer", cost = 200 },
                { rank = 2, level = 32, spellID = 7372, source = "trainer", cost = 13000 },
                { rank = 3, level = 54, spellID = 7373, source = "trainer", cost = 40000 },
            },
        },
        {
            key = "heroic-strike", name = "Heroic Strike", icon = "ability_rogue_ambush", classTrainer = true,
            ranks = {
                { rank = 1, level = 1, spellID = 78, source = "levelUp" },
                { rank = 2, level = 8, spellID = 284, source = "trainer", cost = 200 },
                { rank = 3, level = 16, spellID = 285, source = "trainer", cost = 1500 },
                { rank = 4, level = 24, spellID = 1608, source = "trainer", cost = 6400 },
                { rank = 5, level = 32, spellID = 11564, source = "trainer", cost = 13000 },
                { rank = 6, level = 40, spellID = 11565, source = "trainer", cost = 23000 },
                { rank = 7, level = 48, spellID = 11566, source = "trainer", cost = 33000 },
                { rank = 8, level = 56, spellID = 11567, source = "trainer", cost = 42000 },
                { rank = 9, level = 60, spellID = 25286, source = "book" },
            },
        },
        {
            key = "intercept", name = "Intercept", icon = "ability_rogue_sprint", classTrainer = true,
            ranks = {
                { rank = 1, level = 30, spellID = 20252, source = "quest" },
                { rank = 2, level = 42, spellID = 20616, source = "trainer", cost = 30000 },
                { rank = 3, level = 52, spellID = 20617, source = "trainer", cost = 39000 },
            },
        },
        {
            key = "intimidating-shout", name = "Intimidating Shout", icon = "ability_golemthunderclap", classTrainer = true,
            ranks = {
                { level = 22, spellID = 5246, source = "trainer", cost = 5500 },
            },
        },
        {
            key = "last-stand", name = "Last Stand", icon = "spell_holy_ashestoashes", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 12975, source = "talent" },
            },
        },
        {
            key = "mocking-blow", name = "Mocking Blow", icon = "ability_warrior_punishingblow", classTrainer = true,
            ranks = {
                { rank = 1, level = 16, spellID = 694, source = "trainer", cost = 1500 },
                { rank = 2, level = 26, spellID = 7400, source = "trainer", cost = 7600 },
                { rank = 3, level = 36, spellID = 7402, source = "trainer", cost = 18000 },
                { rank = 4, level = 46, spellID = 20559, source = "trainer", cost = 32000 },
                { rank = 5, level = 56, spellID = 20560, source = "trainer", cost = 42000 },
            },
        },
        {
            key = "mortal-strike", name = "Mortal Strike", icon = "ability_warrior_savageblow", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 12294, source = "talent" },
                { rank = 2, level = 48, spellID = 21551, source = "trainer", cost = 33000 },
                { rank = 3, level = 54, spellID = 21552, source = "trainer", cost = 40000 },
                { rank = 4, level = 60, spellID = 21553, source = "trainer", cost = 49000 },
            },
        },
        {
            key = "overpower", name = "Overpower", icon = "ability_meleedamage", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 7384, source = "trainer", cost = 900 },
                { rank = 2, level = 28, spellID = 7887, source = "trainer", cost = 11000 },
                { rank = 3, level = 44, spellID = 11584, source = "trainer", cost = 31000 },
                { rank = 4, level = 60, spellID = 11585, source = "trainer", cost = 49000 },
            },
        },
        {
            key = "piercing-howl", name = "Piercing Howl", icon = "spell_shadow_deathscream", classTrainer = true, talent = "only",
            ranks = {
                { level = 20, spellID = 12323, source = "talent" },
            },
        },
        {
            key = "pummel", name = "Pummel", icon = "inv_gauntlets_04", classTrainer = true,
            ranks = {
                { rank = 1, level = 38, spellID = 6552, source = "trainer", cost = 19000 },
                { rank = 2, level = 58, spellID = 6554, source = "trainer", cost = 48000 },
            },
        },
        {
            key = "reckless-swings", name = "Reckless Swings", icon = "ability_warrior_bloodfrenzy", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 1329555, source = "talent" },
            },
        },
        {
            key = "recklessness", name = "Recklessness", icon = "ability_criticalstrike", classTrainer = true,
            ranks = {
                { level = 50, spellID = 1719, source = "trainer", cost = 36000 },
            },
        },
        {
            key = "rend", name = "Rend", icon = "ability_gouge", classTrainer = true,
            ranks = {
                { rank = 1, level = 4, spellID = 772, source = "trainer", cost = 100 },
                { rank = 2, level = 10, spellID = 6546, source = "trainer", cost = 700 },
                { rank = 3, level = 20, spellID = 6547, source = "trainer", cost = 3400 },
                { rank = 4, level = 30, spellID = 6548, source = "trainer", cost = 12000 },
                { rank = 5, level = 40, spellID = 11572, source = "trainer", cost = 23000 },
                { rank = 6, level = 50, spellID = 11573, source = "trainer", cost = 36000 },
                { rank = 7, level = 60, spellID = 11574, source = "trainer", cost = 49000 },
            },
        },
        {
            key = "retaliation", name = "Retaliation", icon = "ability_warrior_challange", classTrainer = true,
            ranks = {
                { level = 20, spellID = 20230, source = "trainer", cost = 3400 },
            },
        },
        {
            key = "revenge", name = "Revenge", icon = "ability_warrior_revenge", classTrainer = true,
            ranks = {
                { rank = 1, level = 14, spellID = 6572, source = "trainer", cost = 1100 },
                { rank = 2, level = 24, spellID = 6574, source = "trainer", cost = 6400 },
                { rank = 3, level = 34, spellID = 7379, source = "trainer", cost = 14000 },
                { rank = 4, level = 44, spellID = 11600, source = "trainer", cost = 31000 },
                { rank = 5, level = 54, spellID = 11601, source = "trainer", cost = 40000 },
                { rank = 6, level = 60, spellID = 25288, source = "book" },
            },
        },
        {
            key = "shield-bash", name = "Shield Bash", icon = "ability_warrior_shieldbash", classTrainer = true,
            ranks = {
                { rank = 1, level = 12, spellID = 72, source = "trainer", cost = 900 },
                { rank = 2, level = 32, spellID = 1671, source = "trainer", cost = 13000 },
                { rank = 3, level = 52, spellID = 1672, source = "trainer", cost = 39000 },
            },
        },
        {
            key = "shield-block", name = "Shield Block", icon = "ability_defend", classTrainer = true,
            ranks = {
                { level = 16, spellID = 2565, source = "trainer", cost = 1500 },
            },
        },
        {
            key = "shield-slam", name = "Shield Slam", icon = "inv_shield_05", classTrainer = true, talent = "firstRank",
            ranks = {
                { rank = 1, level = 40, spellID = 23922, source = "talent" },
                { rank = 2, level = 48, spellID = 23923, source = "trainer", cost = 33000 },
                { rank = 3, level = 54, spellID = 23924, source = "trainer", cost = 40000 },
                { rank = 4, level = 60, spellID = 23925, source = "trainer", cost = 49000 },
            },
        },
        {
            key = "shield-wall", name = "Shield Wall", icon = "ability_warrior_shieldwall", classTrainer = true,
            ranks = {
                { level = 28, spellID = 871, source = "trainer", cost = 11000 },
            },
        },
        {
            key = "slam", name = "Slam", icon = "ability_warrior_decisivestrike", classTrainer = true,
            ranks = {
                { rank = 1, level = 20, spellID = 1240193, source = "trainer", cost = 3400 },
                { rank = 2, level = 30, spellID = 1464, source = "trainer", cost = 12000 },
                { rank = 3, level = 38, spellID = 8820, source = "trainer", cost = 19000 },
                { rank = 4, level = 46, spellID = 11604, source = "trainer", cost = 32000 },
                { rank = 5, level = 54, spellID = 11605, source = "trainer", cost = 40000 },
            },
        },
        {
            key = "spearing-strike", name = "Spearing Strike", icon = "inv_spear_01", classTrainer = true, talent = "only",
            ranks = {
                { level = 25, spellID = 1310222, source = "talent" },
            },
        },
        {
            key = "sunder-armor", name = "Sunder Armor", icon = "ability_warrior_sunder", classTrainer = true,
            ranks = {
                { rank = 1, level = 10, spellID = 7386, source = "quest" },
                { rank = 2, level = 22, spellID = 7405, source = "trainer", cost = 5500 },
                { rank = 3, level = 34, spellID = 8380, source = "trainer", cost = 14000 },
                { rank = 4, level = 46, spellID = 11596, source = "trainer", cost = 32000 },
                { rank = 5, level = 58, spellID = 11597, source = "trainer", cost = 48000 },
            },
        },
        {
            key = "sweeping-strikes", name = "Sweeping Strikes", icon = "ability_rogue_slicedice", classTrainer = true, talent = "only",
            ranks = {
                { level = 30, spellID = 12292, source = "talent" },
            },
        },
        {
            key = "tactical-mastery", name = "Tactical Mastery", icon = "spell_nature_enchantarmor", classTrainer = true,
            ranks = {
                { level = 14, spellID = 1310185, source = "trainer", cost = 1100 },
            },
        },
        {
            key = "taunt", name = "Taunt", icon = "spell_nature_reincarnation", classTrainer = true,
            ranks = {
                { level = 10, spellID = 355, source = "quest" },
            },
        },
        {
            key = "thunder-clap", name = "Thunder Clap", icon = "spell_nature_thunderclap", classTrainer = true,
            ranks = {
                { rank = 1, level = 6, spellID = 6343, source = "trainer", cost = 100 },
                { rank = 2, level = 18, spellID = 8198, source = "trainer", cost = 3200 },
                { rank = 3, level = 28, spellID = 8204, source = "trainer", cost = 11000 },
                { rank = 4, level = 38, spellID = 8205, source = "trainer", cost = 19000 },
                { rank = 5, level = 48, spellID = 11580, source = "trainer", cost = 33000 },
                { rank = 6, level = 58, spellID = 11581, source = "trainer", cost = 48000 },
            },
        },
        {
            key = "victory-rush", name = "Victory Rush", icon = "ability_warrior_devastate", classTrainer = true,
            ranks = {
                { level = 20, spellID = 402927, source = "trainer", cost = 3400 },
            },
        },
        {
            key = "whirlwind", name = "Whirlwind", icon = "ability_whirlwind", classTrainer = true,
            ranks = {
                { level = 36, spellID = 1680, source = "trainer", cost = 18000 },
            },
        },
    }
end
