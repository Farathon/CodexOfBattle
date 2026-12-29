-- Arms Warrior BiS data.
-- Source of truth: Wowhead "Arms Warrior DPS Best in Slot (BiS) Gear - WoW: Forever",
-- https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear  (shoop, updated 2026-12-18)
-- 2026-12-16: "Raid BiS" / "Pre-Raid" set tabs. Since 2026-12-17 (page still dated 2026-12-16, "Reviewed for
-- December 16th") every slot table is updated for the raid (raid phase below); the pre-raid phase keeps the old lists.
-- Ranks as on the page (Amazing / Decent / Fine are ranks of their own); text in brackets is the guide's
-- situational upgrade, e.g. "Great (BiS Elemental)" = Great, BiS against Elementals - kept as the label.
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

-- Phase 1 raids (Onyxia's Lair, Hyjal Summit, Barrow Deeps): the guide's per-slot tables, best to worst.
local phaseRaid = {
    key = "t1",
    name = "Phase 1",
    sub = "Hyjal Summit",
    source = "Wowhead - shoop - updated 2026-12-18",

    slots = {
        HEAD = {
            { 278488, "bis" }, { 12640, "great", label = "Pre-BiS" }, { 280904, "great" }, { 278258, "good" },
            { 20521, "budget", label = "Budget Pre-BiS" },
        },
        SHOULDER = {
            { 280903, "bis", label = "BiS (2-set)" }, { 278297, "bis" }, { 271956, "great", horde = 272106 },
            { 278421, "fine", label = "Fine (Great Elementals)" }, { 278410, "fine", label = "Fine (Great Beasts)" },
            { 22241, "good", label = "Pre-BiS" },
        },
        BACK = {
            { 18204, "bis" }, { 278215, "amazing" }, { 278412, "great" }, { 278962, "good" },
            { 272414, "good", label = "Pre-BiS" },
        },
        CHEST = {
            { 278452, "bis" }, { 278509, "amazing" }, { 252484, "amazing", label = "Amazing (Pre-BiS)" },
            { 11726, "good", label = "Good (Budget Pre-BiS)" }, { 279486, "good" }, { 278935, "good" },
            { 280902, "decent" },
        },
        WRIST = {
            { 278977, "bis" }, { 278322, "amazing" }, { 278549, "great" }, { 13400, "good", label = "Pre-BiS" },
        },
        HANDS = {
            { 278537, "bis" }, { 278239, "great" }, { 280209, "good" }, { 280899, "good" },
            { 271940, "good", horde = 272095 }, { 15063, "good", label = "Pre-BiS" },
        },
        WAIST = {
            { 278308, "bis" }, { 279517, "amazing" }, { 16482, "great", horde = 16547 }, { 278303, "great" },
            { 278965, "great" }, { 278616, "good" }, { 272403, "good", label = "Pre-BiS" },
        },
        LEGS = {
            { 278486, "bis" }, { 22672, "amazing", horde = 22651 }, { 278932, "good" }, { 280901, "good" },
            { 15062, "good", label = "Pre-BiS" },
        },
        FEET = {
            { 280900, "bis" }, { 278459, "amazing" }, { 278919, "great", label = "Great (BiS Elemental)" },
            { 278930, "great", label = "Great (BiS Water)" }, { 278961, "good" },
            { 278214, "fine", label = "Fine (Great Elemental)" }, { 226857, "good", label = "Pre-BiS" },
        },
        NECK = {
            { 279498, "bis" }, { 18205, "great", label = "Great (BiS 2-set Humanoid)" }, { 278933, "great" },
            { 278271, "great" }, { 278475, "great" }, { 18404, "good" },
            { 278980, "good", label = "Good (Great Humanoid)" }, { 278298, "good" }, { 15411, "good", label = "Pre-BiS" },
        },
        FINGER = {
            { 280212, "bis" }, { 278311, "bis" }, { 19325, "great" },
            { 278433, "great", label = "Great (Amazing Haunted)" }, { 275981, "great" }, { 278945, "good" },
            { 278426, "option", label = "Hit option" }, { 272408, "good", label = "Pre-BiS" },
        },
        TRINKET = {
            { 11815, "bis" }, { 22321, "bis" }, { 19289, "amazing", label = "Amazing (BiS Aquatic)" },
            { 13965, "amazing", label = "Amazing (BiS Orcs & Ogres)" },
            { 278487, "situ", label = "Situational (BiS Beast)" }, { 13209, "situ", label = "Situational (BiS Undead)" },
            { 13382, "situ", label = "Situational AoE (Undead)" },
        },
        TWOHAND = {
            { 272604, "bis", alliance = 272851 }, { 278478, "amazing", label = "Amazing (BiS Humanoid)" },
            { 278217, "amazing", label = "Amazing (BiS Undead & Plant)" }, { 647, "amazing", label = "Amazing (Pre-BiS)" },
            { 278678, "great", label = "Great (Amazing Demon)" }, { 278661, "decent" },
            { 280206, "decent", label = "Decent (Great Demon, Amazing Undead)" }, { 278669, "fine" }, { 19323, "fine" },
            { 18520, "budget", label = "Budget Pre-BiS" },
        },
        RANGED = {
            { 278666, "bis" }, { 278260, "amazing", label = "Amazing (BiS Undead)" },
            { 228165, "great", label = "Great (Amazing Dragonkin)" }, { 19107, "good", label = "Pre-BiS" },
            { 18323, "good", label = "Pre-BiS (Hit option)" },
        },
    },

    -- Short paraphrased notes from the guide.
    tips = {
        HEAD = "Thaloruun (The Wild King, last boss of Hyjal Summit) beats Lionheart Helm by 1.5% DPS; Lionheart is still worth it until you clear the raid.",
        SHOULDER = "Shoulders of Glory and Thundercrest Pauldrons are nearly equal - take the tier piece if you also have Greaves of Glory. Enrage now rewards being crit, so Defense costs a little.",
        BACK = "Eskhandar's Pelt gives Hit needed for 8% and is best vs Humanoids (pair it with Eskhandar's Collar). Drape of the Black Thorn wins when you don't need the Hit.",
        CHEST = "Warplate of Burden is by far the best raid chest, even better with a full inventory. Timbermaw Tunic is now third, but still strong.",
        WRIST = "In full raid BiS this slot supplies Hit. With Hit to spare (e.g. Lionheart Helm) Bearclaw Bracers or Bracers of Royal Authority clearly beat the leather bracers.",
        HANDS = "Great-Horn Gauntlets are best even without needing Hit, and better still against Beasts.",
        WAIST = "Moonsplitter Cord helps reach 8% Hit; if you don't need the Hit, Frost Giant Belt (Hyjal trash) is better.",
        LEGS = "Mortal King Legguards beat everything; Sentinel's Plate Legguards fall about 0.3% DPS short even when their Hit is useful.",
        FEET = "Greaves of Glory are the go-to. Pulsewalker Boots win vs Elementals; Stillwater Striders need water, which no boss this tier uses.",
        NECK = "Locket of Forbidden Love is the default; vs Humanoids with Eskhandar's Pelt, Eskhandar's Collar wins by about 0.7% DPS.",
        FINGER = "Band of Fallen Ambition always. Rings are a good place for Hit; in Haunted areas without Hit needs, Loop of Lingering Echoes beats Ring of Last Light.",
        TRINKET = "Ranked vs an unspecified target; brackets show where a trinket gets better. Hand of Justice and Heart of Wyrmthalak scale with Whirlwind targets (up to 4).",
        TWOHAND = "Slow swords win thanks to Weaponmaster: the Rank 14 PvP swords are best. Temerabor is better vs Humanoids, Wyr'raendor vs Undead and Plants.",
        RANGED = "Crystalstring Hornbow helps reach 8% Hit. Wraithfang Knives are better vs Undead; Dragonslayer's Javelin trades Hit for Attack Power.",
    },

    sets = {
        { key = "raidbis", name = "Raid BiS", short = "Raid", color = { 1.00, 0.50, 0.00 },
          icon = "Interface\\Icons\\Ability_Warrior_SavageBlow",
          desc = "Best gear against an ordinary enemy with no special environment, from inside and outside the raids.",
          items = { HEAD = 278488, NECK = 279498, SHOULDER = 280903, BACK = 18204, CHEST = 278452, WRIST = 278977,
                    HANDS = 278537, WAIST = 278308, LEGS = 278486, FEET = 280900, FINGER = { 280212, 278311 },
                    TRINKET = { 11815, 22321 }, TWOHAND = 272604, RANGED = 278666 } },
    },
}

ns:AddGuide("WARRIOR_ARMS", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear",
    phases = { phase1, phaseRaid },
})
