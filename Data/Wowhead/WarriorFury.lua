-- Fury Warrior BiS data.
-- Source of truth: Wowhead "Fury Warrior DPS Best in Slot (BiS) Gear - WoW: Forever",
-- https://www.wowhead.com/forever/guide/classes/warrior/fury/bis-gear  (Babyhoof, updated 2026-12-26)
-- Since 2026-12-16 the per-slot tables include raid items; the pre-raid phase below keeps the earlier lists
-- (its "Pre Raid BiS" set is unchanged).
-- Items and their sources live in Data/Items.lua. See WarriorProtection.lua for how to add a phase.
local _, ns = ...

local phase1 = {
    key = "p1",
    name = "Phase 0",
    sub = "Pre-BiS",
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

-- Phase 1 raids (Onyxia's Lair, Hyjal Summit, Barrow Deeps): the guide's updated per-slot tables + "Phase 1 Raid BiS" set.
local phaseRaid = {
    key = "t1",
    name = "Phase 1",
    sub = "Hyjal Summit",
    source = "Wowhead - Babyhoof - updated 2026-12-26",

    slots = {
        HEAD = {
            { 278488, "bis" }, { 12640, "bis" }, { 280904, "great" }, { 278258, "great" }, { 12587, "good" },
            { 20521, "good" }, { 11735, "good" },
        },
        SHOULDER = {
            { 278915, "bis" }, { 280903, "bis" }, { 22241, "great" }, { 12927, "great" }, { 14503, "good" },
            { 20517, "option" },
        },
        BACK = {
            { 18204, "bis" }, { 278412, "bis" }, { 278215, "great" }, { 272414, "great" }, { 13340, "great" },
            { 11626, "good" }, { 22337, "option" },
        },
        CHEST = {
            { 278452, "bis" }, { 278509, "great" }, { 252484, "great" }, { 252483, "great" }, { 11726, "good" },
            { 13944, "option" },
        },
        WRIST = {
            { 278977, "bis" }, { 278322, "bis" }, { 278549, "bis" }, { 12936, "great" }, { 19578, "great" },
            { 13400, "good" }, { 18375, "option" }, { 278948, "set" },
        },
        HANDS = {
            { 278537, "bis" }, { 280899, "great" }, { 278239, "great" }, { 272095, "good", alliance = 271940 },
            { 15063, "good" }, { 226861, "good" }, { 19049, "option" },
        },
        WAIST = {
            { 278308, "bis" }, { 279517, "great" }, { 278965, "great" }, { 272403, "great" },
            { 272791, "good", horde = 272512 }, { 13959, "good" },
        },
        LEGS = {
            { 278486, "bis" }, { 22672, "great", horde = 22651 }, { 15062, "great" }, { 280901, "good" },
            { 13498, "good" }, { 226859, "option" },
        },
        FEET = {
            { 278459, "bis" }, { 280900, "bis" }, { 278930, "great" }, { 287033, "great" }, { 226857, "great" },
            { 12555, "good" }, { 13967, "good" },
        },
        NECK = {
            { 279498, "bis" }, { 18205, "bis" }, { 18404, "great" }, { 15411, "great" }, { 19491, "great" },
            { 22150, "good" }, { 12929, "option" },
        },
        FINGER = {
            { 280212, "bis" }, { 278311, "bis" }, { 278433, "great" }, { 19325, "great" }, { 272408, "good" },
            { 12548, "good", label = "Good (Alliance Only)" }, { 13098, "good" },
        },
        TRINKET = {
            { 19289, "bis" }, { 13965, "bis" }, { 22321, "bis" }, { 13209, "good" }, { 272437, "option" },
            { 11815, "option" }, { 260205, "option" },
        },
        MAINHAND = {
            { 17068, "bis" }, { 278224, "bis" }, { 22384, "bis" }, { 11684, "bis" }, { 12940, "great" },
            { 19104, "good", horde = 19103 }, { 6622, "good" }, { 13361, "good" },
        },
        TWOHAND = {
            { 278217, "bis" }, { 647, "bis" }, { 12592, "great" }, { 19323, "great" }, { 13505, "great" },
            { 18520, "good" },
        },
        OFFHAND = {
            { 18202, "bis" }, { 278224, "great" }, { 22384, "great" }, { 871, "great" },
            { 19104, "good", horde = 19103 }, { 12939, "good" }, { 15806, "good" }, { 276786, "set" },
        },
        RANGED = {
            { 278666, "bis" }, { 19107, "great" }, { 12651, "great" }, { 18323, "great" }, { 280020, "great" },
        },
    },

    -- Short paraphrased notes from the guide.
    tips = {
        HEAD = "Thaloruun is only a hair ahead of Lionheart Helm and needs big Hit swaps plus very rare items. The tier helm loses to Lionheart.",
        SHOULDER = "Pauldrons of Shattered Summits are best, but not far ahead of the tier shoulders - especially with a second tier piece.",
        BACK = "The two raid cloaks are almost equal; Eskhandar's Pelt edges ahead against humanoids.",
        CHEST = "Warplate of Burden is the best chest even without its special conditions.",
        WRIST = "The raid bracers are nearly identical, Nightwarden Bindings slightly ahead - take the one that helps your Hit cap.",
        WAIST = "Moonsplitter Cord leads, but the other belts are within single-digit DPS.",
        LEGS = "Mortal King Legguards far outclass every other leg option this tier.",
        FEET = "Tier boots are the ideal slot for the 2-piece bonus. Direclaw Greaves win by 1 Strength, but cost survivability, are harder to get and give no set bonus.",
        NECK = "Locket of Forbidden Love is an ultra-rare item level 75 chase drop. Eskhandar's Collar shines with its 3-piece set or against humanoids.",
        TRINKET = "Depends on fight length, enemy type and biome; Blackhand's Breadth and Heart of Wyrmthalak are the general picks.",
        MAINHAND = "Prefer a slow main hand for extra-attack effects like Windfury Totem. Enemy- or biome-conditional weapons usually win where they apply.",
        TWOHAND = "Dual wield is slightly ahead, but a two-hander is a valid option.",
        OFFHAND = "Any 51 DPS one-hander is fine in the off hand; enemy- or biome-conditional weapons win where they apply.",
    },

    sets = {
        { key = "raidbis", name = "Raid BiS", short = "Raid", color = { 1.00, 0.50, 0.00 },
          icon = "Interface\\Icons\\Ability_Warrior_InnerRage",
          desc = "Dual-wield Phase 1 raid set: raid drops in every slot, plus the best conditional trinkets.",
          items = { HEAD = 278488, NECK = 279498, SHOULDER = 278915, BACK = 18204, CHEST = 278452, WRIST = 278948,
                    HANDS = 278537, WAIST = 278308, LEGS = 278486, FEET = 278459, FINGER = { 280212, 278311 },
                    TRINKET = { 19289, 22321 }, MAINHAND = 17068, OFFHAND = 276786, RANGED = 278666 } },
    },
}

ns:AddGuide("WARRIOR_FURY", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/fury/bis-gear",
    phases = { phase1, phaseRaid },
})
