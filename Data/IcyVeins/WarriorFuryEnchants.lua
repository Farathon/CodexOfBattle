-- Fury Warrior enchants.
-- Source of truth: Icy Veins "WoW Forever Fury Warrior - Gear and Best in Slot" (Abide),
-- https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-gear-best-in-slot  (updated 2026-12-17),
-- section "Best Enchants for Fury Warrior" (no shoulder enchant listed).
-- The table gives the gloves Superior Strength for "Full BiS", but the Pre-Raid BiS set itself shows Greater Strength:
-- the table is kept here, the set keeps its own enchants (Data/IcyVeins/WarriorFury.lua).
-- "PTR Only" scroll items are stored as the enchanting spell - mapping in Data/IcyVeins/WarriorProtectionEnchants.lua
-- (plus 273630 -> 1249019). Field reference: Data/Wowhead/WarriorProtectionEnchants.lua.
local _, ns = ...

ns:AddEnchants("WARRIOR_FURY", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-gear-best-in-slot",
    author = "Abide",
    updated = "2026-12-17",
    credit = "Icy Veins - Abide - updated 2026-12-17",

    groups = {
        {
            key = "slots", label = "Best Enchants",
            note = "The enchants of the guide's sets: Full BiS, or Affordable BiS where they differ. Crusader goes on both weapons.",
            cats = {
                { key = "WEAPON", label = "Main Hand", gear = "MAINHAND", items = {
                    { 20034, "Enchant Weapon - Crusader", "pick", spell = true,
                      effect = "Chance on hit: heal 75-125 and +100 Strength for 15 sec" },
                } },
                { key = "OFFHAND", label = "Off Hand", gear = "OFFHAND", items = {
                    { 20034, "Enchant Weapon - Crusader", "pick", spell = true,
                      effect = "Chance on hit: heal 75-125 and +100 Strength for 15 sec" },
                } },
                { key = "HEAD", label = "Head", gear = "HEAD", items = {
                    { 18329, "Arcanum of Rapidity", "pick", effect = "+1% haste (head or legs)" },
                } },
                { key = "NECK", label = "Neck", gear = "NECK", items = {
                    { 1249019, "Enchant Necklace - Strength", "pick", spell = true, effect = "+5 Strength" },
                } },
                { key = "BACK", label = "Back", gear = "BACK", items = {
                    { 1219587, "Enchant Cloak - Agility", "pick", spell = true, effect = "+5 Agility" },
                } },
                { key = "CHEST", label = "Chest", gear = "CHEST", items = {
                    { 20025, "Enchant Chest - Greater Stats", "pick", spell = true, effect = "+4 all stats" },
                } },
                { key = "WRIST", label = "Wrists", gear = "WRIST", items = {
                    { 20010, "Enchant Bracer - Superior Strength", "pick", spell = true, label = "Full BiS", effect = "+9 Strength" },
                    { 13939, "Enchant Bracer - Greater Strength", "alt", spell = true, label = "Affordable BiS", effect = "+7 Strength" },
                } },
                { key = "HANDS", label = "Hands", gear = "HANDS", items = {
                    { 1248640, "Enchant Gloves - Superior Strength", "pick", spell = true, label = "Full BiS", effect = "+15 Strength" },
                    { 20013, "Enchant Gloves - Greater Strength", "alt", spell = true, label = "Affordable BiS", effect = "+10 Strength" },
                } },
                { key = "LEGS", label = "Legs", gear = "LEGS", items = {
                    { 18329, "Arcanum of Rapidity", "pick", effect = "+1% haste (head or legs)" },
                } },
                { key = "FEET", label = "Feet", gear = "FEET", items = {
                    { 1328948, "Enchant Boots - Speed", "pick", spell = true, effect = "+8% movement speed" },
                } },
            },
        },
    },
})
