-- Arms Warrior BiS data.
-- Source of truth: Wowhead "Arms Warrior DPS Best in Slot (BiS) Gear - WoW: Forever",
-- https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear
-- Items and their sources live in Data/Items.lua. See WarriorProtection.lua for how to add a phase.
local _, ns = ...

local phase1 = {
    key = "p1",
    name = "Phase 1",
    sub = "Pre-raid",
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
            { 21995, "bis" }, { 272477, "great", label = "Great with 2-set", alliance = 272716 },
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
                    HANDS = 15063, WAIST = 272403, LEGS = 15062, FEET = 21995, FINGER = { 272408, 19325 },
                    TRINKET = { 22321, 13965 }, TWOHAND = 647, RANGED = 19107 } },
    },
}

ns:RegisterSpec({
    key = "WARRIOR_ARMS",
    class = "WARRIOR",
    name = "Arms Warrior",
    short = "Arms",
    icon = "Interface\\Icons\\Ability_Warrior_SavageBlow",
    phases = { phase1 },
})
