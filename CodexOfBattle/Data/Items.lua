-- Shared item catalog for all Warrior specs: id -> name + where it comes from.
-- Sources follow the Wowhead Forever BiS guides; dungeon/boss mapping cross-checked against
-- the DungeonJournal loot tables. Add each item ONCE here, then reference its id from a spec file.
--
-- Faction-only items carry side = "Alliance"/"Horde". In a spec list give the entry a twin
-- (`horde = <id>` or `alliance = <id>`) and the addon shows the right one for your character;
-- a faction-only item without a twin is hidden for the other faction.
local _, ns = ...
local S = ns.S
local items = ns.ITEMS

local function I(id, name, src, extra)
    local t = { name = name, src = src }
    if extra then for k, v in pairs(extra) do t[k] = v end end
    items[id] = t
end

local ALLY = { side = "Alliance" }
local HORDE = { side = "Horde" }

---------------------------------------------------------------------------
-- Head
---------------------------------------------------------------------------
I(12640,  "Lionheart Helm",                  S.Craft("Blacksmithing"))
I(22411,  "Helm of the Executioner",         S.Drop("Stratholme: Undead", "Baron Rivendare"))
I(226869, "Faceguard of Heroism",            S.T05("Part 4: helm & chest"))
I(226860, "Crown of Heroism",                S.T05("Part 4: helm & chest"))
I(12620,  "Enchanted Thorium Helm",          S.Craft("Blacksmithing"))
I(287019, "Defias Enforcer's Mask",          S.Trash("Alcaz Prison"))
I(20521,  "Fury Visor",                      S.Quest("Voodoo Feathers", "Sunken Temple"))
I(12587,  "Eye of Rend",                     S.Drop("Upper Blackrock Spire", "Warchief Rend Blackhand"))
I(13404,  "Mask of the Unforgiven",          S.Drop("Stratholme: Living", "The Unforgiven"))
I(11735,  "Ragefury Eyepatch",               S.Drop("Blackrock Depths", "Hurley Blackbreath"))

---------------------------------------------------------------------------
-- Shoulders
---------------------------------------------------------------------------
I(226867, "Pauldrons of Heroism",            S.T05("Part 3: legs, shoulders & boots"))
I(287022, "Spaulders of Containment",        S.Trash("Alcaz Prison"))
I(12557,  "Ebonsteel Spaulders",             S.Drop("Blackrock Depths", "Princess Moira Bronzebeard"))
I(20517,  "Razorsteel Shoulders",            S.Quest("Voodoo Feathers", "Sunken Temple"))
I(272637, "Premier Mortarplate Shoulders",   S.PvP("10x Arathi Basin Mark of Honor + 6350 Honor", "Arathi Basin"), HORDE)
I(272741, "Premier Plate Pauldrons",         S.PvP("10x Arathi Basin Mark of Honor + 6350 Honor", "Arathi Basin"), ALLY)
I(250577, "Sentinel's Pauldrons",            S.Craft("Blacksmithing"))
I(22241,  "Dark Warder's Pauldrons",         S.Drop("Blackrock Depths", "Warder Stilgiss"))
I(271956, "Theramore Epaulets",              S.Rep("Theramore Expeditionary Force", "Exalted", "Darkspear Islands"), ALLY)
I(272106, "Darkspear Epaulets",              S.Rep("Darkspear Raiders", "Exalted", "Darkspear Islands"), HORDE)
I(12927,  "Truestrike Shoulders",            S.Drop("Upper Blackrock Spire", "Pyroguard Emberseer"))
I(275737, "Hermit's Pauldron",               S.Quest("Work Well Done", "Open World", "Ketharas"))
I(14503,  "Death's Clutch",                  S.Drop("Scholomance", "Ras Frostwhisper"))

---------------------------------------------------------------------------
-- Back
---------------------------------------------------------------------------
I(272415, "Stalwart Cloak",                  S.Reals(75))
I(272414, "Howler's Furs",                   S.Reals(75))
I(18511,  "Shifting Cloak",                  S.Craft("Leatherworking"))
I(13397,  "Stoneskin Gargoyle Cape",         S.Drop("Stratholme: Undead", "Stonespine"))
I(276737, "Cloak of the Tidemistress",       S.Drop("Alcaz Prison", "Tidemistress Ca'zass"))
I(13340,  "Cape of the Black Baron",         S.Drop("Stratholme: Undead", "Baron Rivendare"))
I(22337,  "Shroud of Domination",            S.Drop("Upper Blackrock Spire", "Lord Valthalak (summoned)"))
I(11626,  "Blackveil Cape",                  S.Drop("Blackrock Depths", "High Interrogator Gerstahn"))

---------------------------------------------------------------------------
-- Chest
---------------------------------------------------------------------------
I(12895,  "Breastplate of the Chromatic Flight", S.Quest("Breastplate of the Chromatic Flight", "Upper Blackrock Spire", "needs Chromatic Carapace from Gyth"))
I(226862, "Breastplate of Heroism",          S.T05("Part 4: helm & chest"))
I(11726,  "Savage Gladiator Chain",          S.Drop("Blackrock Depths", "Gorosh the Dervish"))
I(226872, "Chestguard of Heroism",           S.T05("Part 4: helm & chest"))
I(280073, "Burnished Pridescales",           S.Drop("Blackmaw Hold", "Unbound Spirit"))
I(15413,  "Ornate Adamantium Breastplate",   S.Quest("In Dreams", "Open World", "Western Plaguelands; excludes Mark of Fordring"))
I(252484, "Timbermaw Tunic",                 S.Craft("Leatherworking"))
I(252483, "Dawn Armor",                      S.Craft("Leatherworking"))
I(13944,  "Tombstone Breastplate",           S.Drop("Scholomance", "Darkmaster Gandling"))

---------------------------------------------------------------------------
-- Wrists
---------------------------------------------------------------------------
I(226865, "Wristguards of Heroism",          S.T05("Part 1: wrists"))
I(21996,  "Bracers of Heroism",              S.T05("Part 1: wrists (DPS version)"))
I(12936,  "Battleborn Armbraces",            S.Drop("Upper Blackrock Spire", "Warchief Rend Blackhand"))
I(280010, "Gargantuan Wristguards",          S.Drop("Shaper's Terrace", "Titanosaur"))
I(13400,  "Vambraces of the Sadist",         S.Drop("Stratholme: Living", "Timmy the Cruel"))
I(280061, "Spike Crested Bracers",           S.Drop("Blackmaw Hold", "Bonesnout the Unbroken"))
I(19578,  "Berserker Bracers",               S.Rep("Silverwing Sentinels / Warsong Outriders", "Exalted", "Warsong Gulch"))
I(18375,  "Bracers of the Eclipse",          S.Drop("Dire Maul: West", "Prince Tortheldrin"))

---------------------------------------------------------------------------
-- Hands
---------------------------------------------------------------------------
I(226870, "Handguards of Heroism",           S.T05("Part 2: belt & gloves"))
I(226861, "Gauntlets of Heroism",            S.T05("Part 2: belt & gloves (DPS version)"))
I(14551,  "Edgemaster's Handguards",         S.BoE("World BoE - Auction House"))
I(13162,  "Reiver Claws",                    S.Drop("Lower Blackrock Spire", "Overlord Wyrmthalak"))
I(280086, "Octofinger Gauntlets",            S.Drop("Blackmaw Hold", "Tunnelweb Matriarch"))
I(12639,  "Stronghold Gauntlets",            S.Craft("Blacksmithing"))
I(867,    "Gloves of Holy Might",            S.BoE("World BoE - Auction House"))
I(15063,  "Devilsaur Gauntlets",             S.Craft("Leatherworking"))
I(271940, "Theramore Gauntlets",             S.Rep("Theramore Expeditionary Force", "Exalted", "Darkspear Islands"), ALLY)
I(272095, "Raider Gauntlets",                S.Rep("Darkspear Raiders", "Exalted", "Darkspear Islands"), HORDE)
I(18722,  "Death Grips",                     S.Drop("Stratholme: Undead", "Magistrate Barthilas"))
I(19049,  "Timbermaw Brawlers",              S.Craft("Leatherworking"))

---------------------------------------------------------------------------
-- Waist
---------------------------------------------------------------------------
I(272403, "Valiant's Waistguard",            S.Reals(100))
I(276742, "Girdle of Extracted Answers",     S.Drop("Alcaz Prison", "The Questioner"))
I(13142,  "Brigam Girdle",                   S.Drop("Upper Blackrock Spire", "General Drakkisath"))
I(226866, "Waistguard of Heroism",           S.T05("Part 2: belt & gloves"))
I(13502,  "Handcrafted Mastersmith Girdle",  S.Drop("Upper Blackrock Spire", "Goraluk Anvilcrack"))
I(20041,  "Highlander's Plate Girdle",       S.Rep("The League of Arathor", "Honored", "Arathi Basin"), ALLY)
I(20204,  "Defiler's Plate Girdle",          S.Rep("The Defilers", "Honored", "Arathi Basin"), HORDE)
I(13959,  "Omokk's Girth Restrainer",        S.Quest("Maxwell's Mission / Warlord's Command", "Lower Blackrock Spire"))
I(272791, "Premier Knight-Captain's Plate Girdle", S.PvP("Honor rank 9 reward", "PvP Honor Ranks"), ALLY)
I(272512, "Premier Legionnaire's Mortarplate Girdle", S.PvP("Honor rank 9 reward", "PvP Honor Ranks"), HORDE)

---------------------------------------------------------------------------
-- Legs
---------------------------------------------------------------------------
I(13498,  "Handcrafted Mastersmith Leggings", S.Drop("Upper Blackrock Spire", "Goraluk Anvilcrack"))
I(22672,  "Sentinel's Plate Legguards",      S.Rep("Silverwing Sentinels", "Exalted", "Warsong Gulch"), ALLY)
I(22651,  "Outrider's Plate Legguards",      S.Rep("Warsong Outriders", "Exalted", "Warsong Gulch"), HORDE)
I(226868, "Legguards of Heroism",            S.T05("Part 3: legs, shoulders & boots"))
I(280024, "Legplates of Reinforced Crystal", S.Drop("Shaper's Terrace", "Nanaya"))
I(22328,  "Legplates of Vigilance",          S.Drop("Stratholme: Living", "Jarien and Sothos (summoned)"))
I(15062,  "Devilsaur Leggings",              S.Craft("Leatherworking"))
I(226859, "Legplates of Heroism",            S.T05("Part 3: legs, shoulders & boots (DPS version)"))
I(12963,  "Blademaster Leggings",            S.Drop("Upper Blackrock Spire", "The Beast"))

---------------------------------------------------------------------------
-- Feet
---------------------------------------------------------------------------
I(287033, "Furbolg Berserker's Boots",       S.Trash("Blackmaw Hold", "BoE, rare - check the AH"))
I(226871, "Sabatons of Heroism",             S.T05("Part 3: legs, shoulders & boots"))
I(13259,  "Ribsteel Footguards",             S.Drop("Lower Blackrock Spire", "Urok Doomhowl"))
I(13070,  "Sapphiron's Scale Boots",         S.BoE("World drop - Auction House"))
I(18521,  "Grimy Metal Boots",               S.Drop("Dire Maul: North", "King Gordok"))
I(21995,  "Boots of Heroism",                S.T05("Part 3: legs, shoulders & boots (DPS version)"))
I(226857, "Battleboots of Heroism",          S.T05("Part 3: legs, shoulders & boots"))
I(272477, "Premier Mortarplate Boots",       S.PvP("10x Darkspear Islands Mark of Honor + 7500 Honor", "Darkspear Islands"), HORDE)
I(272716, "Premier Plate Boots",             S.PvP("10x Darkspear Islands Mark of Honor + 7500 Honor", "Darkspear Islands"), ALLY)
I(14616,  "Bloodmail Boots",                 S.Drop("Scholomance", "several bosses (Malicia, Krastinov, Polkelt, Ravenian, Barovs)"))
I(12555,  "Battlechaser's Greaves",          S.Trash("Blackrock Depths"))
I(13967,  "Windreaver Greaves",              S.Drop("Scholomance", "Kirtonos the Herald"))

---------------------------------------------------------------------------
-- Neck
---------------------------------------------------------------------------
I(19491,  "Amulet of the Darkmoon",          S.Darkmoon("1200 tickets"))
I(22150,  "Beads of Ogre Might",             S.T05("Falrin's Vendetta: 25 Ogre Warbeads (Dire Maul / Blackrock Spire ogres)"))
I(15411,  "Mark of Fordring",                S.Quest("In Dreams", "Open World", "Western Plaguelands; excludes Ornate Adamantium Breastplate"))
I(275736, "Horn of Ve'han",                  S.Quest("Work Well Done", "Open World", "Ketharas"))
I(17044,  "Will of the Martyr",              S.Quest("Aurius' Reckoning", "Stratholme: Undead"))
I(13091,  "Medallion of Grand Marshal Morris", S.BoE("World BoE - Auction House"))
I(11933,  "Imperial Jewel",                  S.Drop("Blackrock Depths", "Emperor Dagran Thaurissan"))
I(12929,  "Emberfury Talisman",              S.Drop("Upper Blackrock Spire", "Pyroguard Emberseer"))

---------------------------------------------------------------------------
-- Rings
---------------------------------------------------------------------------
I(19325,  "Don Julio's Band",                S.Rep("Stormpike Guard / Frostwolf Clan", "Exalted", "Alterac Valley"))
I(272408, "Cutthroat's Signet",              S.Reals(75))
I(17713,  "Blackstone Ring",                 S.Drop("Maraudon", "Princess Theradras"))
I(12548,  "Magni's Will",                    S.Quest("The Princess's Surprise", "Blackrock Depths"), ALLY)
I(13098,  "Painweaver Band",                 S.Drop("Upper Blackrock Spire", "General Drakkisath"))
I(2246,   "Myrmidon's Signet",               S.BoE("World BoE - Auction House"))
I(13373,  "Band of Flesh",                   S.Drop("Stratholme: Undead", "Ramstein the Gorger"))
I(280015, "Venomvessel Ring",                S.Drop("Shaper's Terrace", "Venomridge"))
I(260216, "Ouroboros Ring",                  S.Quest("Blackmaw Reclamation", "Blackmaw Hold", "bring Varrox Bleakhoof's head"))
I(22255,  "Magma Forged Band",               S.Drop("Blackrock Depths", "Secret Safe (Black Vault)"))

---------------------------------------------------------------------------
-- Trinkets
---------------------------------------------------------------------------
I(272437, "Adaptive Combat Assistant",       S.Reals(125))
I(18466,  "Royal Seal of Eldre'Thalas",      S.Quest("Codex of Defense", "Dire Maul: North", "warrior book turn-in"))
I(22321,  "Heart of Wyrmthalak",             S.Drop("Lower Blackrock Spire", "Overlord Wyrmthalak"))
I(19289,  "Darkmoon Card: Maelstrom",        S.Darkmoon("Elementals Deck turn-in"))
I(272440, "Defender's Grip Stabilizer",      S.Reals(125))
I(280065, "Behemoth Bones",                  S.Drop("Blackmaw Hold", "Blackmaw Behemoth"))
I(11815,  "Hand of Justice",                 S.Drop("Blackrock Depths", "Emperor Dagran Thaurissan"))
I(13965,  "Blackhand's Breadth",             S.Quest("General Drakkisath's Demise / For The Horde!", "Upper Blackrock Spire"))
I(14557,  "The Lion Horn of Stormwind",      S.BoE("World BoE - Auction House"))
I(11810,  "Force of Will",                   S.Drop("Blackrock Depths", "General Angerforge"))
I(20071,  "Talisman of Arathor",             S.Rep("The League of Arathor", "Friendly", "Arathi Basin"), ALLY)
I(20072,  "Defiler's Talisman",              S.Rep("The Defilers", "Friendly", "Arathi Basin"), HORDE)
I(13209,  "Seal of the Dawn",                S.Quest("The Active Agent", "Stratholme: Undead"))
I(13382,  "Cannonball Runner",               S.Drop("Stratholme: Living", "Cannon Master Willey"))
I(260205, "Highborne Research Tablet",       S.Quest("Your Final Reward", "Open World", "Saria, level 55 chain"))

---------------------------------------------------------------------------
-- One-hand weapons
---------------------------------------------------------------------------
I(11684,  "Ironfoe",                         S.Drop("Blackrock Depths", "Emperor Dagran Thaurissan"))
I(13952,  "Iceblade Hacker",                 S.Drop("Scholomance", "Ras Frostwhisper"))
I(22384,  "Persuader",                       S.Craft("Blacksmithing"))
I(12590,  "Felstriker",                      S.Drop("Upper Blackrock Spire", "Warchief Rend Blackhand"))
I(15806,  "Mirah's Song",                    S.Quest("Kirtonos the Herald", "Scholomance"))
I(280022, "Scaleguard Scimitar",             S.Drop("Shaper's Terrace", "Direhorn Matriarch"))
I(12940,  "Dal'Rend's Sacred Charge",        S.Drop("Upper Blackrock Spire", "Warchief Rend Blackhand"))
I(12939,  "Dal'Rend's Tribal Guardian",      S.Drop("Upper Blackrock Spire", "Warchief Rend Blackhand"))
I(280012, "Talon of Tor'Rel",                S.Drop("Shaper's Terrace", "Izha'Rel and Tor'Rel"))
I(2244,   "Krol Blade",                      S.BoE("World BoE - Auction House"))
I(17705,  "Thrash Blade",                    S.Quest("Corruption of Earth and Seed", "Maraudon"))
I(280029, "Cinderedge Crescent",             S.Drop("Shaper's Terrace", "Cinder (also Vitrix)"))
I(19104,  "Stormstrike Hammer",              S.Rep("Stormpike Guard", "Revered", "Alterac Valley"), ALLY)
I(19103,  "Frostbite",                       S.Rep("Frostwolf Clan", "Revered", "Alterac Valley"), HORDE)
I(6622,   "Sword of Zeal",                   S.BoE("World BoE - Auction House"))
I(13361,  "Skullforge Reaver",               S.Drop("Stratholme: Undead", "Baron Rivendare"))
I(871,    "Flurry Axe",                      S.BoE("World BoE - Auction House"))

---------------------------------------------------------------------------
-- Two-hand weapons
---------------------------------------------------------------------------
I(647,    "Destiny",                         S.BoE("World BoE - Auction House"))
I(12592,  "Blackblade of Shahram",           S.Drop("Upper Blackrock Spire", "General Drakkisath"))
I(13505,  "Runeblade of Baron Rivendare",    S.Drop("Stratholme: Undead", "Baron Rivendare"))
I(19323,  "The Unstoppable Force",           S.Rep("Stormpike Guard / Frostwolf Clan", "Exalted", "Alterac Valley"))
I(1263,   "Brain Hacker",                    S.BoE("World BoE - Auction House"))
I(18520,  "Barbarous Blade",                 S.Drop("Dire Maul: North", "King Gordok"))
I(13163,  "Relentless Scythe",               S.Drop("Lower Blackrock Spire", "Overlord Wyrmthalak"))
I(19106,  "Ice Barbed Spear",                S.Quest("Hero of the Stormpike / Hero of the Frostwolf", "Alterac Valley"))
I(280056, "Flameslash Crescent",             S.Drop("Blackmaw Hold", "Impaan the Imprisoner"))

---------------------------------------------------------------------------
-- Shields
---------------------------------------------------------------------------
I(19321,  "The Immovable Object",            S.Rep("Stormpike Guard / Frostwolf Clan", "Exalted", "Alterac Valley"))
I(1169,   "Blackskull Shield",               S.BoE("World BoE - Auction House"))
I(18696,  "Intricately Runed Shield",        S.Drop("Scholomance", "Ras Frostwhisper"))
I(18673,  "Avalanchion's Stony Hide",        S.World("Avalanchion - summoned elite, Azshara"))
I(280063, "Bloodfur Bulwark",                S.Drop("Blackmaw Hold", "Withermaw"))
I(18499,  "Barrier Shield",                  S.Drop("Dire Maul: North", "Gordok Tribute (Mizzle the Crafty)"))
I(12602,  "Draconian Deflector",             S.Drop("Upper Blackrock Spire", "General Drakkisath"))

---------------------------------------------------------------------------
-- Ranged
---------------------------------------------------------------------------
I(18323,  "Satyr's Bow",                     S.Drop("Dire Maul: East", "Zevrim Thornhoof"))
I(280020, "Deep Jungle Rifle",               S.Drop("Shaper's Terrace", "Thunderhoof"))
I(19107,  "Bloodseeker",                     S.Quest("Hero of the Stormpike / Hero of the Frostwolf", "Alterac Valley"))
I(12651,  "Blackcrow",                       S.Drop("Lower Blackrock Spire", "Shadow Hunter Vosh'gajin"))
I(280083, "Truesight Rifle",                 S.Drop("Blackmaw Hold", "Sabella No-Eyes"))
I(16996,  "Gorewood Bow",                    S.Quest("The Scarlet Oracle, Demetria", "Open World", "Eastern Plaguelands"))
I(2100,   "Precisely Calibrated Boomstick",  S.BoE("World BoE - Auction House"))
