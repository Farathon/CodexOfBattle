-- Protection Warrior enchants.
-- Source of truth: Icy Veins "WoW Forever Protection Warrior - Gear and Best in Slot" (Abide),
-- https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot  (updated 2026-12-20),
-- section "Best Enchants for Protection Warrior". Icy Veins has no separate enchant page; the enchant
-- table lives on the gear page. Field reference: Data/Wowhead/WarriorProtectionEnchants.lua.
-- Icy Veins links most enchants to "PTR Only" scroll items (27xxxx / 289559) that the live client does not know;
-- those are stored as the enchanting spell (same ids as the Wowhead lists) so name, icon and tooltip work in game:
-- 273566 -> 20034, 273628 -> 1248760, 273554 -> 20017, 273634 -> 1249060, 273604 -> 1219587, 273558 -> 20025,
-- 273540 -> 13941, 273548 -> 20011, 273547 -> 20010, 273549 -> 20012, 273550 -> 20013, 289559 -> 1328948,
-- 273630 -> 1249019, 273633 -> 1249059, 273539 -> 13939, 273626 -> 1248665, 273623 -> 1248640, 273552 -> 20015,
-- 273556 -> 20023, 273602 -> 1219581.
-- The first entry per slot is the guide's pick; the guide's tagged second options are "alt" with the sets they are for as label.
local _, ns = ...

ns:AddEnchants("WARRIOR_PROTECTION", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot",
    author = "Abide",
    updated = "2026-12-20",
    credit = "Icy Veins - Abide - updated 2026-12-20",

    groups = {
        {
            key = "slots", label = "Best Enchants",
            note = "The enchants of the guide's nine sets: Balanced, Threat and Survivability (Surv), each Pre-Raid, Affordable "
                .. "and Raid. Labels name the sets an enchant is for.",
            cats = {
                { key = "WEAPON", label = "Main Hand", gear = "MAINHAND", items = {
                    { 20034, "Enchant Weapon - Crusader", "pick", spell = true, effect = "Chance on hit: heal 75-125 and +100 Strength for 15 sec" },
                    { 1248760, "Enchant Weapon - Recovery", "alt", spell = true, label = "Affordable", effect = "Heal 5% of max health when parried or dodged (10 sec cooldown)" },
                } },
                { key = "SHIELD", label = "Off Hand", gear = "OFFHAND", items = {
                    { 12645, "Thorium Shield Spike", "pick", label = "Balanced, Threat", effect = "20-30 damage per block" },
                    { 1219581, "Enchant Shield - Excellent Stamina", "alt", spell = true, label = "Survivability", effect = "+12 Stamina" },
                    { 20017, "Enchant Shield - Greater Stamina", "alt", spell = true, label = "Affordable", effect = "+9 Stamina" },
                } },
                { key = "HEAD", label = "Head", gear = "HEAD", items = {
                    { 11642, "Lesser Arcanum of Constitution", "pick", effect = "+150 Health (head or legs)" },
                    { 11645, "Lesser Arcanum of Voracity", "alt", label = "Threat Raid", effect = "+8 Strength (head or legs)" },
                } },
                { key = "NECK", label = "Neck", gear = "NECK", items = {
                    { 1249060, "Enchant Necklace - Deflection", "pick", spell = true, label = "Survivability", effect = "+5 Defense" },
                    { 1249059, "Enchant Necklace - Agility", "alt", spell = true, label = "Balanced", effect = "+5 Agility" },
                    { 1249019, "Enchant Necklace - Strength", "alt", spell = true, label = "Threat, Balanced Raid", effect = "+5 Strength" },
                } },
                { key = "SHOULDER", label = "Shoulders", gear = "SHOULDER", items = {
                    { 18182, "Chromatic Mantle of the Dawn", "pick", effect = "+5 all resistances" },
                    { 18169, "Flame Mantle of the Dawn", "alt", label = "Affordable", effect = "+5 Fire Resistance" },
                } },
                { key = "BACK", label = "Back", gear = "BACK", items = {
                    { 20015, "Enchant Cloak - Superior Defense", "pick", spell = true, label = "Survivability", effect = "+70 Armor" },
                    { 1219587, "Enchant Cloak - Agility", "alt", spell = true, label = "Balanced, Threat, Surv Raid", effect = "+5 Agility" },
                } },
                { key = "CHEST", label = "Chest", gear = "CHEST", items = {
                    { 279258, "Wild Leather Armor Kit", "pick", label = "Balanced, Survivability", effect = "+4 Defense, +10 Stamina" },
                    { 20025, "Enchant Chest - Greater Stats", "alt", spell = true, label = "Threat, Balanced Raid", effect = "+4 all stats" },
                    { 13941, "Enchant Chest - Stats", "alt", spell = true, label = "Affordable", effect = "+3 all stats" },
                } },
                { key = "WRIST", label = "Wrists", gear = "WRIST", items = {
                    { 20011, "Enchant Bracer - Superior Stamina", "pick", spell = true, effect = "+9 Stamina" },
                    { 1248665, "Enchant Bracer - Superior Deflection", "alt", spell = true, label = "Surv Raid", effect = "+9 Defense" },
                    { 20010, "Enchant Bracer - Superior Strength", "alt", spell = true, label = "Threat", effect = "+9 Strength" },
                    { 13939, "Enchant Bracer - Greater Strength", "alt", spell = true, label = "Threat Affordable", effect = "+7 Strength" },
                } },
                { key = "HANDS", label = "Hands", gear = "HANDS", items = {
                    { 279258, "Wild Leather Armor Kit", "pick", label = "Balanced, Survivability", effect = "+4 Defense, +10 Stamina" },
                    { 1248640, "Enchant Gloves - Superior Strength", "alt", spell = true, label = "Threat, Balanced Raid", effect = "+15 Strength" },
                    { 15564, "Rugged Armor Kit", "alt", label = "Affordable", effect = "+5 Stamina, +40 Armor" },
                    { 252488, "Forceful Rugged Armor Kit", "alt", label = "Threat Affordable", effect = "+10 Attack Power, +40 Armor" },
                } },
                { key = "LEGS", label = "Legs", gear = "LEGS", items = {
                    { 279258, "Wild Leather Armor Kit", "pick", effect = "+4 Defense, +10 Stamina" },
                    { 11645, "Lesser Arcanum of Voracity", "alt", label = "Threat", effect = "+8 Strength (head or legs)" },
                    { 11642, "Lesser Arcanum of Constitution", "alt", label = "Balanced Affordable", effect = "+150 Health (head or legs)" },
                } },
                { key = "FEET", label = "Feet", gear = "FEET", items = {
                    { 279258, "Wild Leather Armor Kit", "pick", effect = "+4 Defense, +10 Stamina" },
                    { 1328948, "Enchant Boots - Speed", "alt", spell = true, label = "Threat, Affordable", effect = "+8% movement speed" },
                    { 20023, "Enchant Boots - Greater Agility", "alt", spell = true, label = "Threat Raid", effect = "+7 Agility" },
                } },
            },
        },
    },
})
