-- Protection Warrior enchants.
-- Source of truth: Wowhead "Protection Warrior Best Enchants & Consumables - WoW: Forever" (Riyani),
-- https://www.wowhead.com/forever/guide/classes/warrior/protection/enchants-consumables-pve-tank  (updated 2026-12-18)
-- The consumable half of that page lives in WarriorProtectionConsumables.lua.
--
-- Same shape as the consumables lists (see that file), plus:
--   cat.gear = SLOT key (Core.lua ns.SLOTS) whose equipped item is checked for an enchant.
--   entry    = { id, "Name", tier, spell = true (id is an enchanting spell, not an item), type = "role", effect = "..." }
--   tier     = pick (the guide's choice), alt (its alternatives), level (leveling table; label = requirement).
-- Effects are short summaries of the in-game tooltips. The Greater Agility boots enchant keeps the guide's formula item.
local _, ns = ...

ns:AddEnchants("WARRIOR_PROTECTION", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/protection/enchants-consumables-pve-tank",
    author = "Riyani",
    updated = "2026-12-18",
    credit = "Wowhead - Riyani - updated 2026-12-18",

    groups = {
        -------------------------------------------------------------------
        {
            key = "slots", label = "Level 60",
            note = "Enchant pieces you will keep for a while as soon as you can. Offensive or defensive is "
                .. "personal preference, but some options are simply more efficient.",
            cats = {
                { key = "HEAD", label = "Head", gear = "HEAD", items = {
                    { 11642, "Lesser Arcanum of Constitution", "pick", type = "Defensive", effect = "+150 Health (head or legs)" },
                    { 11645, "Lesser Arcanum of Voracity", "pick", type = "Offensive", effect = "+8 Strength (head or legs)" },
                } },
                { key = "NECK", label = "Neck", gear = "NECK", items = {
                    { 1249060, "Enchant Necklace - Deflection", "pick", spell = true, type = "Defensive", effect = "+5 Defense" },
                    { 1249059, "Enchant Necklace - Agility", "alt", spell = true, type = "Defensive", effect = "+5 Agility" },
                    { 1249019, "Enchant Necklace - Strength", "pick", spell = true, type = "Offensive", effect = "+5 Strength" },
                } },
                { key = "SHOULDER", label = "Shoulders", gear = "SHOULDER", items = {
                    { 18182, "Chromatic Mantle of the Dawn", "pick", type = "Defensive", effect = "+5 all resistances" },
                    { 18172, "Nature Mantle of the Dawn", "alt", type = "Defensive", effect = "+5 Nature Resistance" },
                } },
                { key = "BACK", label = "Back", gear = "BACK", items = {
                    { 1219587, "Enchant Cloak - Agility", "pick", spell = true, type = "Offensive & Defensive", effect = "+5 Agility" },
                    { 20015, "Enchant Cloak - Superior Defense", "alt", spell = true, type = "Offensive & Defensive", effect = "+70 Armor" },
                } },
                { key = "CHEST", label = "Chest", gear = "CHEST", items = {
                    { 279258, "Wild Leather Armor Kit", "pick", type = "Defensive", effect = "+4 Defense, +10 Stamina" },
                    { 20026, "Enchant Chest - Major Stamina", "alt", spell = true, type = "Defensive", effect = "+10 Stamina" },
                    { 20025, "Enchant Chest - Greater Stats", "pick", spell = true, type = "Offensive", effect = "+4 all stats" },
                    { 252488, "Forceful Rugged Armor Kit", "alt", type = "Offensive", effect = "+10 Attack Power, +40 Armor" },
                } },
                { key = "WRIST", label = "Wrists", gear = "WRIST", items = {
                    { 20011, "Enchant Bracer - Superior Stamina", "pick", spell = true, type = "Defensive", effect = "+9 Stamina" },
                    { 1248665, "Enchant Bracer - Superior Deflection", "alt", spell = true, type = "Defensive", effect = "+9 Defense" },
                    { 20010, "Enchant Bracer - Superior Strength", "pick", spell = true, type = "Offensive", effect = "+9 Strength" },
                    { 1248599, "Enchant Bracer - Superior Agility", "alt", spell = true, type = "Offensive", effect = "+9 Agility" },
                } },
                { key = "HANDS", label = "Hands", gear = "HANDS", items = {
                    { 279258, "Wild Leather Armor Kit", "pick", type = "Defensive", effect = "+4 Defense, +10 Stamina" },
                    { 20012, "Enchant Gloves - Greater Agility", "alt", spell = true, type = "Defensive", effect = "+10 Agility" },
                    { 1248640, "Enchant Gloves - Superior Strength", "pick", spell = true, type = "Offensive", effect = "+15 Strength" },
                    { 252488, "Forceful Rugged Armor Kit", "alt", type = "Offensive", effect = "+10 Attack Power, +40 Armor" },
                    { 20012, "Enchant Gloves - Greater Agility", "alt", spell = true, type = "Offensive", effect = "+10 Agility" },
                } },
                { key = "LEGS", label = "Legs", gear = "LEGS", items = {
                    { 279258, "Wild Leather Armor Kit", "pick", type = "Defensive", effect = "+4 Defense, +10 Stamina" },
                    { 11642, "Lesser Arcanum of Constitution", "alt", type = "Defensive", effect = "+150 Health (head or legs)" },
                    { 11645, "Lesser Arcanum of Voracity", "pick", type = "Offensive", effect = "+8 Strength (head or legs)" },
                    { 252488, "Forceful Rugged Armor Kit", "alt", type = "Offensive", effect = "+10 Attack Power, +40 Armor" },
                } },
                { key = "FEET", label = "Feet", gear = "FEET", items = {
                    { 279258, "Wild Leather Armor Kit", "pick", type = "Defensive", effect = "+4 Defense, +10 Stamina" },
                    { 20020, "Enchant Boots - Greater Stamina", "alt", spell = true, type = "Defensive", effect = "+7 Stamina" },
                    { 16245, "Formula: Enchant Boots - Greater Agility", "pick", type = "Offensive", effect = "+7 Agility" },
                    { 252488, "Forceful Rugged Armor Kit", "alt", type = "Offensive", effect = "+10 Attack Power, +40 Armor" },
                    { 1328948, "Enchant Boots - Speed", "pick", spell = true, type = "Utility", effect = "+8% movement speed" },
                } },
                { key = "WEAPON", label = "Weapon", gear = "MAINHAND", items = {
                    { 23800, "Enchant Weapon - Agility", "pick", spell = true, type = "Defensive", effect = "+15 Agility" },
                    { 1248760, "Enchant Weapon - Recovery", "alt", spell = true, type = "Defensive",
                      effect = "Heal 5% of max health when parried or dodged (10 sec cooldown)" },
                    { 20034, "Enchant Weapon - Crusader", "pick", spell = true, type = "Offensive",
                      effect = "Chance on hit: heal 75-125 and +100 Strength for 15 sec",
                      note = "Agility is technically the defensive pick, but Crusader gives more value." },
                    { 13898, "Enchant Weapon - Fiery Weapon", "alt", spell = true, type = "Offensive", effect = "Chance on hit: 40 Fire damage" },
                    { 23799, "Enchant Weapon - Strength", "alt", spell = true, type = "Offensive", effect = "+15 Strength" },
                    { 5421, "Fiery Blaze Enchantment", "pick", type = "AoE", effect = "15% chance: 9-13 Fire damage to enemies within 3 yd" },
                } },
                { key = "SHIELD", label = "Shield", gear = "OFFHAND", items = {
                    { 1219581, "Enchant Shield - Excellent Stamina", "pick", spell = true, type = "Defensive", effect = "+12 Stamina" },
                    { 20017, "Enchant Shield - Greater Stamina", "alt", spell = true, type = "Defensive", effect = "+9 Stamina" },
                    { 13689, "Enchant Shield - Lesser Block", "alt", spell = true, type = "Defensive", effect = "+2% block chance" },
                    { 12645, "Thorium Shield Spike", "pick", type = "Offensive", effect = "20-30 damage per block" },
                    { 1220623, "Enchant Shield - Critical Strike", "pick", spell = true, type = "Offensive", effect = "+1% crit chance" },
                    { 7967, "Mithril Shield Spike", "alt", type = "Offensive", effect = "16-20 damage per block" },
                } },
            },
        },
        -------------------------------------------------------------------
        {
            key = "leveling", label = "Leveling",
            note = "All optional - pick what fits your budget. Armor kits often give the best value for the gold "
                .. "and fit chest, legs, hands or feet. Enchant gear you will keep for a while.",
            cats = {
                { key = "lvlpicks", label = "Quick Picks", limit = "By level bracket",
                  info = "The guide's quick reference of strong, easy-to-get enchants while leveling.",
                  items = {
                    { 252437, "Forceful Medium Armor Kit", "pick", type = "Levels 1-19", effect = "+4 Attack Power, +16 Armor" },
                    { 7457, "Enchant Bracer - Minor Stamina", "pick", spell = true, type = "Levels 1-19", effect = "+3 Stamina" },
                    { 7420, "Enchant Chest - Inferior Stamina", "pick", spell = true, type = "Levels 1-19", effect = "+2 Stamina" },
                    { 13378, "Enchant Shield - Minor Stamina", "pick", spell = true, type = "Levels 1-19", effect = "+3 Stamina" },
                    { 1248760, "Enchant Weapon - Recovery", "pick", spell = true, type = "Levels 20-39",
                      effect = "Heal 5% of max health when parried or dodged" }, -- guide links formula item 273628
                    { 1249019, "Enchant Necklace - Strength", "pick", spell = true, type = "Levels 20-39", effect = "+5 Strength" },
                    { 252453, "Forceful Heavy Armor Kit", "pick", type = "Levels 20-39", effect = "+6 Attack Power, +24 Armor" },
                    { 13640, "Enchant Chest - Greater Stamina", "pick", spell = true, type = "Levels 20-39", effect = "+6 Stamina" },
                    { 13661, "Enchant Bracer - Strength", "pick", spell = true, type = "Levels 20-39", effect = "+5 Strength" },
                    { 13644, "Enchant Boots - Lesser Stamina", "pick", spell = true, type = "Levels 20-39", effect = "+4 Stamina" },
                    { 13631, "Enchant Shield - Lesser Stamina", "pick", spell = true, type = "Levels 20-39", effect = "+5 Stamina" },
                    { 252463, "Forceful Thick Armor Kit", "pick", type = "Levels 40-60", effect = "+8 Attack Power, +32 Armor" },
                    { 252488, "Forceful Rugged Armor Kit", "pick", type = "Levels 40-60", effect = "+10 Attack Power, +40 Armor" },
                    { 13858, "Enchant Chest - Superior Stamina", "pick", spell = true, type = "Levels 40-60", effect = "+8 Stamina" },
                    { 20020, "Enchant Boots - Greater Stamina", "pick", spell = true, type = "Levels 40-60", effect = "+7 Stamina" },
                    { 20017, "Enchant Shield - Greater Stamina", "pick", spell = true, type = "Levels 40-60", effect = "+9 Stamina" },
                  } },
                { key = "lvlench", label = "Leveling Enchants", limit = "By slot, weakest to strongest",
                  info = "Not a complete list - only what the guide thinks is worth the cost.",
                  items = {
                    { 13898, "Enchant Weapon - Fiery Weapon", "level", spell = true, type = "Weapon", label = "Enchanting 265", effect = "Chance on hit: 40 Fire damage" },
                    { 1248760, "Enchant Weapon - Recovery", "level", spell = true, type = "Weapon", label = "Enchanting 140", effect = "Heal 5% of max health when parried or dodged (10 sec cooldown)" },
                    { 252437, "Forceful Medium Armor Kit", "level", type = "Chest, Legs, Hands or Feet", label = "Level 15", effect = "+4 Attack Power, +16 Armor" },
                    { 252453, "Forceful Heavy Armor Kit", "level", type = "Chest, Legs, Hands or Feet", label = "Level 30", effect = "+6 Attack Power, +24 Armor" },
                    { 252463, "Forceful Thick Armor Kit", "level", type = "Chest, Legs, Hands or Feet", label = "Level 40", effect = "+8 Attack Power, +32 Armor" },
                    { 252488, "Forceful Rugged Armor Kit", "level", type = "Chest, Legs, Hands or Feet", label = "Level 50", effect = "+10 Attack Power, +40 Armor" },
                    { 1249019, "Enchant Necklace - Strength", "level", spell = true, type = "Neck", label = "Enchanting 210", effect = "+5 Strength" },
                    { 7420, "Enchant Chest - Inferior Stamina", "level", spell = true, type = "Chest", label = "Enchanting 15", effect = "+2 Stamina" },
                    { 7748, "Enchant Chest - Lesser Stamina", "level", spell = true, type = "Chest", label = "Enchanting 60", effect = "+3 Stamina" },
                    { 7857, "Enchant Chest - Stamina", "level", spell = true, type = "Chest", label = "Enchanting 120", effect = "+4 Stamina" },
                    { 13640, "Enchant Chest - Greater Stamina", "level", spell = true, type = "Chest", label = "Enchanting 160", effect = "+6 Stamina" },
                    { 13858, "Enchant Chest - Superior Stamina", "level", spell = true, type = "Chest", label = "Enchanting 220", effect = "+8 Stamina" },
                    { 20026, "Enchant Chest - Major Stamina", "level", spell = true, type = "Chest", label = "Enchanting 275", effect = "+10 Stamina" },
                    { 7782, "Enchant Bracer - Minor Strength", "level", spell = true, type = "Bracers", label = "Enchanting 80", effect = "+3 Strength" },
                    { 13661, "Enchant Bracer - Strength", "level", spell = true, type = "Bracers", label = "Enchanting 180", effect = "+5 Strength" },
                    { 20010, "Enchant Bracer - Superior Strength", "level", spell = true, type = "Bracers", label = "Enchanting 295", effect = "+9 Strength" },
                    { 13890, "Enchant Boots - Minor Speed", "level", spell = true, type = "Boots", label = "Enchanting 225", effect = "+4% movement speed" }, -- guide says 8%, the spell tooltip says 4%
                    { 6042, "Iron Shield Spike", "level", type = "Shield", label = "Blacksmithing 150", effect = "8-12 damage per block" },
                    { 7967, "Mithril Shield Spike", "level", type = "Shield", label = "Blacksmithing 215", effect = "16-20 damage per block" },
                    { 12645, "Thorium Shield Spike", "level", type = "Shield", label = "Blacksmithing 250", effect = "20-30 damage per block" },
                  } },
            },
        },
    },
})
