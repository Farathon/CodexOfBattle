-- Protection Warrior BiS data - Icy Veins.
-- Source: Icy Veins "World of Warcraft: Forever Protection Warrior - Gear and Best in Slot" (Abide),
-- https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot  (updated 2026-11-24)
--
-- How this guide is built (differs from Wowhead): three gear styles (Balanced / Threat / Survivability),
-- each with a complete Pre-Raid and an Affordable set (Raid lists not published yet), plus "other options"
-- tables per slot where every item carries category tags instead of a Great/Good rank.
-- Mapping: "BiS" tag -> rank bis; "Affordable"/"Budget" -> rank budget; anything else -> alt.
-- The remaining tags (Balanced, Defensive, Hit, Block Value...) are kept in `tags`. Within a slot,
-- BiS rows come first, the rest keep the guide's order. Field reference: Data/Wowhead/WarriorProtection.lua.
local _, ns = ...

local VOR_STA = "Lesser Arcanum of Voracity (+8 Stamina)"
local VOR_STR = "Lesser Arcanum of Voracity (+8 Strength)"

local C = {
    bal  = { 1.00, 0.82, 0.30 }, balA  = { 0.82, 0.74, 0.50 },
    thr  = { 1.00, 0.42, 0.36 }, thrA  = { 0.86, 0.58, 0.54 },
    surv = { 0.40, 0.72, 1.00 }, survA = { 0.58, 0.72, 0.88 },
}
local ICON = {
    bal  = "Interface\\Icons\\Ability_Warrior_DefensiveStance",
    thr  = "Interface\\Icons\\Ability_Warrior_BattleShout",
    surv = "Interface\\Icons\\Ability_Defend",
}

local phase1 = {
    key = "p1",
    name = "Phase 1",
    sub = "Pre-raid",
    source = "Icy Veins - Abide - updated 2026-11-24",

    slots = {
        HEAD = {
            { 226869, "bis", tags = "Balanced, Defensive" }, { 12640, "bis", tags = "Offensive, Hit" },
            { 22411, "alt", tags = "Balanced, Hit" }, { 226860, "alt", tags = "Balanced, Offensive" },
            { 12620, "alt", tags = "Defensive" }, { 11746, "budget", label = "Affordable", tags = "Defensive" },
            { 20521, "budget", tags = "Offensive, Hit" },
        },
        SHOULDER = {
            { 226867, "bis", tags = "Balanced" }, { 12557, "alt", tags = "Balanced, Defensive" },
            { 272637, "alt", tags = "Balanced, Offensive", alliance = 272741 }, { 13166, "alt", tags = "Balanced, Hit" },
            { 20517, "budget", tags = "Offensive, Hit" }, { 287022, "alt", tags = "Offensive, Expertise" },
            { 16733, "alt", tags = "Balanced" },
        },
        BACK = {
            { 272415, "bis", tags = "Balanced, Hit" }, { 272414, "bis", tags = "Offensive, Hit" },
            { 18511, "alt", tags = "Defensive, Avoidance" }, { 13397, "alt", tags = "Balanced, Defensive" },
            { 13340, "alt", tags = "Offensive", note = "Full threat cloak - no Stamina." }, { 18495, "alt", tags = "Defensive" },
        },
        CHEST = {
            { 226862, "bis", tags = "Balanced, Offensive, Hit" }, { 12895, "alt", tags = "Balanced" },
            { 226872, "alt", tags = "Defensive" }, { 10845, "budget", label = "Affordable", tags = "Balanced, Defensive" },
            { 15413, "budget", tags = "Defensive" }, { 11726, "alt", tags = "Offensive" },
            { 18503, "alt", tags = "Defensive" }, { 280073, "alt", tags = "Balanced, Hit" },
        },
        WRIST = {
            { 13951, "bis", tags = "Balanced, Defensive" }, { 226865, "alt", tags = "Defensive" },
            { 280010, "alt", tags = "Balanced, Hit" }, { 280061, "alt", tags = "Balanced, Hit" },
            { 12936, "alt", tags = "Offensive, Hit" }, { 13400, "budget", tags = "Offensive" },
            { 226863, "alt", tags = "Balanced" }, { 16735, "budget", label = "Affordable" },
        },
        HANDS = {
            { 226870, "bis", tags = "Balanced, Defensive" }, { 12639, "alt", tags = "Balanced" },
            { 280086, "alt", tags = "Balanced, Hit" }, { 226861, "alt", tags = "Offensive" },
            { 13162, "budget", tags = "Offensive" }, { 13963, "alt", tags = "Offensive, Hit" },
            { 14525, "budget", label = "Affordable", tags = "Defensive" }, { 16737, "budget", label = "Affordable" },
        },
        WAIST = {
            { 226866, "bis", tags = "Balanced, Defensive" }, { 272403, "bis", tags = "Balanced" },
            { 13142, "alt", tags = "Offensive, Hit" }, { 276742, "alt", tags = "Offensive, AoE" },
            { 13502, "alt", tags = "Defensive" }, { 16736, "budget", tags = "Balanced" },
        },
        LEGS = {
            { 13498, "bis", tags = "Balanced, Offensive, Expertise" }, { 226868, "alt", tags = "Defensive, Block Value" },
            { 14554, "alt", tags = "Offensive, Balanced" }, { 18690, "alt", tags = "Defensive" },
            { 12935, "alt", tags = "Defensive, Avoidance" }, { 16732, "alt", tags = "Balanced, Block Value" },
        },
        FEET = {
            { 226871, "bis", tags = "Balanced, Hit" }, { 287033, "alt", tags = "Offensive, Expertise" },
            { 226857, "alt", tags = "Offensive, Hit" }, { 13381, "alt", tags = "Defensive, Block Chance" },
            { 18521, "alt", tags = "Defensive" }, { 13259, "alt", tags = "Balanced" }, { 16734, "alt", tags = "Balanced" },
            { 14616, "budget", label = "Affordable", tags = "Offensive, Hit" }, { 11787, "budget", label = "Affordable" },
        },
        NECK = {
            { 275736, "bis", tags = "Balanced, Hit" }, { 19491, "alt", tags = "Balanced" },
            { 22150, "alt", tags = "Offensive, Hit" }, { 15411, "alt", tags = "Offensive" },
            { 13177, "alt", tags = "Defensive, Avoidance" },
        },
        FINGER = {
            { 272408, "bis", tags = "Balanced, Hit" }, { 19325, "bis", tags = "Balanced, Offensive, Hit" },
            { 272409, "bis", tags = "Defensive" }, { 2246, "alt", tags = "Balanced" },
            { 17713, "alt", tags = "Offensive, Hit" }, { 280015, "alt", tags = "Balanced, Hit" },
            { 11669, "alt", tags = "Defensive" }, { 13373, "alt", tags = "Defensive" }, { 13098, "alt", tags = "Offensive" },
        },
        TRINKET = {
            { 272437, "bis", tags = "Balanced, Expertise" },
            { 270275, "bis", tags = "Balanced, Offensive, Hit", horde = 19120,
              note = "Attack Power bonus tripled in Forest and Grassland areas." },
            { 18466, "alt", tags = "Balanced, Block Value" }, { 272440, "alt", tags = "Defensive" },
            { 13965, "alt", tags = "Offensive" }, { 14557, "alt", tags = "Defensive" },
            { 18370, "alt", tags = "Defensive, Avoidance" }, { 22321, "alt", tags = "Offensive" },
            { 11815, "alt", tags = "Offensive" }, { 13382, "alt", tags = "Offensive, AoE, Hit" },
            { 11810, "alt", tags = "Defensive, AoE" },
        },
        MAINHAND = {
            { 13952, "bis", tags = "Balanced, Offensive, Affordable" }, { 280022, "bis", tags = "Defensive, Block Value" },
            { 11684, "alt", tags = "Offensive" }, { 12590, "alt", tags = "Offensive" },
            { 22384, "alt", tags = "Offensive, Hit" }, { 12798, "alt", tags = "Armor Reduction" },
            { 18376, "alt", tags = "Defensive" }, { 15806, "budget", tags = "Balanced" },
        },
        OFFHAND = {
            { 19321, "bis", tags = "Balanced" }, { 18499, "bis", tags = "Defensive, Block Value" },
            { 12602, "alt", tags = "Defensive" }, { 1169, "alt", tags = "Offensive, Expertise" },
            { 1168, "alt", tags = "Offensive, AoE" }, { 13375, "alt", tags = "Offensive, AoE" },
            { 280063, "alt", tags = "Balanced, Block Value" },
        },
        RANGED = {
            { 18323, "bis", tags = "Balanced, Hit" }, { 12651, "alt", tags = "Offensive, Hit" },
            { 280020, "alt", tags = "Balanced, Hit" }, { 18738, "alt", tags = "Defensive" },
            { 16996, "budget", label = "Affordable", tags = "Defensive" }, { 2100, "alt", tags = "Offensive" },
            { 280083, "alt", tags = "Balanced" },
        },
    },

    enchants = {
        HEAD = { { "Best", VOR_STA }, { "Threat", VOR_STR } },
        NECK = { { "Best", "Enchant Necklace - Deflection" } },
        SHOULDER = { { "Best", "Chromatic Mantle of the Dawn" } },
        BACK = { { "Best", "Enchant Cloak - Agility" } },
        CHEST = { { "Best", "Enchant Chest - Greater Stats" }, { "Affordable", "Enchant Chest - Stats" } },
        WRIST = { { "Best", "Enchant Bracer - Superior Stamina" }, { "Threat", "Enchant Bracer - Superior Strength" } },
        HANDS = { { "Best", "Enchant Gloves - Greater Agility" }, { "Threat", "Enchant Gloves - Greater Strength" } },
        LEGS = { { "Best", VOR_STA }, { "Threat", VOR_STR } },
        FEET = { { "Best", "Enchant Boots - Speed" } },
        MAINHAND = { { "Best", "Enchant Weapon - Crusader" }, { "Affordable", "Enchant Weapon - Recovery" } },
        OFFHAND = { { "Best", "Enchant Shield - Greater Stamina" }, { "Threat", "Thorium Shield Spike" } },
    },

    -- The guide's complete sets: 3 styles x (Pre-Raid, Affordable). Each set lists its own enchants.
    sets = {
        { key = "balanced", name = "Balanced", short = "Bal", color = C.bal, icon = ICON.bal,
          desc = "Pre-Raid BiS mixing threat and mitigation - the default pick. Built around Tier 0.5 (Dungeon Set 2).",
          items = { HEAD = 226869, NECK = 275736, SHOULDER = 226867, BACK = 272415, CHEST = 226862, WRIST = 13951,
                    HANDS = 226870, WAIST = 226866, LEGS = 13498, FEET = 226871, FINGER = { 272408, 19325 },
                    TRINKET = { 272437, 270275 }, MAINHAND = 13952, OFFHAND = 19321, RANGED = 18323 },
          enchants = { HEAD = VOR_STA, NECK = "Enchant Necklace - Deflection", SHOULDER = "Chromatic Mantle of the Dawn",
                       BACK = "Enchant Cloak - Agility", CHEST = "Enchant Chest - Greater Stats",
                       WRIST = "Enchant Bracer - Superior Stamina", HANDS = "Enchant Gloves - Greater Agility",
                       LEGS = VOR_STA, FEET = "Enchant Boots - Speed", MAINHAND = "Enchant Weapon - Crusader",
                       OFFHAND = "Enchant Shield - Greater Stamina" } },
        { key = "threat", name = "Threat", short = "Thr", color = C.thr, icon = ICON.thr,
          desc = "Pure threat; several pieces carry no Stamina. Swap Blackskull Shield for The Immovable Object if you take too much damage.",
          items = { HEAD = 12640, NECK = 15411, SHOULDER = 287022, BACK = 13340, CHEST = 226862, WRIST = 12936,
                    HANDS = 226861, WAIST = 272403, LEGS = 13498, FEET = 287033, FINGER = { 272408, 19325 },
                    TRINKET = { 272437, 13965 }, MAINHAND = 13952, OFFHAND = 1169, RANGED = 18323 },
          enchants = { HEAD = VOR_STR, NECK = "Enchant Necklace - Strength", BACK = "Enchant Cloak - Agility",
                       CHEST = "Enchant Chest - Greater Stats", WRIST = "Enchant Bracer - Superior Strength",
                       HANDS = "Enchant Gloves - Greater Strength", LEGS = VOR_STR, FEET = "Enchant Boots - Speed",
                       MAINHAND = "Enchant Weapon - Crusader", OFFHAND = "Thorium Shield Spike" } },
        { key = "survival", name = "Survivability", short = "Surv", color = C.surv, icon = ICON.surv,
          desc = "For very hard-hitting bosses or off-tanking: Armor, Stamina, mitigation and avoidance over threat.",
          items = { HEAD = 226869, NECK = 275736, SHOULDER = 226867, BACK = 18511, CHEST = 226862, WRIST = 13951,
                    HANDS = 226870, WAIST = 226866, LEGS = 12935, FEET = 226871, FINGER = { 272408, 2246 },
                    TRINKET = { 272437, 18466 }, MAINHAND = 280022, OFFHAND = 19321, RANGED = 18738 },
          enchants = { HEAD = VOR_STA, NECK = "Enchant Necklace - Deflection", SHOULDER = "Chromatic Mantle of the Dawn",
                       BACK = "Enchant Cloak - Agility", CHEST = "Enchant Chest - Greater Stats",
                       WRIST = "Enchant Bracer - Superior Stamina", HANDS = "Enchant Gloves - Greater Agility",
                       LEGS = VOR_STA, FEET = "Enchant Boots - Speed", MAINHAND = "Enchant Weapon - Crusader",
                       OFFHAND = "Enchant Shield - Greater Stamina" } },
        { key = "balancedA", name = "Balanced (Affordable)", short = "Bal-A", color = C.balA, icon = ICON.bal,
          desc = "Cheaper balanced set: three Valor pieces for Defense, Hit from Brigam Girdle and Blackstone Ring.",
          items = { HEAD = 22411, NECK = 275736, SHOULDER = 16733, BACK = 272415, CHEST = 10845, WRIST = 16735,
                    HANDS = 16737, WAIST = 13142, LEGS = 13498, FEET = 11787, FINGER = { 272408, 17713 },
                    TRINKET = { 272437, 13965 }, MAINHAND = 13952, OFFHAND = 18499, RANGED = 18323 },
          enchants = { HEAD = VOR_STA, NECK = "Enchant Necklace - Deflection", SHOULDER = "Chromatic Mantle of the Dawn",
                       BACK = "Enchant Cloak - Agility", CHEST = "Enchant Chest - Stats",
                       WRIST = "Enchant Bracer - Superior Stamina", LEGS = VOR_STA, FEET = "Enchant Boots - Speed",
                       MAINHAND = "Enchant Weapon - Recovery", OFFHAND = "Enchant Shield - Greater Stamina" } },
        { key = "threatA", name = "Threat (Affordable)", short = "Thr-A", color = C.thrA, icon = ICON.thr,
          desc = "Quest rewards Fury Visor and Voone's Vice Grips supply Hit; Voracity (+8 Stamina) on helm and legs.",
          items = { HEAD = 20521, NECK = 15411, SHOULDER = 287022, BACK = 272414, CHEST = 280073, WRIST = 13400,
                    HANDS = 13963, WAIST = 272403, LEGS = 13498, FEET = 14616, FINGER = { 272408, 17713 },
                    TRINKET = { 272437, 13965 }, MAINHAND = 13952, OFFHAND = 1169, RANGED = 280020 },
          enchants = { HEAD = VOR_STA, BACK = "Enchant Cloak - Agility", CHEST = "Enchant Chest - Stats",
                       WRIST = "Enchant Bracer - Superior Strength", HANDS = "Enchant Gloves - Greater Strength",
                       LEGS = VOR_STA, FEET = "Enchant Boots - Speed", MAINHAND = "Enchant Weapon - Recovery",
                       OFFHAND = "Thorium Shield Spike" } },
        { key = "survivalA", name = "Survivability (Affordable)", short = "Surv-A", color = C.survA, icon = ICON.surv,
          desc = "Golem Skull Helm and Boneclenched Gauntlets bring Stamina and Defense; Voracity (+8 Stamina) on helm and legs.",
          items = { HEAD = 11746, NECK = 275736, SHOULDER = 16733, BACK = 272415, CHEST = 10845, WRIST = 16735,
                    HANDS = 14525, WAIST = 16736, LEGS = 12935, FEET = 11787, FINGER = { 272408, 272409 },
                    TRINKET = { 272437, 18466 }, MAINHAND = 280022, OFFHAND = 12602, RANGED = 16996 },
          enchants = { HEAD = VOR_STA, BACK = "Enchant Cloak - Agility", CHEST = "Enchant Chest - Stats",
                       WRIST = "Enchant Bracer - Superior Stamina", HANDS = "Enchant Gloves - Greater Agility",
                       LEGS = VOR_STA, FEET = "Enchant Boots - Speed", MAINHAND = "Enchant Weapon - Recovery",
                       OFFHAND = "Enchant Shield - Greater Stamina" } },
    },
}

ns:AddGuide("WARRIOR_PROTECTION", "icyveins", {
    author = "Abide",
    url = "https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-gear-best-in-slot",
    phases = { phase1 },
})
