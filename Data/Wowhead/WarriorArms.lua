-- Arms Warrior BiS data.
-- Source of truth: Wowhead "Arms Warrior DPS Best in Slot (BiS) Gear - WoW: Forever",
-- https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear  (shoop, updated 2026-12-16)
-- 2026-12-16: "Raid BiS" / "Pre-Raid" set tabs; the guide is a work in progress - only the head and shoulder
-- tables are updated for the raid, the other slot tables are still the pre-raid ones (kept in phase1).
-- Items and their sources live in Data/Items.lua. See WarriorProtection.lua for how to add a phase.
local _, ns = ...

local phase1 = {
    key = "p1",
    name = "Phase 0",
    sub = "Pre-BiS",
    source = "Wowhead - Arms Warrior BiS (Phase 1)",

    slots = {
        HEAD = {
            { 12640, "bis" }, { 20521, "great" }, { 12587, "good" }, { 13404, "good" },
        },
        SHOULDER = {
            { 22241, "bis" }, { 271956, "great", horde = 272106 },
            { 272637, "great", label = "Great with 2-set", alliance = 272741 },
            { 12927, "great" }, { 275737, "great" }, { 20517, "option" },
        },
        BACK = {
            { 272414, "bis" }, { 13340, "great" }, { 22337, "good" },
        },
        CHEST = {
            { 252484, "bis" }, { 226862, "great" }, { 11726, "great" }, { 13944, "good" }, { 280073, "good" },
        },
        WRIST = {
            { 13400, "bis" }, { 12936, "great" }, { 280061, "great" }, { 280010, "good" },
        },
        HANDS = {
            { 15063, "bis" }, { 271940, "bis", horde = 272095 }, { 226861, "great" }, { 18722, "good" },
        },
        WAIST = {
            { 272403, "bis" }, { 20041, "great", horde = 20204 }, { 13142, "great" }, { 13959, "good" },
        },
        LEGS = {
            { 15062, "bis" }, { 22672, "bis", horde = 22651 }, { 226859, "good" }, { 280024, "good" }, { 12963, "option" },
        },
        FEET = {
            { 226857, "bis" }, { 272477, "great", label = "Great with 2-set", alliance = 272716 },
            { 14616, "good" }, { 287033, "option" },
        },
        NECK = {
            { 15411, "bis" }, { 19491, "bis" }, { 22150, "great" }, { 11933, "good" }, { 17044, "good" },
        },
        FINGER = {
            { 19325, "bis" }, { 272408, "bis" }, { 12548, "great" }, { 17713, "great" }, { 13098, "great" },
            { 2246, "good" }, { 22255, "option" },
        },
        TRINKET = {
            { 22321, "bis" }, { 13965, "bis" }, { 11815, "situ", label = "BiS Situational" },
            { 19289, "situ" }, { 13209, "situ" }, { 13382, "situ" },
        },
        TWOHAND = {
            { 647, "bis" }, { 12592, "great" }, { 13505, "great" }, { 19323, "good" }, { 1263, "good" },
            { 18520, "good" }, { 13163, "good" }, { 19106, "good" }, { 280056, "option", label = "Decent" },
        },
        RANGED = {
            { 19107, "bis" }, { 18323, "great" }, { 280020, "great" }, { 280083, "good" }, { 16996, "good" },
            { 2100, "option" },
        },
    },

    tips = {
        SHOULDER = "\"Great with 2-set\": the Premier PvP pieces are strongest when you wear two of them (shoulders + boots).",
        HANDS = "Devilsaur Gauntlets + Devilsaur Leggings form the Devilsaur 2-set: +2% Hit.",
        LEGS = "Devilsaur Leggings + Devilsaur Gauntlets form the Devilsaur 2-set: +2% Hit.",
        FEET = "\"Great with 2-set\": Premier Mortarplate Boots pair with the Premier shoulders.",
        TRINKET = "Situational trinkets shine against certain enemies - Hand of Justice becomes the best one against dwarves.",
    },

    sets = {
        { key = "prebis", name = "Pre-raid BiS", short = "Set", color = { 1.00, 0.82, 0.30 },
          icon = "Interface\\Icons\\Ability_Warrior_SavageBlow",
          desc = "Best set against a standard enemy. Exalted PvP reputations are left out (except Alterac Valley).",
          items = { HEAD = 12640, NECK = 15411, SHOULDER = 22241, BACK = 272414, CHEST = 252484, WRIST = 13400,
                    HANDS = 15063, WAIST = 272403, LEGS = 15062, FEET = 226857, FINGER = { 272408, 19325 },
                    TRINKET = { 22321, 13965 }, TWOHAND = 647, RANGED = 19107 } },
    },
}

-- Phase 1 raids (Onyxia's Lair, Hyjal Summit, Barrow Deeps). Head and shoulders follow the guide's updated tables;
-- the other slots hold only the "Raid BiS" set pick until the guide's tables are updated.
local SET_NOTE = "The guide's ranking for this slot is not updated for the raid yet - this is its Raid BiS set pick."
local phaseRaid = {
    key = "t1",
    name = "Phase 1",
    sub = "Hyjal Summit",
    source = "Wowhead - shoop - updated 2026-12-16 (work in progress)",

    slots = {
        HEAD = {
            { 278488, "bis" }, { 12640, "great", label = "Pre-BiS" }, { 280904, "great" }, { 278258, "good" },
            { 20521, "budget", label = "Budget Pre-BiS" },
        },
        SHOULDER = {
            { 280903, "bis", label = "BiS 2-set" }, { 278297, "bis" }, { 271956, "great", horde = 272106 },
            { 278410, "situ", label = "Good vs Beasts" }, { 278421, "situ", label = "Good vs Elementals" },
            { 22241, "good", label = "Pre-BiS" },
        },
        NECK     = { { 279498, "bis", label = "Raid set" } },
        BACK     = { { 18204, "bis", label = "Raid set" } },
        CHEST    = { { 278452, "bis", label = "Raid set" } },
        WRIST    = { { 278977, "bis", label = "Raid set" } },
        HANDS    = { { 278537, "bis", label = "Raid set" } },
        WAIST    = { { 278308, "bis", label = "Raid set" } },
        LEGS     = { { 278486, "bis", label = "Raid set" } },
        FEET     = { { 280900, "bis", label = "Raid set" } },
        FINGER   = { { 280212, "bis", label = "Raid set" }, { 278311, "bis", label = "Raid set" } },
        TRINKET  = { { 11815, "bis", label = "Raid set" }, { 22321, "bis", label = "Raid set" } },
        TWOHAND  = { { 272604, "bis", label = "Raid set", alliance = 272851 } },
        RANGED   = { { 278666, "bis", label = "Raid set" } },
    },

    tips = {
        HEAD = "Thaloruun (The Wild King, last boss of Hyjal Summit) beats every other helm by 1.5%+ DPS; Lionheart Helm is still second.",
        SHOULDER = "Shoulders of Glory and Thundercrest Pauldrons are nearly equal - take the tier piece if you also have Greaves of Glory. Enrage now rewards being crit, so Defense costs a little.",
        NECK = SET_NOTE, BACK = SET_NOTE, CHEST = SET_NOTE, WRIST = SET_NOTE, HANDS = SET_NOTE, WAIST = SET_NOTE,
        LEGS = SET_NOTE, FEET = SET_NOTE, FINGER = SET_NOTE, TRINKET = SET_NOTE, TWOHAND = SET_NOTE, RANGED = SET_NOTE,
    },

    sets = {
        { key = "raidbis", name = "Raid BiS", short = "Raid", color = { 1.00, 0.50, 0.00 },
          icon = "Interface\\Icons\\Ability_Warrior_SavageBlow",
          desc = "Best set currently attainable in the raids. Blizzard plans to raise Strength on raid items, so this list may still change.",
          items = { HEAD = 278488, NECK = 279498, SHOULDER = 280903, BACK = 18204, CHEST = 278452, WRIST = 278977,
                    HANDS = 278537, WAIST = 278308, LEGS = 278486, FEET = 280900, FINGER = { 280212, 278311 },
                    TRINKET = { 11815, 22321 }, TWOHAND = 272604, RANGED = 278666 } },
    },
}

ns:AddGuide("WARRIOR_ARMS", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear",
    phases = { phase1, phaseRaid },
})
