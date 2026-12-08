-- Protection Warrior enchants.
-- Source of truth: Icy Veins "WoW Forever Protection Warrior - Gear and Best in Slot" (Abide),
-- https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot  (updated 2026-11-24),
-- section "Best Enchants for Protection Warrior". Icy Veins has no separate enchant page; the enchant
-- table lives on the gear page. Field reference: Data/Wowhead/WarriorProtectionEnchants.lua.
-- Icy Veins links most enchants to "PTR Only" scroll items (27xxxx / 289559) that the live client does not know;
-- those are stored as the enchanting spell (same ids as the Wowhead lists) so name, icon and tooltip work in game:
-- 273566 -> 20034, 273628 -> 1248760, 273554 -> 20017, 273634 -> 1249060, 273604 -> 1219587, 273558 -> 20025,
-- 273540 -> 13941, 273548 -> 20011, 273547 -> 20010, 273549 -> 20012, 273550 -> 20013, 289559 -> 1328948.
-- The first entry per slot is the guide's pick; the guide's tagged second options are "alt" with their tag as label.
local _, ns = ...

ns:AddEnchants("WARRIOR_PROTECTION", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot",
    author = "Abide",
    updated = "2026-11-24",
    credit = "Icy Veins - Abide - updated 2026-11-24",

    groups = {
        {
            key = "slots", label = "Best Enchants",
            note = "The enchants of the guide's Pre-Raid BiS sets. Threat options are for the Threat set, Affordable ones for the Affordable sets.",
            cats = {
                { key = "WEAPON", label = "Main Hand", gear = "MAINHAND", items = {
                    { 20034, "Enchant Weapon - Crusader", "pick", spell = true,
                      effect = "Chance on hit: heal 75-125 and +100 Strength for 15 sec" },
                    { 1248760, "Enchant Weapon - Recovery", "alt", spell = true, label = "Affordable",
                      effect = "Heal 5% of max health when parried or dodged" },
                } },
                { key = "SHIELD", label = "Off Hand", gear = "OFFHAND", items = {
                    { 20017, "Enchant Shield - Greater Stamina", "pick", spell = true, effect = "+9 Stamina" },
                    { 12645, "Thorium Shield Spike", "alt", label = "Threat", effect = "20-30 damage per block" },
                } },
                { key = "HEAD", label = "Head", gear = "HEAD", items = {
                    { 11646, "Lesser Arcanum of Voracity", "pick", effect = "+8 Stamina (head or legs)" },
                    { 11645, "Lesser Arcanum of Voracity", "alt", label = "Threat", effect = "+8 Strength (head or legs)" },
                } },
                { key = "NECK", label = "Neck", gear = "NECK", items = {
                    { 1249060, "Enchant Necklace - Deflection", "pick", spell = true, effect = "+5 Defense" },
                } },
                { key = "SHOULDER", label = "Shoulders", gear = "SHOULDER", items = {
                    { 18182, "Chromatic Mantle of the Dawn", "pick", effect = "+5 all resistances" },
                } },
                { key = "BACK", label = "Back", gear = "BACK", items = {
                    { 1219587, "Enchant Cloak - Agility", "pick", spell = true, effect = "+5 Agility" },
                } },
                { key = "CHEST", label = "Chest", gear = "CHEST", items = {
                    { 20025, "Enchant Chest - Greater Stats", "pick", spell = true, effect = "+4 all stats" },
                    { 13941, "Enchant Chest - Stats", "alt", spell = true, label = "Affordable", effect = "+3 all stats" },
                } },
                { key = "WRIST", label = "Wrists", gear = "WRIST", items = {
                    { 20011, "Enchant Bracer - Superior Stamina", "pick", spell = true, effect = "+9 Stamina" },
                    { 20010, "Enchant Bracer - Superior Strength", "alt", spell = true, label = "Threat", effect = "+9 Strength" },
                } },
                { key = "HANDS", label = "Hands", gear = "HANDS", items = {
                    { 20012, "Enchant Gloves - Greater Agility", "pick", spell = true, effect = "+10 Agility" },
                    { 20013, "Enchant Gloves - Greater Strength", "alt", spell = true, label = "Threat", effect = "+10 Strength" },
                } },
                { key = "LEGS", label = "Legs", gear = "LEGS", items = {
                    { 11646, "Lesser Arcanum of Voracity", "pick", effect = "+8 Stamina (head or legs)" },
                    { 11645, "Lesser Arcanum of Voracity", "alt", label = "Threat", effect = "+8 Strength (head or legs)" },
                } },
                { key = "FEET", label = "Feet", gear = "FEET", items = {
                    { 1328948, "Enchant Boots - Speed", "pick", spell = true, effect = "+8% movement speed" },
                } },
            },
        },
    },
})
