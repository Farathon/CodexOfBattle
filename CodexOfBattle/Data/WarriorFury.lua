-- Fury Warrior BiS data.
-- Source of truth: Wowhead "Fury Warrior DPS Best in Slot (BiS) Gear - WoW: Forever",
-- https://www.wowhead.com/forever/guide/classes/warrior/fury/bis-gear
-- Items and their sources live in Data/Items.lua. See WarriorProtection.lua for how to add a phase.
local _, ns = ...

local phase1 = {
    key = "p1",
    name = "Phase 1",
    sub = "Pre-raid",
    source = "Wowhead - Fury Warrior BiS (Phase 1)",

    slots = {
        HEAD = {
            { 12640, "bis" }, { 12587, "great" }, { 20521, "good" }, { 11735, "good" },
        },
        SHOULDER = {
            { 22241, "bis" }, { 12927, "great" }, { 14503, "good" }, { 20517, "option" },
        },
        BACK = {
            { 272414, "bis" }, { 13340, "great" }, { 11626, "good" }, { 22337, "option" },
        },
        CHEST = {
            { 252484, "bis" }, { 252483, "great" }, { 11726, "good" }, { 13944, "option" },
        },
        WRIST = {
            { 12936, "bis" }, { 19578, "bis" }, { 13400, "good" }, { 18375, "option" },
        },
        HANDS = {
            { 272095, "bis", alliance = 271940 }, { 15063, "bis" }, { 226861, "good" }, { 19049, "option" },
        },
        WAIST = {
            { 272403, "bis" }, { 272791, "good", horde = 272512 }, { 13959, "good" },
        },
        LEGS = {
            { 15062, "bis" }, { 22672, "bis", horde = 22651 }, { 13498, "good" }, { 226859, "option" },
        },
        FEET = {
            { 287033, "bis" }, { 226857, "bis" }, { 12555, "good" }, { 13967, "good" },
        },
        NECK = {
            { 15411, "bis" }, { 19491, "bis" }, { 22150, "good" }, { 12929, "option" },
        },
        FINGER = {
            { 272408, "bis" }, { 19325, "bis" }, { 12548, "good" }, { 13098, "good" }, { 17713, "good" },
        },
        TRINKET = {
            { 13965, "bis" }, { 22321, "bis" }, { 13209, "good" }, { 272437, "option" }, { 11815, "option" },
            { 260205, "option" },
        },
        MAINHAND = {
            { 22384, "bis" }, { 11684, "bis" }, { 12940, "great" }, { 19104, "good", horde = 19103 },
            { 6622, "good" }, { 13361, "good" },
        },
        TWOHAND = {
            { 647, "bis" }, { 12592, "bis" }, { 19323, "great" }, { 13505, "great" }, { 18520, "good" },
        },
        OFFHAND = {
            { 22384, "bis" }, { 871, "bis" }, { 19104, "good", horde = 19103 }, { 12939, "good" }, { 15806, "good" },
        },
        RANGED = {
            { 19107, "bis" }, { 12651, "bis" }, { 18323, "great" }, { 280020, "great" },
        },
    },

    -- Short paraphrased notes from the guide.
    tips = {
        HEAD = "Lionheart Helm is back and clearly ahead of the other options.",
        SHOULDER = "Several good options - pick based on whether you still need Hit.",
        BACK = "Howler's Furs is a guaranteed buy with Tarnished Undermine Reals.",
        CHEST = "Crafted leather chests lead this slot for now.",
        WRIST = "Wrists are a cheap slot to squeeze in extra Hit.",
        HANDS = "Devilsaur Gauntlets win with the Devilsaur 2-set; the Darkspear Islands gauntlets are great if you grind the rep.",
        WAIST = "The best belt is an easy buy with Tarnished Undermine Reals.",
        LEGS = "Use Devilsaur Leggings to complete the Devilsaur 2-set (+2% Hit).",
        FEET = "Furbolg boots have Expertise but no Stamina; T0.5 Battleboots have Hit, so they lose value above the cap.",
        NECK = "Mark of Fordring and Amulet of the Darkmoon are equal for DPS; the Amulet adds Stamina but costs gold.",
        FINGER = "One ring from Undermine Reals, the other from Alterac Valley reputation.",
        TRINKET = "Depends on fight length, enemy type and biome; Blackhand's Breadth and Heart of Wyrmthalak are the general picks.",
        MAINHAND = "Prefer a slow main hand to get the most from extra-attack effects like Windfury Totem.",
        TWOHAND = "Dual wield is slightly ahead, but a two-hander is a valid option.",
        OFFHAND = "Off-hand speed barely matters - look for good procs and stats.",
    },

    sets = {
        { key = "prebis", name = "Pre-raid BiS", short = "Set", color = { 1.00, 0.82, 0.30 },
          icon = "Interface\\Icons\\Ability_Warrior_InnerRage",
          desc = "Dual-wield pre-raid set: crafted and dropped items plus one Tier 0.5 piece.",
          items = { HEAD = 12640, NECK = 15411, SHOULDER = 22241, BACK = 272414, CHEST = 252484, WRIST = 12936,
                    HANDS = 15063, WAIST = 272403, LEGS = 15062, FEET = 226857, FINGER = { 272408, 19325 },
                    TRINKET = { 22321, 13965 }, MAINHAND = 22384, OFFHAND = 871, RANGED = 12651 } },
    },
}

ns:RegisterSpec({
    key = "WARRIOR_FURY",
    class = "WARRIOR",
    name = "Fury Warrior",
    short = "Fury",
    slotLabels = { MAINHAND = "Main Hand", OFFHAND = "Off-Hand" },
    icon = "Interface\\Icons\\Ability_Warrior_InnerRage",
    phases = { phase1 },
})
