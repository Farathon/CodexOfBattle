-- Shared item catalog for all Warrior specs: id -> name + where it comes from.
-- Sources follow the Wowhead and Icy Veins Forever BiS guides; dungeon/boss mapping cross-checked against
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
I(272791, "Premier Knight-Captain's Plate Girdle", S.PvP("Rank 8: Premier Emboldened Belt Seal + 1500 Honor + Premier Plate Girdle", "PvP Honor Ranks"), ALLY)
I(272512, "Premier Legionnaire's Mortarplate Girdle", S.PvP("Rank 8: Premier Emboldened Belt Seal + 1500 Honor + Premier Mortarplate Girdle", "PvP Honor Ranks"), HORDE)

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
I(19287,  "Darkmoon Card: Heroism",          S.Darkmoon("Warlords Deck turn-in"))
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
I(14555,  "Alcor's Sunrazor",               S.BoE("World BoE - Auction House"))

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

---------------------------------------------------------------------------
-- Added with the Icy Veins guides (drop sources cross-checked with DungeonJournal)
---------------------------------------------------------------------------
-- Armor
I(11746,  "Golem Skull Helm",                S.Drop("Blackrock Depths", "Magmus"))
I(13166,  "Slamshot Shoulders",              S.Drop("Lower Blackrock Spire", "Highlord Omokk"))
I(16733,  "Spaulders of Valor",              S.Drop("Upper Blackrock Spire", "Warchief Rend Blackhand"))
I(12082,  "Wyrmhide Spaulders",              S.Quest("A Taste of Flame", "Blackrock Depths", "kill Bael'Gar and capture his essence"))
I(18495,  "Redoubt Cloak",                   S.Drop("Dire Maul: North", "Gordok Tribute (Mizzle the Crafty)"))
I(10845,  "Warrior's Embrace",               S.Drop("Sunken Temple", "Avatar of Hakkar"))
I(18503,  "Kromcrush's Chestplate",          S.Drop("Dire Maul: North", "Captain Kromcrush"))
I(13951,  "Vigorsteel Vambraces",            S.Drop("Scholomance", "Darkmaster Gandling"))
I(226863, "Bracers of Heroism",              S.T05("Part 1: wrists"))
I(16735,  "Bracers of Valor",                S.Drop("Lower Blackrock Spire", "Quartermaster Zigris", "BoE - also trash and the AH"))
I(14525,  "Boneclenched Gauntlets",          S.Drop("Scholomance", "Ras Frostwhisper"))
I(16737,  "Gauntlets of Valor",              S.Drop("Stratholme: Undead", "Ramstein the Gorger", "BoE - also on the AH"))
I(13963,  "Voone's Vice Grips",              S.Quest("Maxwell's Mission / Warlord's Command", "Lower Blackrock Spire"))
I(13957,  "Gargoyle Slashers",               S.Drop("Scholomance", "Kirtonos the Herald"))
I(16736,  "Belt of Valor",                   S.Trash("Stratholme: Undead", "BoE - also on the AH"))
I(19044,  "Might of the Timbermaw",          S.Craft("Leatherworking"))
I(226864, "Belt of Heroism",                 S.T05("Part 2: belt & gloves (DPS version)"))
I(14554,  "Cloudkeeper Legplates",           S.BoE("World BoE - Auction House"))
I(18690,  "Wraithplate Leggings",            S.Drop("Scholomance", "Jandice Barov"))
I(12935,  "Warmaster Legguards",             S.Drop("Upper Blackrock Spire", "Warchief Rend Blackhand"))
I(16732,  "Legplates of Valor",              S.Drop("Stratholme: Undead", "Baron Rivendare"))
I(13381,  "Master Cannoneer Boots",          S.Drop("Stratholme: Living", "Cannon Master Willey"))
I(16734,  "Boots of Valor",                  S.Drop("Scholomance", "Kirtonos the Herald"))
I(11787,  "Shalehusk Boots",                 S.Drop("Blackrock Depths", "Panzor the Invincible (rare spawn)"))
-- Jewelry & trinkets
I(13177,  "Talisman of Evasion",             S.Drop("Lower Blackrock Spire", "War Master Voone"))
I(272409, "Ring of Awareness",               S.Reals(75))
I(11669,  "Naglering",                       S.Drop("Blackrock Depths", "Golem Lord Argelmach"))
I(18500,  "Tarnished Elven Ring",            S.Drop("Dire Maul: North", "Gordok Tribute (Mizzle the Crafty)"))
I(270275, "Cleansed Vilebranch Medallion",   S.Quest("Saving Sharpbeak", "Open World", "The Hinterlands"), ALLY)
I(19120,  "Rune of the Guard Captain",       S.Quest("Job Opening: Guard Captain of Revantusk Village", "Open World", "The Hinterlands"), HORDE)
I(18370,  "Vigilance Charm",                 S.Drop("Dire Maul: West", "Immol'thar"))
I(280032, "Bolt's Charged Eyeball",          S.Drop("Shaper's Terrace", "Bolt (also Vitrix)"))
-- Weapons & shields
I(12798,  "Annihilator",                     S.Craft("Blacksmithing"))
I(18376,  "Timeworn Mace",                   S.Drop("Dire Maul: West", "Prince Tortheldrin"))
I(13368,  "Bonescraper",                     S.Drop("Stratholme: Undead", "Baron Rivendare"))
I(12784,  "Arcanite Reaper",                 S.Craft("Blacksmithing"))
I(1168,   "Skullflame Shield",               S.BoE("World BoE - Auction House"))
I(13375,  "Crest of Retribution",            S.Drop("Stratholme: Undead", "Ramstein the Gorger"))
I(18738,  "Carapace Spine Crossbow",         S.Drop("Stratholme: Undead", "Nerub'enkan"))

---------------------------------------------------------------------------
-- Phase 1 raids: Onyxia's Lair, Hyjal Summit, Barrow Deeps (Wowhead raid BiS lists since 2026-12-15, Icy Veins raid
-- sets since 2026-12-17). Boss loot cross-checked with DungeonJournal Systems/Raids.lua, which decides (2026-12-28: it
-- lists every raid drop below).
---------------------------------------------------------------------------
-- Tier 1 (Battlegear / Battleplate of Glory): bosses drop a Corrupted ... of the Harbinger token
-- (Warrior, Shaman, Warlock), turned in with two dungeon items at Loren Ravenlock, Mount Hyjal.
local TOK_HEAD     = { "Corrupted Helm of the Harbinger",       279033, "Onyxia's Lair", "Onyxia",
                       "token quest needs the Eye of Blackhand + Eye of Drakkisath (UBRS)" }
local TOK_SHOULDER = { "Corrupted Pauldrons of the Harbinger",  279030, "Hyjal Summit", "Kathris the Haunted",
                       "token quest needs the Mantle of the Grand Crusader + Shattered Pauldron of Rivendare (Stratholme)" }
local TOK_CHEST    = { "Corrupted Chestguard of the Harbinger", 279026, "Hyjal Summit", "The Wild King",
                       "token quest needs the Direhorn Matriarch's Heart + Stone Heart of the Watcher (Shaper's Terrace)" }
local TOK_HANDS    = { "Corrupted Gloves of the Harbinger",     279036, "Barrow Deeps", "Ravus and Darlissa",
                       "token quest needs the Blood of Immol'thar (Dire Maul: West)" }
local TOK_LEGS     = { "Corrupted Leggings of the Harbinger",   279039, "Barrow Deeps", "Sonya Darkhallow",
                       "token quest needs the Crown Jewels of Eldre'Thalas (Gordok tribute, Dire Maul: North)" }
local TOK_FEET     = { "Corrupted Boots of the Harbinger",      279042, "Hyjal Summit", "Tracker Stillwind",
                       "token quest needs an Everfrost Sample + Gandling's Signet Ring (Scholomance)" }
local function T(tok) return S.Tier(tok[1], tok[2], tok[3], tok[4], tok[5]) end

I(280910, "Greathelm of Glory",              T(TOK_HEAD))
I(280904, "Helm of Glory",                   T(TOK_HEAD))
I(280909, "Pauldrons of Glory",              T(TOK_SHOULDER))
I(280903, "Shoulders of Glory",              T(TOK_SHOULDER))
I(280902, "Breastplate of Glory",            T(TOK_CHEST))
I(280908, "Chestguard of Glory",             T(TOK_CHEST))
I(280905, "Handguards of Glory",             T(TOK_HANDS))
I(280899, "Gauntlets of Glory",              T(TOK_HANDS))
I(280907, "Legguards of Glory",              T(TOK_LEGS))
I(280901, "Legplates of Glory",              T(TOK_LEGS))
I(280906, "Sabatons of Glory",               T(TOK_FEET))
I(280900, "Greaves of Glory",                T(TOK_FEET))

-- Armor
I(278488, "Thaloruun, Crown of the Wild King", S.Drop("Hyjal Summit", "The Wild King"))
I(278315, "Helm of the Unbreakable",         S.Drop("Hyjal Summit", "Elder Minderel"))
I(278258, "Greathelm of the Colossus",       S.Drop("Hyjal Summit", "Time-Lost Battalion"))
I(278297, "Thundercrest Pauldrons",          S.Drop("Hyjal Summit", "Sylvestris Dusksong"))
I(278410, "Spaulders of the King's Hunt",    S.Drop("Hyjal Summit", "Tracker Stillwind"))
I(278915, "Pauldrons of Shattered Summits",  S.Drop("Barrow Deeps", "Umbrinoth"))
I(278421, "Spaulders of Lost Paths",         S.Drop("Hyjal Summit", "Old Gloomlurker"))
I(278412, "Cloak of the Unerring",           S.Drop("Hyjal Summit", "Tracker Stillwind"))
I(278550, "Regent's Veil",                   S.Drop("Onyxia's Lair", "Onyxia"))
I(18204,  "Eskhandar's Pelt",                S.Drop("Barrow Deeps", "Chillhowl"))
I(278215, "Drape of the Black Thorn",         S.Drop("Hyjal Summit", "Bandalar"))
I(278446, "Cloak of the Verdant Conclave",   S.Drop("Hyjal Summit", "Mave Whisperwind (Council of Thorns)"))
I(278962, "Omenfur Pelt",                    S.Drop("Barrow Deeps", "Elder Tangleclaw"))
I(278979, "Warden's Resolve",                S.Drop("Barrow Deeps", "Sonya Darkhallow"))
I(279486, "Dynastic Breastplate",            S.Drop("Hyjal Summit", "Ancient of Decay"))
I(278509, "Vest of the Lightless Sky",       S.Drop("Hyjal Summit", "Bandalar"))
I(278935, "Scarletfang Vest",                S.Drop("Barrow Deeps", "Khalith the Dreadspinner"))
I(278452, "Warplate of Burden",              S.Drop("Hyjal Summit", "Nythus the Dreambound"))
I(278549, "Bracers of Royal Authority",      S.Drop("Onyxia's Lair", "Onyxia"))
I(278322, "Bearclaw Bracers",                S.Drop("Hyjal Summit", "Elder Minderel"))
I(278445, "Vambraces of Bound Spirit",       S.Drop("Hyjal Summit", "Kathris the Haunted"))
I(278977, "Nightwarden Bindings",            S.Drop("Barrow Deeps", "Sonya Darkhallow"))
I(278948, "Destructive Bindings",            S.Drop("Barrow Deeps", "Umbrinoth"))
I(278507, "Dream Prison Shackles",           S.Drop("Hyjal Summit", "Nythus the Dreambound"))
I(279503, "Talons of the Iron Raven",        S.Drop("Barrow Deeps", "Sonya Darkhallow"))
I(279493, "Chillhowl's Dominion",            S.Drop("Barrow Deeps", "Chillhowl"))
I(278239, "Grips of Fading Life",            S.Drop("Hyjal Summit", "Ancient of Decay"))
I(280209, "Gloves of Stolen Divinity",       S.Drop("Hyjal Summit", "The Wild King"))
I(278537, "Great-Horn Gauntlets",            S.Drop("Hyjal Summit", "Sylvestris Dusksong"))
I(278303, "Shattering Star Girdle",          S.Drop("Hyjal Summit", "Anara Chillwind"))
I(278308, "Moonsplitter Cord",               S.Drop("Hyjal Summit", "Anara Chillwind"))
I(278240, "Rootbound Girdle",                S.Drop("Hyjal Summit", "Ancient of Decay"))
I(278513, "Belt of Fallen Kingdoms",         S.Drop("Hyjal Summit", "Bandalar"))
I(279517, "Frost Giant Belt",                S.Trash("Hyjal Summit"))
I(278965, "Lover's Guile",                   S.Drop("Barrow Deeps", "Ravus and Darlissa"))
I(278616, "Winterhide Cinch",                S.Drop("Barrow Deeps", "Chillhowl"))
I(278920, "Talusguard Legplates",            S.Drop("Barrow Deeps", "Amethrax"))
I(279265, "Azerothium Legplates",            S.Craft("Blacksmithing", "plans drop from Barrow Deeps trash"))
I(278932, "Undertow Legplates",              S.Drop("Barrow Deeps", "Well of Sorrow"))
I(278486, "Mortal King Legguards",           S.Drop("Hyjal Summit", "The Wild King"))
I(278961, "Earthshaker Sabatons",            S.Drop("Barrow Deeps", "Elder Tangleclaw"))
I(278439, "Monolith Sabatons",               S.Drop("Hyjal Summit", "Gharalis the Abyssal"))
I(278459, "Direclaw Greaves",                S.Drop("Hyjal Summit", "Lady Starsong (Council of Thorns)"))
I(278919, "Pulsewalker Boots",               S.Drop("Barrow Deeps", "Amethrax"))
I(278930, "Stillwater Striders",             S.Drop("Barrow Deeps", "Well of Sorrow"))
I(278214, "Rootbreaker Boots",               S.Drop("Hyjal Summit", "Bandalar"))
-- Jewelry & trinkets
I(278475, "Gorget of Remorse",               S.Drop("Hyjal Summit", "Nythus the Dreambound"))
I(278538, "Oath of Elune",                   S.Drop("Hyjal Summit", "Anara Chillwind"))
I(279498, "Locket of Forbidden Love",        S.Drop("Barrow Deeps", "Ravus and Darlissa", "very rare drop"))
I(18205,  "Eskhandar's Collar",              S.Drop("Onyxia's Lair", "Onyxia"))
I(278323, "Great Bear's Mark",               S.Drop("Hyjal Summit", "Elder Minderel"))
I(278933, "Riptide Pendant",                 S.Drop("Barrow Deeps", "Well of Sorrow"))
I(278271, "Seed of Unreason",                S.Drop("Hyjal Summit", "Ancient of Decay"))
I(278980, "Hunter's Trophy",                 S.Drop("Barrow Deeps", "Sonya Darkhallow"))
I(278298, "Skywarden Pendant",               S.Drop("Hyjal Summit", "Sylvestris Dusksong"))
I(18404,  "Onyxia Tooth Pendant",            S.Quest("Victory for the Horde / Victory for the Alliance", "Onyxia's Lair", "hand in the Head of Onyxia"))
I(278426, "Gloomrunner's Ring",              S.Drop("Hyjal Summit", "Old Gloomlurker"))
I(278269, "Basaltus' Seal",                  S.Drop("Hyjal Summit", "Time-Lost Battalion"))
I(278311, "Ring of Last Light",              S.Drop("Hyjal Summit", "Anara Chillwind"))
I(280212, "Band of Fallen Ambition",         S.Drop("Hyjal Summit", "The Wild King"))
I(278921, "Ring of Violet Diamonds",         S.Drop("Barrow Deeps", "Amethrax"))
I(278506, "Ring of Root and Star",           S.Drop("Hyjal Summit", "Council of Thorns"))
I(275984, "Warden's Signet of Vigilance",    S.Rep("The Watchers", "Exalted", "Barrow Deeps", "Nelanna Keeneye, Winterspring"))
I(278433, "Loop of Lingering Echoes",        S.Drop("Hyjal Summit", "Gharalis the Abyssal"))
I(278945, "The Uncertain Circle",            S.Drop("Barrow Deeps", "Del'lynar Songwood"))
I(275981, "Warden's Signet of Ferocity",     S.Rep("The Watchers", "Exalted", "Barrow Deeps", "Nelanna Keeneye, Winterspring"))
I(278208, "Seed of Eternity",                S.Drop("Hyjal Summit", "Bandalar"))
I(280573, "Right Tusk of Umbrinoth",         S.Drop("Barrow Deeps", "Umbrinoth"))
I(278487, "Wild God's Favor",                S.Drop("Hyjal Summit", "The Wild King"))
-- Weapons & shields
I(280207, "Amalgamation Splitter",           S.Drop("Hyjal Summit", "The Wild King"))
I(18348,  "Quel'Serrar",                     S.Quest("The Forging of Quel'Serrar", "Onyxia's Lair", "starts with Nostro's Compendium, a rare Dire Maul drop"))
I(17068,  "Deathbringer",                    S.Drop("Onyxia's Lair", "Onyxia"))
I(18202,  "Eskhandar's Left Claw",          S.Drop("Hyjal Summit", "Bandalar"))
I(278224, "Yjn'raathma, Sword of the Still Wind", S.Drop("Hyjal Summit", "Tracker Stillwind"))
I(278217, "Wyr'raendor, the Rotcleaver",     S.Drop("Hyjal Summit", "Ancient of Decay"))
I(276786, "Quel'Shalla, the Perfect Darkness", S.Quest("The Darkened Glaive", "Barrow Deeps", "starts with Sonya's Darkened Glaive from Sonya Darkhallow"))
I(278220, "Stormwraith's Talon",             S.Drop("Hyjal Summit", "Sylvestris Dusksong"))
I(17075,  "Vis'kag the Bloodletter",         S.Drop("Onyxia's Lair", "Onyxia"))
I(278227, "Dreadmire Hatchet",               S.Drop("Hyjal Summit", "Old Gloomlurker"))
I(278218, "Rumination",                      S.Drop("Hyjal Summit", "Time-Lost Battalion"))
I(279259, "Ironwood Blade",                  S.Craft("Blacksmithing", "plans drop from Barrow Deeps trash"))
I(278658, "Crystalline Rampart",             S.Drop("Barrow Deeps", "Amethrax"))
I(279262, "Evergreen Shield",                S.Craft("Blacksmithing", "plans drop from Barrow Deeps trash"))
I(278992, "Barrow Bastion",                  S.Trash("Barrow Deeps"))
I(278540, "Starlight Throwing Knives",       S.Drop("Hyjal Summit", "Anara Chillwind"))
I(278478, "Temerabor, Greatsword of Reckoning", S.Drop("Hyjal Summit", "The Wild King"))
I(278678, "Drazhuul, Harvester of Empires",  S.Drop("Barrow Deeps", "Umbrinoth"))
I(278661, "Hexcalibur",                      S.Drop("Barrow Deeps", "Well of Sorrow"))
I(280206, "Abysswalker Greathammer",         S.Drop("Hyjal Summit", "Gharalis the Abyssal"))
I(278669, "Blackmaw Chopper",                S.Drop("Barrow Deeps", "Elder Tangleclaw"))
I(278260, "Wraithfang Knives",               S.Drop("Hyjal Summit", "Time-Lost Battalion"))
I(228165, "Dragonslayer's Javelin",          S.Drop("Onyxia's Lair", "Onyxia"))
I(278216, "Bulwark of Lost Seasons",         S.Drop("Hyjal Summit", "Ancient of Decay"))
I(278666, "Crystalstring Hornbow",           S.Drop("Barrow Deeps", "Chillhowl"))

---------------------------------------------------------------------------
-- PvP pieces from the Wowhead 2026-12 lists (costs from DungeonJournal Data/PvPRewards.lua)
---------------------------------------------------------------------------
I(272787, "Premier Field Marshal's Plate Helm", S.PvP("Rank 13: Premier Emboldened Head Seal + 2650 Honor + Premier Plate Helm", "PvP Honor Ranks"), ALLY)
I(272507, "Premier Warlord's Mortarplate Headpiece", S.PvP("Rank 13: Premier Emboldened Head Seal + 2650 Honor + Premier Mortarplate Headguard", "PvP Honor Ranks"), HORDE)
I(272789, "Premier Marshal's Plate Shoulderguards", S.PvP("Rank 12: Premier Emboldened Shoulder Seal + 2250 Honor + Premier Plate Pauldrons", "PvP Honor Ranks"), ALLY)
I(272509, "Premier General's Mortarplate Shoulders", S.PvP("Rank 12: Premier Emboldened Shoulder Seal + 2250 Honor + Premier Mortarplate Shoulders", "PvP Honor Ranks"), HORDE)
I(272786, "Premier Field Marshal's Plate Armor", S.PvP("Rank 13: Premier Emboldened Chest Seal + 2650 Honor + Premier Plate Chestguard", "PvP Honor Ranks"), ALLY)
I(272506, "Premier Warlord's Mortarplate Armor", S.PvP("Rank 13: Premier Emboldened Chest Seal + 2650 Honor + Premier Mortarplate Armor", "PvP Honor Ranks"), HORDE)
I(272793, "Premier Lieutenant Commander's Plate Gauntlets", S.PvP("Rank 10: Premier Emboldened Hands Seal + 2250 Honor + Premier Plate Gauntlets", "PvP Honor Ranks"), ALLY)
I(272513, "Premier Champion's Mortarplate Gauntlets", S.PvP("Rank 10: Premier Emboldened Hands Seal + 2250 Honor + Premier Mortarplate Gloves", "PvP Honor Ranks"), HORDE)
I(16481,  "Marshal's Plate Bracers",         S.PvP("Rank 8", "PvP Honor Ranks"), ALLY)
I(16546,  "General's Plate Armguards",       S.PvP("Rank 8", "PvP Honor Ranks"), HORDE)
I(16482,  "Marshal's Plate Girdle",          S.PvP("Rank 8", "PvP Honor Ranks"), ALLY)
I(16547,  "General's Plate Girdle",          S.PvP("Rank 8", "PvP Honor Ranks"), HORDE)
I(271959, "Theramore Spaulders",             S.Rep("Theramore Expeditionary Force", "Exalted", "Darkspear Islands"), ALLY)
I(272108, "Darkspear Spaulders",             S.Rep("Darkspear Raiders", "Exalted", "Darkspear Islands"), HORDE)
I(20057,  "Highlander's Plate Spaulders",    S.Rep("The League of Arathor", "Exalted", "Arathi Basin"), ALLY)
I(20212,  "Defiler's Plate Spaulders",       S.Rep("The Defilers", "Exalted", "Arathi Basin"), HORDE)
I(272788, "Premier Marshal's Plate Legguards", S.PvP("Rank 12: Premier Emboldened Legs Seal + 2650 Honor + Premier Plate Leggings", "PvP Honor Ranks"), ALLY)
I(272508, "Premier General's Mortarplate Leggings", S.PvP("Rank 12: Premier Emboldened Legs Seal + 2650 Honor + Premier Mortarplate Legguards", "PvP Honor Ranks"), HORDE)
I(272792, "Premier Knight-Champion's Plate Boots", S.PvP("Rank 9: Premier Emboldened Feet Seal + 1500 Honor + Premier Plate Boots", "PvP Honor Ranks"), ALLY)
I(272510, "Premier Centurion's Mortarplate Boots", S.PvP("Rank 9: Premier Emboldened Feet Seal + 1500 Honor + Premier Mortarplate Boots", "PvP Honor Ranks"), HORDE)
I(272693, "Premier Grand Marshal's Longsword", S.PvP("Rank 14: 10x Darkspear Islands Mark of Honor + 12000 Honor", "PvP Honor Ranks"), ALLY)
I(272452, "Premier High Warlord's Blade",     S.PvP("Rank 14: 10x Darkspear Islands Mark of Honor + 12000 Honor", "PvP Honor Ranks"), HORDE)
I(272838, "Premier Grand Marshal's Aegis",    S.PvP("Rank 14: 10x Darkspear Islands Mark of Honor + 12000 Honor", "PvP Honor Ranks"), ALLY)
I(272591, "Premier High Warlord's Shield Wall", S.PvP("Rank 14: 10x Darkspear Islands Mark of Honor + 10500 Honor", "PvP Honor Ranks"), HORDE)
I(272841, "Premier Grand Marshal's Bullseye", S.PvP("Rank 14: 10x Darkspear Islands Mark of Honor + 12000 Honor", "PvP Honor Ranks"), ALLY)
I(272594, "Premier High Warlord's Recurve",   S.PvP("Rank 14: 10x Darkspear Islands Mark of Honor + 12000 Honor", "PvP Honor Ranks"), HORDE)
I(272604, "Premier High Warlord's Greatsword", S.PvP("20x Alterac Valley Mark of Honor + 22500 Honor", "PvP Honor Ranks"), HORDE)
I(272851, "Premier Grand Marshal's Claymore", S.PvP("20x Alterac Valley Mark of Honor + 22500 Honor", "PvP Honor Ranks"), ALLY)
