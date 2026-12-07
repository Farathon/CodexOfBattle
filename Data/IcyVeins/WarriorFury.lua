-- Fury Warrior BiS data - Icy Veins.
-- Source: Icy Veins "World of Warcraft: Forever Fury Warrior - Gear and Best in Slot" (Abide),
-- https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-gear-best-in-slot  (updated 2026-11-24)
--
-- Guide layout: a complete Pre-Raid BiS set and an Affordable set (Raid list not published yet), plus
-- "other options" tables per slot with category tags. Mapping: "Full BiS" / "Full and Affordable BiS" -> bis,
-- "Affordable BiS" -> abis, "Budget" -> budget, else alt; remaining tags kept in `tags`.
-- The guide has no two-hand list for Fury (dual wield only). Field reference: Data/Wowhead/WarriorProtection.lua.
local _, ns = ...

local VOR_STR = "Lesser Arcanum of Voracity (+8 Strength)"
local RAPIDITY = "Arcanum of Rapidity (1% attack speed)"

local phase1 = {
    key = "p1",
    name = "Phase 1",
    sub = "Pre-raid",
    source = "Icy Veins - Abide - updated 2026-11-24",

    slots = {
        HEAD = {
            { 12640, "bis", tags = "Hit, Crit" }, { 12587, "abis", tags = "Hit, Crit" },
            { 20521, "budget", tags = "Hit, Crit" }, { 13404, "alt", tags = "Hit, Crit" },
            { 11735, "alt", tags = "Crit" }, { 287019, "alt", tags = "Expertise" },
        },
        SHOULDER = {
            { 22241, "bis" }, { 12927, "abis", tags = "Hit" }, { 12082, "budget", tags = "Hit" },
            { 20517, "budget", tags = "Hit" }, { 287022, "alt", tags = "Expertise" },
        },
        BACK = {
            { 272414, "bis", note = "Used in both Icy Veins sets (its table labels it \"Hunter BiS\")." },
            { 13340, "alt", tags = "Offensive" }, { 11626, "budget", tags = "Offensive" },
        },
        CHEST = {
            { 252484, "bis", tags = "Crit" }, { 11726, "abis", tags = "Crit" },
            { 252483, "alt", tags = "Hit, Crit" }, { 13944, "alt", tags = "Crit" },
        },
        WRIST = {
            { 12936, "bis", tags = "Hit, Crit" }, { 13400, "alt", tags = "Crit" },
            { 280061, "alt", tags = "Hit" }, { 18375, "alt", tags = "Offensive" },
        },
        HANDS = {
            { 15063, "bis", tags = "Crit", note = "With Devilsaur Leggings: +2% Hit." },
            { 226861, "alt", tags = "Crit, Set Bonus" }, { 19049, "alt", tags = "Offensive" },
            { 13957, "alt", tags = "Crit, Undead" },
        },
        WAIST = {
            { 272403, "bis" }, { 13959, "budget", tags = "Crit" }, { 13142, "alt", tags = "Hit" },
            { 19044, "alt", tags = "Offensive" }, { 226864, "alt", tags = "Set Bonus" },
        },
        LEGS = {
            { 15062, "bis", tags = "Crit", note = "With Devilsaur Gauntlets: +2% Hit." },
            { 13498, "budget", tags = "Expertise" }, { 14554, "alt", tags = "Burst" },
            { 12963, "budget", tags = "Hit, Crit" }, { 226859, "alt", tags = "Set Bonus" },
        },
        FEET = {
            { 287033, "bis", tags = "Expertise" }, { 14616, "abis", tags = "Hit" },
            { 226857, "alt", tags = "Hit, Set Bonus" }, { 13967, "alt", tags = "Hit" }, { 12555, "alt", tags = "Offensive" },
        },
        NECK = {
            { 15411, "bis", tags = "Crit" }, { 19491, "alt", tags = "Offensive" },
            { 22150, "alt", tags = "Hit" }, { 11933, "alt", tags = "Attack Power" },
        },
        FINGER = {
            { 19325, "bis", tags = "Hit, Crit" }, { 272408, "bis", tags = "Hit" },
            { 13098, "budget", tags = "Crit" }, { 17713, "budget", tags = "Hit" }, { 18500, "budget", tags = "Hit" },
            { 2246, "alt", tags = "Offensive" }, { 12548, "budget", tags = "Crit" },
        },
        TRINKET = {
            { 13965, "bis", tags = "Crit" }, { 22321, "bis", tags = "Orcs" },
            { 13209, "alt", tags = "Undead" }, { 11815, "alt", tags = "Offensive, Dwarves" },
            { 272437, "alt", tags = "Expertise" }, { 19289, "alt", tags = "Offensive, Aquatic" },
            { 280032, "alt", tags = "Offensive, Dinosaurs" }, { 270275, "budget", tags = "Hit", horde = 19120 },
        },
        MAINHAND = {
            { 22384, "bis", tags = "Hit, Crit" }, { 12940, "abis", tags = "Crit",
              note = "+50 Attack Power with Dal'Rend's Tribal Guardian." },
            { 11684, "alt", tags = "Extra Attacks, Orcs" }, { 19104, "alt", tags = "Reputation", horde = 19103 },
            { 6622, "alt", tags = "Offensive" }, { 13361, "alt", tags = "Life Drain" },
        },
        OFFHAND = {
            { 871, "bis", tags = "Extra Attacks" }, { 19104, "abis", horde = 19103 },
            { 12939, "alt", tags = "Set Bonus", note = "+50 Attack Power with Dal'Rend's Sacred Charge." },
            { 15806, "budget", tags = "Quest" }, { 13368, "alt", tags = "Attack Power" },
        },
        RANGED = {
            { 19107, "bis" }, { 18323, "alt", tags = "Hit, Elementals" }, { 12651, "alt", tags = "Hit" },
            { 280020, "alt", tags = "Hit, Attack Power" }, { 2100, "alt", tags = "Crit" },
        },
    },

    enchants = {
        HEAD = { { "Best", RAPIDITY }, { "Affordable", VOR_STR } },
        NECK = { { "Best", "Enchant Necklace - Strength" } },
        BACK = { { "Best", "Enchant Cloak - Agility" } },
        CHEST = { { "Best", "Enchant Chest - Greater Stats" } },
        WRIST = { { "Best", "Enchant Bracer - Superior Strength" } },
        HANDS = { { "Best", "Enchant Gloves - Greater Strength" } },
        LEGS = { { "Best", RAPIDITY }, { "Affordable", VOR_STR } },
        FEET = { { "Best", "Enchant Boots - Speed" } },
        MAINHAND = { { "Best", "Enchant Weapon - Crusader" } },
        OFFHAND = { { "Best", "Enchant Weapon - Crusader" } },
    },

    sets = {
        { key = "full", name = "Pre-Raid BiS", short = "Full", color = { 1.00, 0.82, 0.30 },
          icon = "Interface\\Icons\\Ability_Warrior_InnerRage",
          desc = "The best gear before raiding, including rare drops and expensive crafts. Crusader on both weapons.",
          items = { HEAD = 12640, NECK = 15411, SHOULDER = 22241, BACK = 272414, CHEST = 252484, WRIST = 12936,
                    HANDS = 15063, WAIST = 272403, LEGS = 15062, FEET = 287033, FINGER = { 19325, 272408 },
                    TRINKET = { 13965, 22321 }, MAINHAND = 22384, OFFHAND = 871, RANGED = 19107 },
          enchants = { HEAD = RAPIDITY, NECK = "Enchant Necklace - Strength", BACK = "Enchant Cloak - Agility",
                       CHEST = "Enchant Chest - Greater Stats", WRIST = "Enchant Bracer - Superior Strength",
                       HANDS = "Enchant Gloves - Greater Strength", LEGS = RAPIDITY, FEET = "Enchant Boots - Speed",
                       MAINHAND = "Enchant Weapon - Crusader", OFFHAND = "Enchant Weapon - Crusader" } },
        { key = "affordable", name = "Affordable", short = "Aff", color = { 0.50, 0.85, 0.60 },
          icon = "Interface\\Icons\\INV_Misc_Coin_02",
          desc = "More accessible picks where the best item is expensive or hard to farm.",
          items = { HEAD = 12587, NECK = 15411, SHOULDER = 12927, BACK = 272414, CHEST = 11726, WRIST = 12936,
                    HANDS = 15063, WAIST = 272403, LEGS = 15062, FEET = 14616, FINGER = { 19325, 272408 },
                    TRINKET = { 13965, 22321 }, MAINHAND = 12940, OFFHAND = 19104, RANGED = 19107 },
          enchants = { HEAD = VOR_STR, NECK = "Enchant Necklace - Strength", BACK = "Enchant Cloak - Agility",
                       CHEST = "Enchant Chest - Greater Stats", WRIST = "Enchant Bracer - Superior Strength",
                       HANDS = "Enchant Gloves - Greater Strength", LEGS = VOR_STR, FEET = "Enchant Boots - Speed",
                       MAINHAND = "Enchant Weapon - Crusader", OFFHAND = "Enchant Weapon - Crusader" } },
    },
}

ns:AddGuide("WARRIOR_FURY", "icyveins", {
    author = "Abide",
    url = "https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-gear-best-in-slot",
    phases = { phase1 },
})
