-- Protection Warrior consumables.
-- Source of truth: Wowhead "Protection Warrior Best Enchants & Consumables - WoW: Forever" (Riyani),
-- https://www.wowhead.com/forever/guide/classes/warrior/protection/enchants-consumables-pve-tank  (updated 2026-12-04)
-- The enchant half of that page lives in WarriorProtectionEnchants.lua.
--
-- FIELDS
--   groups = { { label, note, cats = { { key, label, limit, info, items = { ... } } } } }
--   item   = { itemId, "Name", tier, type = "buff type (sub-heading)", note = "...", effect = "...", level = n }
--   tier   = a key of ns.CONS_TIERS (Core.lua): the guide's colour code high / mid / minor, its alternatives
--            (alt), combat consumables without a rating (situ), leveling quick picks (pick) and the leveling
--            tables with a required level (level).
--   checklist = true on a group: its "high" items start out starred on the player's Raid Checklist.
--   Names are the fallback until the client has the item cached; the UI shows the in-game name.
--   Where the guide linked a spell/recipe instead of the item, the item id is used (noted inline).
local _, ns = ...

ns:AddConsumables("WARRIOR_PROTECTION", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/protection/enchants-consumables-pve-tank",
    author = "Riyani",
    updated = "2026-12-04",
    credit = "Wowhead - Riyani - updated 2026-12-04",
    intro = "Consumables matter more in Forever than in most versions of the game, but not all of them are "
        .. "mandatory - some only make sense for hardcore raiding.",

    groups = {
        -------------------------------------------------------------------
        {
            key = "raid", label = "Raid Prep", checklist = true,
            note = "Long buffs applied before a pull: one food, one flask, one weapon buff, and one of each "
                .. "elixir / juju / special effect.",
            cats = {
                { key = "food", label = "Food", limit = "Limit: 1 total",
                  info = "Only one Well Fed buff can be active.",
                  items = {
                    { 250081, "Clam Linguine", "high", type = "Stamina" },
                    { 250068, "Savory Turtle Stew", "high", type = "Stamina" },
                    { 16766, "Undermine Clam Chowder", "alt", type = "Stamina" },
                    { 17222, "Spider Sausage", "alt", type = "Stamina" },
                    { 250070, "Bear Bruscitti", "high", type = "Strength" },
                    { 250071, "Steaming Stag Steak", "high", type = "Strength" },
                    { 250065, "Savory Stag Sliders", "alt", type = "Strength" },
                    { 13810, "Blessed Sunfruit", "alt", type = "Strength" },
                  } },
                { key = "weapon", label = "Weapon Buffs", limit = "Limit: 1 per weapon",
                  items = {
                    { 12643, "Dense Weightstone", "mid", type = "Damage / Threat", note = "Blunt weapons" },
                    { 12404, "Dense Sharpening Stone", "mid", type = "Damage / Threat", note = "Edged weapons" },
                    { 3829, "Frost Oil", "alt", type = "Damage / Threat" },
                    { 3824, "Shadow Oil", "alt", type = "Damage / Threat" },
                  } },
                { key = "flask", label = "Flasks", limit = "Limit: 1 total",
                  items = {
                    { 274275, "Flask of Natural Precision", "high", type = "Stamina & Expertise",
                      note = "Extremely strong - take it first unless you really need the extra health." },
                    { 13510, "Flask of the Titans", "high", type = "Health" },
                    { 13513, "Flask of Chromatic Resistance", "minor", type = "Magic Resistance" },
                  } },
                { key = "elixir", label = "Elixirs & Juju", limit = "Limit: 1 per buff type",
                  info = "Juju Power overrides Elixir of Greater Strength. Crit from Elixir of the Grizzly "
                      .. "and Elixir of the Mongoose does not stack.",
                  items = {
                    { 12451, "Juju Power", "high", type = "Strength" },
                    { 9206, "Elixir of Greater Strength", "alt", type = "Strength" },
                    { 250351, "Elixir of the Grizzly", "alt", type = "Strength" },
                    { 13452, "Elixir of the Mongoose", "high", type = "Agility" },
                    { 9187, "Elixir of Greater Agility", "alt", type = "Agility" },
                    { 250328, "Elixir of Cunning", "alt", type = "Agility" },
                    { 12460, "Juju Might", "mid", type = "Attack Power" },
                    { 12820, "Winterfall Firewater", "alt", type = "Attack Power" },
                    { 246948, "Distilled Firewater", "alt", type = "Attack Power" },
                    { 250329, "Elixir of the Phalanx", "high", type = "Health & Armor" },
                    { 250335, "Elixir of Greater Fortitude", "alt", type = "Health & Armor", note = "Health" },
                    { 13445, "Elixir of Greater Defense", "alt", type = "Health & Armor", note = "Armor" },
                    { 9088, "Gift of Arthas", "high", type = "Enemy Damage Taken" },
                    { 247755, "Elixir of Minor Force", "minor", type = "Physical Damage" },
                    { 5206, "Bogling Root", "alt", type = "Physical Damage" },
                    { 3826, "Troll's Blood Elixir", "minor", type = "Health Regeneration" },
                  } },
                { key = "special", label = "Special", limit = "Separate effects",
                  items = {
                    { 21151, "Rumsey Rum Black Label", "high", type = "Stamina (Drink)" },
                    { 227286, "Warmed Rumsey Rum with Cream", "high", type = "Stamina (Drink)" },
                    { 18269, "Gordok Green Grog", "alt", type = "Stamina (Drink)" },
                    { 21114, "Rumsey Rum Dark", "alt", type = "Stamina (Drink)" },
                    { 12217, "Dragonbreath Chili", "minor", type = "Fire Damage Proc", note = "Scales with spell power" },
                    { 13454, "Greater Arcane Elixir", "minor", type = "Fire Proc Amplifiers" },
                    { 6373, "Elixir of Fire Power", "minor", type = "Fire Proc Amplifiers" },
                    { 9155, "Arcane Elixir", "alt", type = "Fire Proc Amplifiers" },
                  } },
                { key = "blasted", label = "Blasted Lands", limit = "Limit: 1 total",
                  items = {
                    { 8411, "Lung Juice Cocktail", "mid", type = "Blasted Lands buff" },
                    { 8412, "Ground Scorpok Assay", "alt", type = "Blasted Lands buff" },
                    { 8410, "R.O.I.D.S.", "alt", type = "Blasted Lands buff" },
                  } },
            },
        },
        -------------------------------------------------------------------
        {
            key = "combat", label = "Combat",
            note = "Short or instant effects for the right moment. Expensive if used on every cooldown, "
                .. "but can be extremely important situationally.",
            cats = {
                { key = "potion", label = "Potions", limit = "Shared 2-minute cooldown",
                  items = {
                    { 13455, "Greater Stoneshield Potion", "situ", type = "Armor" },
                    { 13442, "Mighty Rage Potion", "situ", type = "Rage" },
                    { 5633, "Great Rage Potion", "situ", type = "Rage" },
                    { 250943, "Major Frenzy Potion", "situ", type = "Damage" },
                    { 250951, "Caustic Smog Potion", "situ", type = "Damage" },
                    { 250950, "Potion of Venomous Blood", "situ", type = "Damage" },
                    { 250953, "Dragonfire Potion", "situ", type = "Damage" },
                    { 13446, "Major Healing Potion", "situ", type = "Healing" },
                    { 241650, "Major Discolored Healing Potion", "situ", type = "Healing" },
                    { 9224, "Potion of Demon Slaying", "situ", type = "Creature-Specific Damage" },
                    { 250955, "Potion of Beast Slaying", "situ", type = "Creature-Specific Damage" },
                    { 3387, "Limited Invulnerability Potion", "situ", type = "Utility" },
                    { 2459, "Swiftness Potion", "situ", type = "Utility" },
                    { 5634, "Free Action Potion", "situ", type = "Utility" },
                    { 20008, "Living Action Potion", "situ", type = "Utility" },
                    { 13457, "Greater Fire Protection Potion", "situ", type = "Magic Protection" },
                    { 13456, "Greater Frost Protection Potion", "situ", type = "Magic Protection" },
                    { 13458, "Greater Nature Protection Potion", "situ", type = "Magic Protection" },
                    { 13459, "Greater Shadow Protection Potion", "situ", type = "Magic Protection" },
                    { 13461, "Greater Arcane Protection Potion", "situ", type = "Magic Protection" },
                    { 13460, "Greater Holy Protection Potion", "situ", type = "Magic Protection" },
                  } },
                { key = "recovery", label = "Recovery & Dummies", limit = "Shared 2-minute cooldown",
                  items = {
                    { 9421, "Major Healthstone", "situ", type = "Health Recovery" },
                    { 15723, "Tea with Sugar", "situ", type = "Health Recovery" },
                    { 11951, "Whipper Root Tuber", "situ", type = "Health Recovery" },
                    { 16023, "Masterwork Target Dummy", "situ", type = "Target Dummy" },
                    { 22261, "Love Fool", "situ", type = "Target Dummy", note = "Seasonal" },
                  } },
                { key = "explosive", label = "Explosives", limit = "Shared 1-minute cooldown",
                  items = {
                    { 16005, "Dark Iron Bomb", "situ", type = "AoE Damage / Disorient" },
                    { 15993, "Thorium Grenade", "situ", type = "AoE Damage / Disorient" },
                    { 260816, "EZ-Thro Thorium Grenade", "situ", type = "AoE Damage / Disorient" },
                    { 10646, "Goblin Sapper Charge", "situ", type = "AoE Burst Damage" },
                    { 18641, "Dense Dynamite", "situ", type = "AoE Burst Damage" },
                    { 260814, "SAF-T Clever Dynamite", "situ", type = "AoE Burst Damage" },
                    { 16040, "Arcane Bomb", "situ", type = "Mana Burn / Silence" },
                    { 260818, "EZ-Thro Mana Bomb", "situ", type = "Mana Burn / Silence" },
                  } },
            },
        },
        -------------------------------------------------------------------
        {
            key = "leveling", label = "Leveling",
            note = "None of this is needed to reach level 60 - pick what fits your budget.",
            cats = {
                { key = "lvlpicks", label = "Quick Picks", limit = "By level bracket",
                  info = "The guide's quick reference of strong, easy-to-get picks while leveling.",
                  items = {
                    { 250938, "Minor Frenzy Potion", "pick", type = "Levels 1-19", note = "Potion" },
                    { 118, "Minor Healing Potion", "pick", type = "Levels 1-19", note = "Potion" },
                    { 858, "Lesser Healing Potion", "pick", type = "Levels 1-19", note = "Potion" }, -- guide links recipe spell 1244432
                    { 2454, "Elixir of Minor Strength", "pick", type = "Levels 1-19", note = "Elixir" },
                    { 3390, "Elixir of Lesser Agility", "pick", type = "Levels 1-19", note = "Elixir" },
                    { 2862, "Rough Sharpening Stone", "pick", type = "Levels 1-19", note = "Weapon buff" }, -- guide links spell 2660
                    { 724, "Goretusk Liver Pie", "pick", type = "Levels 1-19", note = "Food" },
                    { 250940, "Frenzy Potion", "pick", type = "Levels 20-39", note = "Potion" },
                    { 3928, "Superior Healing Potion", "pick", type = "Levels 20-39", note = "Potion" },
                    { 8949, "Elixir of Agility", "pick", type = "Levels 20-39", note = "Elixir" },
                    { 3391, "Elixir of Ogre Strength", "pick", type = "Levels 20-39", note = "Elixir" },
                    { 12404, "Dense Sharpening Stone", "pick", type = "Levels 20-39", note = "Weapon buff" },
                    { 250065, "Savory Stag Sliders", "pick", type = "Levels 20-39", note = "Food" },
                    { 12218, "Monster Omelet", "pick", type = "Levels 20-39", note = "Food" },
                    { 250942, "Superior Frenzy Potion", "pick", type = "Levels 40-60", note = "Potion" },
                    { 13446, "Major Healing Potion", "pick", type = "Levels 40-60", note = "Potion" },
                    { 250335, "Elixir of Greater Fortitude", "pick", type = "Levels 40-60", note = "Elixir" },
                    { 9187, "Elixir of Greater Agility", "pick", type = "Levels 40-60", note = "Elixir" },
                    { 9206, "Elixir of Greater Strength", "pick", type = "Levels 40-60", note = "Elixir" },
                    { 18262, "Elemental Sharpening Stone", "pick", type = "Levels 40-60", note = "Weapon buff" },
                    { 21023, "Dirge's Kickin' Chimaerok Chops", "pick", type = "Levels 40-60", note = "Food" },
                    { 250070, "Bear Bruscitti", "pick", type = "Levels 40-60", note = "Food" },
                  } },
                { key = "lvlpotion", label = "Potions", limit = "Weakest to strongest",
                  info = "Keep spare healing potions in your bags. Combat potions add little while leveling.",
                  items = {
                    { 250938, "Minor Frenzy Potion", "level", type = "Combat Potion", level = 5, effect = "+12 Attack Power" },
                    { 250939, "Lesser Frenzy Potion", "level", type = "Combat Potion", level = 15, effect = "+18 Attack Power" },
                    { 250940, "Frenzy Potion", "level", type = "Combat Potion", level = 25, effect = "+28 Attack Power" },
                    { 250941, "Greater Frenzy Potion", "level", type = "Combat Potion", level = 35, effect = "+40 Attack Power" },
                    { 250942, "Superior Frenzy Potion", "level", type = "Combat Potion", level = 45, effect = "+56 Attack Power" },
                    { 250943, "Major Frenzy Potion", "level", type = "Combat Potion", level = 55, effect = "+80 Attack Power" },
                    { 118, "Minor Healing Potion", "level", type = "Health Potion", level = 1, effect = "80 health" },
                    { 858, "Lesser Healing Potion", "level", type = "Health Potion", level = 3, effect = "160 health" },
                    { 929, "Healing Potion", "level", type = "Health Potion", level = 12, effect = "320 health" },
                    { 1710, "Greater Healing Potion", "level", type = "Health Potion", level = 21, effect = "520 health" },
                    { 3928, "Superior Healing Potion", "level", type = "Health Potion", level = 35, effect = "800 health" },
                    { 13446, "Major Healing Potion", "level", type = "Health Potion", level = 45, effect = "1400 health" },
                  } },
                { key = "lvlelixir", label = "Elixirs", limit = "Weakest to strongest",
                  info = "Often cheap on the Auction House while people level Alchemy. Strength and Agility first.",
                  items = {
                    { 2454, "Elixir of Minor Strength", "level", type = "Strength", level = 1, effect = "+4 Strength" },
                    { 6662, "Elixir of Giant Growth", "level", type = "Strength", level = 8, effect = "+8 Strength" },
                    { 3391, "Elixir of Ogre Strength", "level", type = "Strength", level = 20, effect = "+8 Strength" }, -- guide links spell 3188
                    { 9206, "Elixir of Greater Strength", "level", type = "Strength", level = 48, effect = "+25 Strength" },
                    { 2457, "Elixir of Minor Agility", "level", type = "Agility", level = 2, effect = "+4 Agility" },
                    { 3390, "Elixir of Lesser Agility", "level", type = "Agility", level = 18, effect = "+8 Agility" },
                    { 8949, "Elixir of Agility", "level", type = "Agility", level = 27, effect = "+15 Agility" },
                    { 9187, "Elixir of Greater Agility", "level", type = "Agility", level = 38, effect = "+25 Agility" },
                    { 2458, "Elixir of Minor Fortitude", "level", type = "Max Health", level = 2, effect = "+27 maximum health" },
                    { 3825, "Elixir of Lesser Fortitude", "level", type = "Max Health", level = 25, effect = "+120 maximum health" },
                    { 250334, "Elixir of Fortitude", "level", type = "Max Health", level = 45, effect = "+200 maximum health" },
                    { 250335, "Elixir of Greater Fortitude", "level", type = "Max Health", level = 55, effect = "+400 maximum health" },
                  } },
                { key = "lvlweapon", label = "Weapon Buffs", limit = "Weakest to strongest",
                  info = "Sharpening stones now work together with Windfury Totem. Use the matching Weightstone "
                      .. "on a mace or staff. Especially strong early on.",
                  items = {
                    { 2862, "Rough Sharpening Stone", "level", type = "Sharpening Stones", level = 1, effect = "+2 weapon damage" },
                    { 2863, "Coarse Sharpening Stone", "level", type = "Sharpening Stones", level = 5, effect = "+3 weapon damage" },
                    { 2871, "Heavy Sharpening Stone", "level", type = "Sharpening Stones", level = 15, effect = "+4 weapon damage" },
                    { 7964, "Solid Sharpening Stone", "level", type = "Sharpening Stones", level = 25, effect = "+6 weapon damage" },
                    { 12404, "Dense Sharpening Stone", "level", type = "Sharpening Stones", level = 35, effect = "+8 weapon damage" },
                  } },
                { key = "lvlfood", label = "Food", limit = "Weakest to strongest",
                  info = "The one consumable worth it while leveling: in Forever, Well Fed also gives 5% bonus "
                      .. "experience from kills, so any food buff helps.",
                  items = {
                    { 724, "Goretusk Liver Pie", "level", type = "Strength", level = 5, effect = "+3 Strength" },
                    { 2685, "Succulent Pork Ribs", "level", type = "Strength", level = 15, effect = "+5 Strength" },
                    { 250074, "Bear Brisket", "level", type = "Strength", level = 25, effect = "+10 Strength" },
                    { 250065, "Savory Stag Sliders", "level", type = "Strength", level = 35, effect = "+15 Strength" },
                    { 20452, "Smoked Desert Dumplings", "level", type = "Strength", level = 45, effect = "+20 Strength" },
                    { 733, "Westfall Stew", "level", type = "Movement Speed", level = 5, effect = "+15% movement speed in Westfall" },
                    { 267341, "Sweetpaw Jam", "level", type = "Movement Speed", level = 55, effect = "+15% movement speed in Hyjal" },
                  } },
                { key = "lvlsitu", label = "Situational Potions", limit = "Weakest to strongest",
                  info = "Often quest rewards and cheap on the Auction House. Swiftness Potion is handy for travel.",
                  items = {
                    { 2459, "Swiftness Potion", "level", type = "Speed", level = 5, effect = "+50% run speed" },
                    { 5634, "Free Action Potion", "level", type = "Stuns and Slows", level = 20, effect = "Immune to stuns, roots and slows for 30 sec" },
                    { 20008, "Living Action Potion", "level", type = "Stuns and Slows", level = 47, effect = "Immune for 5 sec, removes the ones already on you" },
                    { 3823, "Lesser Invisibility Potion", "level", type = "Invisibility", level = 23, effect = "Invisible for 15 sec, some mobs still see you" },
                    { 9172, "Invisibility Potion", "level", type = "Invisibility", level = 37, effect = "Invisible for 18 sec, fewer mobs see you" },
                  } },
            },
        },
    },
})
