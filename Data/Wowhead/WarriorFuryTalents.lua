-- Fury Warrior talent builds.
-- Source of truth: Wowhead "Best Fury Warrior Talent Tree Builds - WoW: Forever" (Babyhoof),
-- https://www.wowhead.com/forever/guide/classes/warrior/fury/talent-builds-pve-dps  (updated 2026-12-25)
-- Format: see Data/Wowhead/WarriorProtectionTalents.lua. Build names are ours (the guide names them by section).
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddTalents("WARRIOR_FURY", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/fury/talent-builds-pve-dps",
    author = "Babyhoof",
    updated = "2026-12-25",
    credit = "Wowhead - Babyhoof - updated 2026-12-25",

    groups = {
        -------------------------------------------------------------------
        {
            key = "raid", label = "Raid",
            builds = {
                {
                    key = "dualwield", name = "Dual Wield", icon = I .. "Ability_DualWield",
                    summary = "The raid build: takes every core Fury talent - Death Wish, Bloodthirst and Flurry.",
                    notes = {
                        "Arms points: Improved Tactical Mastery and Improved Overpower get more out of limited Rage "
                            .. "by letting you use Overpower more freely.",
                        "Also takes Impale to make your critical strikes hit harder.",
                        "Spearing Strike can be swapped for another point in Enrage if you struggle to use it - but "
                            .. "learning to use it is worth it.",
                    },
                    points = { 12282, 3,  12286, 3,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  1310222, 1,  16493, 2,
                        12320, 5,  12322, 5,  1323963, 3,  12317, 3,  23584, 5,  1329555, 1,  20502, 2,  20500, 2,
                        12328, 1,  1310315, 2,  12319, 3,  23881, 1 },
                    order = {
                        12286, 12286, 12286, 12282, 12282, 12295, 12295, 12295, 12282, 12290,
                        12834, 12834, 12834, 12296, 12290, 16493, 16493, 12320, 12320, 12320,
                        12320, 12320, 12322, 12322, 12322, 12322, 12322, 1323963, 1323963, 1323963,
                        12317, 12317, 23584, 23584, 23584, 23584, 23584, 1329555, 20502, 20502,
                        12328, 20500, 20500, 1310315, 1310315, 12319, 12319, 12319, 23881, 12317,
                        1310222,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt30303213102-050530035122100231_t0/0CaaEafHgfM1BDEhhJkMpNSTvh0j",
                },
                {
                    key = "twohand", name = "Two-Handed", icon = I .. "INV_Axe_09",
                    summary = "For those who enjoy two-handed Fury.",
                    notes = {
                        "Currently made viable by the weapon Destiny; other two-handers fall well behind dual wield.",
                        "Still perfectly playable if you prefer this playstyle.",
                    },
                    points = { 12282, 3,  12286, 3,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  12163, 3,  16493, 2,
                        12320, 5,  12322, 5,  16487, 2,  12317, 5,  1329555, 1,  20502, 2,  20500, 2,  12328, 1,
                        20504, 2,  1310315, 2,  12319, 3,  23881, 1 },
                    order = {
                        12320, 12320, 12320, 12320, 12320, 12322, 12322, 12322, 12322, 12322,
                        12317, 12317, 12317, 12317, 12317, 16487, 16487, 20502, 20502, 1329555,
                        12328, 20500, 20500, 20504, 20504, 12319, 12319, 12319, 1310315, 1310315,
                        23881, 12282, 12282, 12282, 12286, 12286, 12286, 12295, 12295, 12295,
                        12290, 12290, 12834, 12834, 12834, 12296, 16493, 16493, 12163, 12163,
                        12163,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt30303213032-050500250122102231_t0/1BDHggMkpNRTSv0ACEFHgMK",
                },
            },
        },
        -------------------------------------------------------------------
        {
            key = "dungeon", label = "Dungeon",
            builds = {
                {
                    key = "dungeon", name = "Dungeon", icon = I .. "Ability_Whirlwind",
                    summary = "Drops Improved Berserker Rage for 1 point in Lingering Rage and Enrage 5/5.",
                    notes = {
                        "Improved Berserker Rage sees less use in dungeons: many lower-level mobs, and you want to "
                            .. "keep your Rage between packs.",
                        "Enrage shines when you take constant damage - very common in dungeons.",
                    },
                    points = { 12282, 3,  12286, 3,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  16493, 2,  12320, 5,
                        1323964, 1,  12322, 5,  1323963, 3,  12317, 5,  23584, 5,  1329555, 1,  20502, 2,  12328, 1,
                        1310315, 2,  12319, 3,  23881, 1 },
                    order = {
                        12286, 12286, 12286, 12282, 12282, 12295, 12295, 12295, 12282, 12290,
                        12834, 12834, 12834, 12296, 12290, 16493, 16493, 12320, 12320, 12320,
                        12320, 12320, 12322, 12322, 12322, 12322, 12322, 1323963, 1323963, 1323963,
                        12317, 12317, 23584, 23584, 23584, 23584, 23584, 1329555, 12328, 12317,
                        12317, 12317, 1310315, 1310315, 12319, 12319, 12319, 23881, 20502, 20502,
                        1323964,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt30303213002-051530055120100231_t0/0CaaEafHgfM1BDEhhJkphhhSTvMc",
                },
            },
        },
        -------------------------------------------------------------------
        {
            key = "pvp", label = "PvP",
            builds = {
                {
                    key = "pvp", name = "PvP", icon = I .. "Ability_Rogue_Sprint",
                    summary = "Fury is a weaker PvP spec than Arms, but this build grabs the useful talents it can.",
                    notes = {
                        "Improved Berserker Rage removes roots and slows - at the price of your anti-fear cooldown.",
                        "Improved Intercept lowers Intercept's cooldown, so you reach targets faster.",
                    },
                    points = { 16462, 3,  12286, 3,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  16493, 2,  12321, 5,
                        12320, 5,  1323963, 1,  12323, 1,  16487, 3,  12317, 5,  1329555, 1,  20500, 2,  12328, 1,
                        1323967, 2,  20504, 2,  1310315, 2,  12319, 3,  23881, 1 },
                    order = {
                        12286, 12286, 12286, 16462, 16462, 12295, 12295, 12295, 12290, 12290,
                        12834, 12834, 12834, 12296, 16462, 16493, 16493, 12320, 12320, 12320,
                        12320, 12320, 12321, 12321, 12321, 12321, 12321, 12323, 16487, 16487,
                        16487, 1323963, 1329555, 12317, 12317, 12317, 12317, 1323967, 1323967, 20504,
                        20504, 20500, 20500, 12328, 12319, 12319, 12319, 23881, 1310315, 1310315,
                        12317,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt03303213002-550011350102122231_t0/0CbbEFHgbM1BAfGekhhhhQRNpTvSh",
                },
            },
        },
    },
})
