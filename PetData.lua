-- SpellRankUp: Fähigkeiten der Begleiter (Dämonen des Hexenmeisters, Tiere des Jägers).
-- Nicht von Hand ändern: neu bauen mit dev/scripts/make_pet_data.py.
--
-- SR.DEMON_DATA() / SR.PET_DATA() -> Fähigkeiten, alphabetisch: key, name (englisch; im Spiel gilt der Name des
--   Spiels), ranks = { { rank (fehlt bei Fähigkeiten ohne Rang), level (Stufe des Spielers), spellID,
--   itemID (Grimoire, nur Dämonen), teachID (was der Jäger dabei lernt, nur Tiere),
--   cost (Preis in Kupfer, wo bekannt; gilt, bis der Händler oder Ausbilder den echten nennt) } }
--
-- The item, spell, rank and level mappings below are taken from AllTheThings and used under its license:
--
-- MIT License
--
-- Copyright (c) 2026 AllTheThings WoW Addon
--
-- Permission is hereby granted, free of charge, to any person obtaining a copy
-- of this software and associated documentation files (the "Software"), to deal
-- in the Software without restriction, including without limitation the rights
-- to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
-- copies of the Software, and to permit persons to whom the Software is
-- furnished to do so, subject to the following conditions:
--
-- The above copyright notice and this permission notice shall be included in all
-- copies or substantial portions of the Software.
--
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
-- IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
-- FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
-- AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
-- LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
-- OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
-- SOFTWARE.
local _, SR = ...

SR.DEMON_DATA = function()
    return {
        {
            key = "blood-pact", name = "Blood Pact",
            ranks = {
                { rank = 1, level = 4, spellID = 6307, itemID = 16321, cost = 100 },
                { rank = 2, level = 14, spellID = 7804, itemID = 16322, cost = 900 },
                { rank = 3, level = 26, spellID = 7805, itemID = 16323, cost = 4000 },
                { rank = 4, level = 38, spellID = 11766, itemID = 16324, cost = 10000 },
                { rank = 5, level = 50, spellID = 11767, itemID = 16325, cost = 15000 },
            },
        },
        {
            key = "consume-shadows", name = "Consume Shadows",
            ranks = {
                { rank = 1, level = 18, spellID = 17767, itemID = 16357, cost = 1500 },
                { rank = 2, level = 26, spellID = 17850, itemID = 16358, cost = 4000 },
                { rank = 3, level = 34, spellID = 17851, itemID = 16359, cost = 8000 },
                { rank = 4, level = 42, spellID = 17852, itemID = 16360, cost = 11000 },
                { rank = 5, level = 50, spellID = 17853, itemID = 16361, cost = 15000 },
                { rank = 6, level = 58, spellID = 17854, itemID = 16362, cost = 24000 },
            },
        },
        {
            key = "devour-magic", name = "Devour Magic",
            ranks = {
                { rank = 2, level = 38, spellID = 19731, itemID = 16381, cost = 10000 },
                { rank = 3, level = 46, spellID = 19734, itemID = 16382 },
                { rank = 4, level = 54, spellID = 19736, itemID = 16383, cost = 20000 },
            },
        },
        {
            key = "fire-shield", name = "Fire Shield",
            ranks = {
                { rank = 1, level = 14, spellID = 2947, itemID = 16326, cost = 900 },
                { rank = 2, level = 24, spellID = 8316, itemID = 16327, cost = 3000 },
                { rank = 3, level = 34, spellID = 8317, itemID = 16328, cost = 8000 },
                { rank = 4, level = 44, spellID = 11770, itemID = 16329, cost = 12000 },
                { rank = 5, level = 54, spellID = 11771, itemID = 16330, cost = 20000 },
            },
        },
        {
            key = "firebolt", name = "Firebolt",
            ranks = {
                { rank = 2, level = 8, spellID = 7799, itemID = 16302, cost = 100 },
                { rank = 3, level = 18, spellID = 7800, itemID = 16316, cost = 1500 },
                { rank = 4, level = 28, spellID = 7801, itemID = 16317, cost = 5000 },
                { rank = 5, level = 38, spellID = 7802, itemID = 16318, cost = 10000 },
                { rank = 6, level = 48, spellID = 11762, itemID = 16319, cost = 14000 },
                { rank = 7, level = 58, spellID = 11763, itemID = 16320, cost = 24000 },
            },
        },
        {
            key = "lash-of-pain", name = "Lash of Pain",
            ranks = {
                { rank = 2, level = 28, spellID = 7815, itemID = 16368, cost = 5000 },
                { rank = 3, level = 36, spellID = 7816, itemID = 16371, cost = 9000 },
                { rank = 4, level = 44, spellID = 11778, itemID = 16372, cost = 12000 },
                { rank = 5, level = 52, spellID = 11779, itemID = 16373 },
                { rank = 6, level = 60, spellID = 11780, itemID = 16374, cost = 26000 },
            },
        },
        {
            key = "lesser-invisibility", name = "Lesser Invisibility",
            ranks = {
                { level = 32, spellID = 7870, itemID = 16380, cost = 7000 },
            },
        },
        {
            key = "paranoia", name = "Paranoia",
            ranks = {
                { level = 42, spellID = 19480, itemID = 16390, cost = 11000 },
            },
        },
        {
            key = "phase-shift", name = "Phase Shift",
            ranks = {
                { level = 12, spellID = 4511, itemID = 16331, cost = 600 },
            },
        },
        {
            key = "sacrifice", name = "Sacrifice",
            ranks = {
                { rank = 1, level = 16, spellID = 7812, itemID = 16351, cost = 1200 },
                { rank = 2, level = 24, spellID = 19438, itemID = 16352, cost = 3000 },
                { rank = 3, level = 32, spellID = 19440, itemID = 16353, cost = 7000 },
                { rank = 4, level = 40, spellID = 19441, itemID = 16354, cost = 11000 },
                { rank = 5, level = 48, spellID = 19442, itemID = 16355, cost = 14000 },
                { rank = 6, level = 56, spellID = 19443, itemID = 16356, cost = 22000 },
            },
        },
        {
            key = "seduction", name = "Seduction",
            ranks = {
                { level = 26, spellID = 6358, itemID = 16379, cost = 4000 },
            },
        },
        {
            key = "soothing-kiss", name = "Soothing Kiss",
            ranks = {
                { rank = 1, level = 22, spellID = 6360, itemID = 16375 },
                { rank = 2, level = 34, spellID = 7813, itemID = 16376, cost = 8000 },
                { rank = 3, level = 46, spellID = 11784, itemID = 16377 },
                { rank = 4, level = 58, spellID = 11785, itemID = 16378, cost = 24000 },
            },
        },
        {
            key = "spell-lock", name = "Spell Lock",
            ranks = {
                { rank = 1, level = 36, spellID = 19244, itemID = 16388, cost = 9000 },
                { rank = 2, level = 52, spellID = 19647, itemID = 16389 },
            },
        },
        {
            key = "suffering", name = "Suffering",
            ranks = {
                { rank = 1, level = 24, spellID = 17735, itemID = 16363, cost = 3000 },
                { rank = 2, level = 36, spellID = 17750, itemID = 16364, cost = 9000 },
                { rank = 3, level = 48, spellID = 17751, itemID = 16365, cost = 14000 },
                { rank = 4, level = 60, spellID = 17752, itemID = 16366, cost = 26000 },
            },
        },
        {
            key = "tainted-blood", name = "Tainted Blood",
            ranks = {
                { rank = 1, level = 32, spellID = 19478, itemID = 16384, cost = 7000 },
                { rank = 2, level = 40, spellID = 19655, itemID = 16385, cost = 11000 },
                { rank = 3, level = 48, spellID = 19656, itemID = 16386, cost = 14000 },
                { rank = 4, level = 56, spellID = 19660, itemID = 16387, cost = 22000 },
            },
        },
        {
            key = "torment", name = "Torment",
            ranks = {
                { rank = 2, level = 20, spellID = 7809, itemID = 16346, cost = 2000 },
                { rank = 3, level = 30, spellID = 7810, itemID = 16347, cost = 6000 },
                { rank = 4, level = 40, spellID = 7811, itemID = 16348, cost = 11000 },
                { rank = 5, level = 50, spellID = 11774, itemID = 16349, cost = 15000 },
                { rank = 6, level = 60, spellID = 11775, itemID = 16350, cost = 26000 },
            },
        },
    }
end

SR.PET_DATA = function()
    return {
        {
            key = "arcane-resistance", name = "Arcane Resistance",
            ranks = {
                { rank = 1, level = 20, spellID = 24493, teachID = 24495, cost = 440 },
                { rank = 2, level = 30, spellID = 24497, teachID = 24508, cost = 1600 },
                { rank = 3, level = 40, spellID = 24500, teachID = 24509, cost = 3600 },
                { rank = 4, level = 50, spellID = 24501, teachID = 24510, cost = 7200 },
            },
        },
        {
            key = "fire-resistance", name = "Fire Resistance",
            ranks = {
                { rank = 1, level = 20, spellID = 23992, teachID = 24440, cost = 440 },
                { rank = 2, level = 30, spellID = 24439, teachID = 24441, cost = 1600 },
                { rank = 3, level = 40, spellID = 24444, teachID = 24463, cost = 3600 },
                { rank = 4, level = 50, spellID = 24445, teachID = 24464, cost = 7200 },
            },
        },
        {
            key = "frost-resistance", name = "Frost Resistance",
            ranks = {
                { rank = 1, level = 20, spellID = 24446, teachID = 24475, cost = 440 },
                { rank = 2, level = 30, spellID = 24447, teachID = 24476, cost = 1600 },
                { rank = 3, level = 40, spellID = 24448, teachID = 24477, cost = 3600 },
                { rank = 4, level = 50, spellID = 24449, teachID = 24478, cost = 7200 },
            },
        },
        {
            key = "great-stamina", name = "Great Stamina",
            ranks = {
                { rank = 1, level = 10, spellID = 4187, teachID = 4195 },
                { rank = 2, level = 12, spellID = 4188, teachID = 4196 },
                { rank = 3, level = 18, spellID = 4189, teachID = 4197, cost = 400 },
                { rank = 4, level = 24, spellID = 4190, teachID = 4198, cost = 1400 },
                { rank = 5, level = 30, spellID = 4191, teachID = 4199, cost = 1600 },
                { rank = 6, level = 36, spellID = 4192, teachID = 4200, cost = 2800 },
                { rank = 7, level = 42, spellID = 4193, teachID = 4201, cost = 4800 },
                { rank = 8, level = 48, spellID = 4194, teachID = 4202, cost = 6400 },
                { rank = 9, level = 54, spellID = 5041, teachID = 5048, cost = 8400 },
                { rank = 10, level = 60, spellID = 5042, teachID = 5049, cost = 10000 },
            },
        },
        {
            key = "growl", name = "Growl",
            ranks = {
                { rank = 2, level = 10, spellID = 14916, teachID = 14922 },
                { rank = 3, level = 20, spellID = 14917, teachID = 14923, cost = 440 },
                { rank = 4, level = 30, spellID = 14918, teachID = 14924, cost = 1600 },
                { rank = 5, level = 40, spellID = 14919, teachID = 14925, cost = 3600 },
                { rank = 6, level = 50, spellID = 14920, teachID = 14926, cost = 7200 },
                { rank = 7, level = 60, spellID = 14921, teachID = 14927, cost = 10000 },
            },
        },
        {
            key = "natural-armor", name = "Natural Armor",
            ranks = {
                { rank = 1, level = 10, spellID = 24545, teachID = 24547 },
                { rank = 2, level = 12, spellID = 24549, teachID = 24556 },
                { rank = 3, level = 18, spellID = 24550, teachID = 24557, cost = 400 },
                { rank = 4, level = 24, spellID = 24551, teachID = 24558, cost = 1400 },
                { rank = 5, level = 30, spellID = 24552, teachID = 24559, cost = 1600 },
                { rank = 6, level = 36, spellID = 24553, teachID = 24560, cost = 2800 },
                { rank = 7, level = 42, spellID = 24554, teachID = 24561, cost = 4800 },
                { rank = 8, level = 48, spellID = 24555, teachID = 24562, cost = 6400 },
                { rank = 9, level = 54, spellID = 24629, teachID = 24631, cost = 8400 },
                { rank = 10, level = 60, spellID = 24630, teachID = 24632, cost = 10000 },
            },
        },
        {
            key = "nature-resistance", name = "Nature Resistance",
            ranks = {
                { rank = 1, level = 20, spellID = 24492, teachID = 24494, cost = 440 },
                { rank = 2, level = 30, spellID = 24502, teachID = 24511, cost = 1600 },
                { rank = 3, level = 40, spellID = 24503, teachID = 24512, cost = 3600 },
                { rank = 4, level = 50, spellID = 24504, teachID = 24513, cost = 7200 },
            },
        },
        {
            key = "shadow-resistance", name = "Shadow Resistance",
            ranks = {
                { rank = 1, level = 20, spellID = 24488, teachID = 24490, cost = 440 },
                { rank = 2, level = 30, spellID = 24505, teachID = 24514, cost = 1600 },
                { rank = 3, level = 40, spellID = 24506, teachID = 24515, cost = 3600 },
                { rank = 4, level = 50, spellID = 24507, teachID = 24516, cost = 7200 },
            },
        },
    }
end
