-- Fury Warrior enchants.
-- Source of truth: Wowhead "Fury Warrior Enchants & Consumables - WoW: Forever" (Babyhoof),
-- https://www.wowhead.com/forever/guide/classes/warrior/fury/enchants-consumables-pve-dps  (updated 2026-12-25)
-- One "Best" enchant per slot. Field reference: Data/Wowhead/WarriorProtectionEnchants.lua.
local _, ns = ...

ns:AddEnchants("WARRIOR_FURY", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/fury/enchants-consumables-pve-dps",
    author = "Babyhoof",
    updated = "2026-12-25",
    credit = "Wowhead - Babyhoof - updated 2026-12-25",

    groups = {
        {
            key = "slots", label = "Raiding",
            note = "The guide's best enchant for each slot.",
            cats = {
                { key = "HEAD", label = "Head", gear = "HEAD", items = {
                    { 18329, "Arcanum of Rapidity", "pick", effect = "+1% haste (head or legs)" },
                } },
                { key = "NECK", label = "Neck", gear = "NECK", items = {
                    { 1249019, "Enchant Necklace - Strength", "pick", spell = true, effect = "+5 Strength" },
                } },
                { key = "SHOULDER", label = "Shoulders", gear = "SHOULDER", items = {
                    { 18182, "Chromatic Mantle of the Dawn", "pick", effect = "+5 all resistances" },
                } },
                { key = "BACK", label = "Back", gear = "BACK", items = {
                    { 1219587, "Enchant Cloak - Agility", "pick", spell = true, effect = "+5 Agility" },
                } },
                { key = "CHEST", label = "Chest", gear = "CHEST", items = {
                    { 20025, "Enchant Chest - Greater Stats", "pick", spell = true, effect = "+4 all stats" },
                } },
                { key = "WRIST", label = "Wrists", gear = "WRIST", items = {
                    { 20010, "Enchant Bracer - Superior Strength", "pick", spell = true, effect = "+9 Strength" },
                } },
                { key = "HANDS", label = "Hands", gear = "HANDS", items = {
                    { 20013, "Enchant Gloves - Greater Strength", "pick", spell = true, effect = "+10 Strength" },
                } },
                { key = "LEGS", label = "Legs", gear = "LEGS", items = {
                    { 18329, "Arcanum of Rapidity", "pick", effect = "+1% haste (head or legs)" },
                } },
                { key = "FEET", label = "Feet", gear = "FEET", items = {
                    { 1328948, "Enchant Boots - Speed", "pick", spell = true, effect = "+8% movement speed" },
                } },
                { key = "WEAPON", label = "Weapons", gear = "MAINHAND", items = {
                    { 20034, "Enchant Weapon - Crusader", "pick", spell = true,
                      effect = "Chance on hit: heal 75-125 and +100 Strength for 15 sec" },
                } },
            },
        },
    },
})
