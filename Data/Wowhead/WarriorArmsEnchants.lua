-- Arms Warrior enchants.
-- Source of truth: Wowhead "Arms Warrior Enchants & Consumables Guide - WoW: Forever" (shoop),
-- https://www.wowhead.com/forever/guide/classes/warrior/arms/enchants-consumables-pve-dps  (updated 2026-12-13)
-- The consumable half of that page lives in WarriorArmsConsumables.lua. Field reference:
-- Data/Wowhead/WarriorProtectionEnchants.lua. Effects are short summaries of the in-game tooltips; where the
-- guide's leveling table disagrees with the tooltip (Necklace - Strength "+6 Spell Power", Chest - Minor Stats
-- "+2", Boots - Minor Speed "+8%") the tooltip value is used.
local _, ns = ...

ns:AddEnchants("WARRIOR_ARMS", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/arms/enchants-consumables-pve-dps",
    author = "shoop",
    updated = "2026-12-13",
    credit = "Wowhead - shoop - updated 2026-12-13",

    groups = {
        -------------------------------------------------------------------
        {
            key = "slots", label = "Level 60",
            note = "Having your gear enchanted matters more than having the very best enchant: cheaper alternatives "
                .. "are fine. Enchant Weapon - Crusader is always worth it.",
            cats = {
                { key = "HEAD", label = "Head", gear = "HEAD", items = {
                    { 18329, "Arcanum of Rapidity", "pick", effect = "+1% haste (head or legs)" },
                    { 11645, "Lesser Arcanum of Voracity", "alt", effect = "+8 Strength (head or legs)" },
                } },
                { key = "NECK", label = "Neck", gear = "NECK", items = {
                    { 1249019, "Enchant Necklace - Strength", "pick", spell = true, effect = "+5 Strength" },
                } },
                { key = "SHOULDER", label = "Shoulders", gear = "SHOULDER", items = {
                    { 18182, "Chromatic Mantle of the Dawn", "pick", effect = "+5 all resistances" },
                    { 18172, "Nature Mantle of the Dawn", "alt", effect = "+5 Nature Resistance" },
                } },
                { key = "BACK", label = "Back", gear = "BACK", items = {
                    { 1219587, "Enchant Cloak - Agility", "pick", spell = true, effect = "+5 Agility" },
                } },
                { key = "CHEST", label = "Chest", gear = "CHEST", items = {
                    { 20025, "Enchant Chest - Greater Stats", "pick", spell = true, effect = "+4 all stats", note = "Expensive" },
                    { 13941, "Enchant Chest - Stats", "alt", spell = true, effect = "+3 all stats" },
                } },
                { key = "WRIST", label = "Wrists", gear = "WRIST", items = {
                    { 20010, "Enchant Bracer - Superior Strength", "pick", spell = true, effect = "+9 Strength" },
                } },
                { key = "HANDS", label = "Hands", gear = "HANDS", items = {
                    { 1248640, "Enchant Gloves - Superior Strength", "pick", spell = true, effect = "+15 Strength", note = "Expensive" },
                    { 20013, "Enchant Gloves - Greater Strength", "alt", spell = true, effect = "+10 Strength" },
                } },
                { key = "LEGS", label = "Legs", gear = "LEGS", items = {
                    { 18329, "Arcanum of Rapidity", "pick", effect = "+1% haste (head or legs)" },
                    { 11645, "Lesser Arcanum of Voracity", "alt", effect = "+8 Strength (head or legs)" },
                } },
                { key = "FEET", label = "Feet", gear = "FEET", items = {
                    { 1328948, "Enchant Boots - Speed", "pick", spell = true, effect = "+8% movement speed" },
                    { 20023, "Enchant Boots - Greater Agility", "alt", spell = true, effect = "+7 Agility" },
                } },
                { key = "WEAPON", label = "Weapon", gear = "MAINHAND", items = {
                    { 20034, "Enchant Weapon - Crusader", "pick", spell = true,
                      effect = "Chance on hit: heal 75-125 and +100 Strength for 15 sec", note = "Always worth it" },
                    { 20030, "Enchant 2H Weapon - Superior Impact", "alt", spell = true, effect = "+9 weapon damage" },
                    { 6043, "Iron Counterweight", "alt", effect = "Two-handed weapon 3% faster" },
                } },
            },
        },
        -------------------------------------------------------------------
        {
            key = "leveling", label = "Leveling",
            note = "All optional - only what the guide thinks is worth the cost. Armor kits often give the best value "
                .. "and fit chest, legs, hands or feet. Enchant gear you will keep for a while.",
            cats = {
                { key = "lvlpicks", label = "Quick Picks", limit = "By level bracket",
                  info = "The guide's quick reference of strong, easy-to-get enchants while leveling.",
                  items = {
                    { 252437, "Forceful Medium Armor Kit", "pick", type = "Levels 1-19", effect = "+4 Attack Power, +16 Armor" },
                    { 7782, "Enchant Bracer - Minor Strength", "pick", spell = true, type = "Levels 1-19", effect = "+3 Strength" },
                    { 7420, "Enchant Chest - Inferior Stamina", "pick", spell = true, type = "Levels 1-19", effect = "+2 Stamina" },
                    { 7745, "Enchant 2H Weapon - Minor Impact", "pick", spell = true, type = "Levels 1-19", effect = "+4 weapon damage" },
                    { 1248760, "Enchant Weapon - Recovery", "pick", spell = true, type = "Levels 20-39", effect = "Heal 5% of max health when parried or dodged" },
                    { 1249019, "Enchant Necklace - Strength", "pick", spell = true, type = "Levels 20-39", effect = "+5 Strength" },
                    { 252453, "Forceful Heavy Armor Kit", "pick", type = "Levels 20-39", effect = "+6 Attack Power, +24 Armor" },
                    { 13700, "Enchant Chest - Lesser Stats", "pick", spell = true, type = "Levels 20-39", effect = "+2 all stats" },
                    { 13661, "Enchant Bracer - Strength", "pick", spell = true, type = "Levels 20-39", effect = "+5 Strength" },
                    { 13637, "Enchant Boots - Lesser Agility", "pick", spell = true, type = "Levels 20-39", effect = "+4 Agility" },
                    { 252463, "Forceful Thick Armor Kit", "pick", type = "Levels 40-60", effect = "+8 Attack Power, +32 Armor" },
                    { 252488, "Forceful Rugged Armor Kit", "pick", type = "Levels 40-60", effect = "+10 Attack Power, +40 Armor" },
                    { 13941, "Enchant Chest - Stats", "pick", spell = true, type = "Levels 40-60", effect = "+3 all stats" },
                    { 13935, "Enchant Boots - Agility", "pick", spell = true, type = "Levels 40-60", effect = "+5 Agility" },
                    { 1248511, "Enchant 2H Weapon - Lesser Strength", "pick", spell = true, type = "Levels 40-60", effect = "+15 Strength" },
                  } },
                { key = "lvlench", label = "Leveling Enchants", limit = "By slot, weakest to strongest",
                  info = "Not a complete list - only what the guide thinks is worth the cost.",
                  items = {
                    { 1248760, "Enchant Weapon - Recovery", "level", spell = true, type = "Weapon", label = "Enchanting 140", effect = "Heal 5% of max health when parried or dodged (10 sec cooldown)" },
                    { 1248511, "Enchant 2H Weapon - Lesser Strength", "level", spell = true, type = "Weapon", label = "Enchanting 220", effect = "+15 Strength" },
                    { 252437, "Forceful Medium Armor Kit", "level", type = "Chest, Legs, Hands or Feet", label = "Level 15", effect = "+4 Attack Power, +16 Armor" },
                    { 252453, "Forceful Heavy Armor Kit", "level", type = "Chest, Legs, Hands or Feet", label = "Level 30", effect = "+6 Attack Power, +24 Armor" },
                    { 252463, "Forceful Thick Armor Kit", "level", type = "Chest, Legs, Hands or Feet", label = "Level 40", effect = "+8 Attack Power, +32 Armor" },
                    { 252488, "Forceful Rugged Armor Kit", "level", type = "Chest, Legs, Hands or Feet", label = "Level 50", effect = "+10 Attack Power, +40 Armor" },
                    { 1249019, "Enchant Necklace - Strength", "level", spell = true, type = "Neck", label = "Enchanting 210", effect = "+5 Strength" },
                    { 7420, "Enchant Chest - Inferior Stamina", "level", spell = true, type = "Chest", label = "Enchanting 15", effect = "+2 Stamina" },
                    { 7748, "Enchant Chest - Lesser Stamina", "level", spell = true, type = "Chest", label = "Enchanting 60", effect = "+3 Stamina" },
                    { 7857, "Enchant Chest - Stamina", "level", spell = true, type = "Chest", label = "Enchanting 120", effect = "+4 Stamina" },
                    { 13626, "Enchant Chest - Minor Stats", "level", spell = true, type = "Chest", label = "Enchanting 150", effect = "+1 all stats" },
                    { 13941, "Enchant Chest - Stats", "level", spell = true, type = "Chest", label = "Enchanting 245", effect = "+3 all stats" },
                    { 7782, "Enchant Bracer - Minor Strength", "level", spell = true, type = "Bracers", label = "Enchanting 80", effect = "+3 Strength" },
                    { 13661, "Enchant Bracer - Strength", "level", spell = true, type = "Bracers", label = "Enchanting 180", effect = "+5 Strength" },
                    { 13939, "Enchant Bracer - Greater Strength", "level", spell = true, type = "Bracers", label = "Enchanting 240", effect = "+7 Strength" },
                    { 20010, "Enchant Bracer - Superior Strength", "level", spell = true, type = "Bracers", label = "Enchanting 295", effect = "+9 Strength" },
                    { 13637, "Enchant Boots - Lesser Agility", "level", spell = true, type = "Boots", label = "Enchanting 140", effect = "+4 Agility" },
                    { 13890, "Enchant Boots - Minor Speed", "level", spell = true, type = "Boots", label = "Enchanting 225", effect = "+4% movement speed" },
                    { 1328948, "Enchant Boots - Speed", "level", spell = true, type = "Boots", label = "Enchanting 280", effect = "+8% movement speed" },
                  } },
            },
        },
    },
})
