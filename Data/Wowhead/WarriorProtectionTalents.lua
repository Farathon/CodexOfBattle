-- Protection Warrior talent builds.
-- Source of truth: Wowhead "Best Protection Warrior Talent Tree Builds - WoW: Forever" (Riyani),
-- https://www.wowhead.com/forever/guide/classes/warrior/protection/talent-builds-pve-tank  (updated 2026-11-04)
--
-- list   = { url, author, updated, credit, groups = { group, ... } }
-- group  = { key, label, note, builds = { build, ... } }   (note = the guide's advice for the whole group)
-- build  = {
--   key, name, icon,
--   summary = "one or two sentences: what the build is for",
--   notes   = { "the guide's key points, in a nutshell", ... },
--   points  = { spellId, rank, spellId, rank, ... }   talents of Data/Talents.lua and their ranks,
--   order   = { spellId, ... }   the guide's talent order, one entry per point: entry 1 = level 10, entry 51 = level 60,
--   calc    = the build in Wowhead's talent calculator (reference for the weekly check),
-- }
-- Point splits (Arms/Fury/Protection) follow from `points`. Build names of the dungeon section are ours:
-- the guide shows those two builds without a name.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddTalents("WARRIOR_PROTECTION", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/protection/talent-builds-pve-tank",
    author = "Riyani",
    updated = "2026-11-04",
    credit = "Wowhead - Riyani - updated 2026-11-04",

    groups = {
        -------------------------------------------------------------------
        {
            key = "raid", label = "Raid",
            note = "Defence and threat are a spectrum: it is seldom wise to sit at either end. End-game tuning of "
                .. "Forever is not final - if incoming damage rises a lot, talent choices may change.",
            builds = {
                {
                    key = "standard", name = "Standard", icon = I .. "INV_Shield_05",
                    summary = "The go-to raid build: balances survivability and threat without leaning too far either way.",
                    notes = {
                        "Skips most rage-cost talents (Improved Thunder Clap, Improved Bloodrage, Improved Sunder Armor): "
                            .. "incoming damage gives plenty of rage, especially in raids.",
                        "Enrage is up about 67% of the time on one target and almost always on two or more; "
                            .. "Enrage 5/5 and Deflection 4/5 are very effective points.",
                        "Focused Rage is the exception among the rage talents: a clear gain in damage and threat.",
                        "Anticipation is fully used here, but may not be needed, depending on tuning and content.",
                        "Improved Heroic Strike competes with Deflection: personal preference.",
                        "Flex: 1 point into Reckless Swings when rage is short. It costs some health (657 at 60), "
                            .. "best used while you are not the one tanking.",
                    },
                    points = { 16462, 4,  12320, 5,  12322, 5,  12317, 5,  12298, 5,  12297, 5,  12797, 3,  12975, 1,
                        1310316, 2,  12792, 3,  1310317, 1,  12312, 2,  12809, 1,  29787, 3,  16538, 5,  23922, 1 },
                    order = {
                        12298, 12298, 12298, 12298, 12298, 12797, 12797, 12797, 12297, 12297,
                        1310316, 1310316, 12975, 12792, 12792, 12792, 1310317, 12297, 12297, 12297,
                        12312, 12312, 12809, 29787, 29787, 16538, 16538, 16538, 16538, 16538,
                        23922, 12320, 12320, 12320, 12320, 12320, 12322, 12322, 12322, 12322,
                        12322, 12317, 12317, 12317, 12317, 12317, 16462, 16462, 16462, 16462,
                        29787,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt04-05050005-050530120301021351_t0/2BEddHgKndddQrssTv1BDH0bbbb2s",
                },
                {
                    key = "impale", name = "Impale", icon = I .. "Ability_SearingArrow",
                    summary = "The Standard Protection core with the Arms points in Impale and Deep Wounds: "
                        .. "scales better with gear than the other builds.",
                    notes = {
                        "Rend now scales with Attack Power, so it becomes part of the rotation and Improved Rend pays off.",
                        "Takes Vanguard: a big quality-of-life tool in many places, but of little value on raid bosses - "
                            .. "and there is no strong alternative earlier in the tree.",
                        "Like Standard, skips most rage-cost talents.",
                    },
                    points = { 12282, 3,  16462, 5,  12286, 3,  12295, 1,  12834, 3,  16493, 2,  12320, 2,  12298, 5,
                        12297, 5,  12797, 3,  12975, 1,  1310316, 2,  12792, 3,  1310317, 1,  12312, 2,  12809, 1,
                        29787, 3,  16538, 5,  23922, 1 },
                    order = {
                        12298, 12298, 12298, 12298, 12298, 12797, 12797, 12797, 12297, 12297,
                        1310316, 1310316, 12975, 12792, 12792, 12792, 1310317, 12297, 12297, 12297,
                        12312, 12312, 12809, 29787, 29787, 16538, 16538, 16538, 16538, 16538,
                        23922, 16462, 16462, 16462, 16462, 16462, 12286, 12286, 12286, 12295,
                        12282, 12834, 12834, 12834, 12320, 12320, 12282, 12282, 16493, 16493,
                        29787,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt35301003002-02-050530120301021351_t0/2BEddHgKndddQrssTv0BCeaH1bb0aaM2s",
                },
                {
                    key = "furyprot", name = "Fury-Prot", icon = I .. "Spell_Nature_BloodLust",
                    summary = "Trades a little survivability for damage: Flurry, Bloodthirst and Death Wish on top of "
                        .. "the Protection basics. Best when you are slightly overgeared.",
                    notes = {
                        "Still put Shield Block and Revenge first; fill with Bloodthirst and Heroic Strike.",
                        "Only really pays off if you go Berserker Stance in the execute phase with Recklessness and "
                            .. "Death Wish - a real defensive risk. Without that it is a low single-digit DPS gain.",
                        "Death Wish makes it stronger in short fights.",
                        "Blood Craze and Gore Drinker heal you: decent in dungeons or solo, negligible in raids.",
                        "Not the Classic dual-wield Fury-Prot: current threat in Forever makes that style unnecessary.",
                    },
                    points = { 12282, 3,  12320, 5,  12322, 5,  12323, 1,  16487, 3,  12317, 5,  1329555, 1,  20502, 2,
                        20500, 2,  12328, 1,  1323967, 2,  12319, 3,  23881, 1,  12298, 5,  12297, 2,  12797, 3,
                        12975, 1,  1310316, 2,  12792, 3,  1310317, 1 },
                    order = {
                        12282, 12282, 12282, 12320, 12320, 12320, 12320, 12320, 12322, 12322,
                        12322, 12322, 12322, 16487, 16487, 16487, 12317, 12317, 12317, 12317,
                        12317, 1329555, 20502, 20502, 12328, 1323967, 1323967, 12323, 12319, 12319,
                        12319, 20500, 20500, 23881, 12298, 12298, 12298, 12298, 12298, 12797,
                        12797, 12797, 12297, 12297, 12975, 1310316, 1310316, 12792, 12792, 12792,
                        1310317,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt3-050501350122120031-050230120301_t0/0A1BDGHkMpQfTNv2BEddgHKn",
                },
                {
                    key = "dualwield", name = "Dual Wield", icon = I .. "Ability_DualWield",
                    summary = "Not a single Protection point: a niche build for enemies whose attacks cannot be "
                        .. "parried, dodged or blocked, where the Revenge-based builds fall apart.",
                    notes = {
                        "Some elementals hit with magic melee that bypasses the combat table - that is the use case.",
                        "On a normal boss: about 50% more damage taken, less threat, only about 15% more damage. "
                            .. "Use it only for a specific reason.",
                    },
                    points = { 12282, 3,  16462, 5,  12286, 3,  12295, 3,  12296, 1,  12834, 3,  16493, 2,  12320, 5,
                        12322, 5,  1323963, 3,  12317, 5,  23584, 5,  1329555, 1,  20502, 2,  12328, 1,  12319, 3,
                        23881, 1 },
                    order = {
                        12282, 12282, 12282, 12320, 12320, 12320, 12320, 12320, 12322, 12322,
                        12322, 12322, 12322, 12317, 12317, 12317, 12317, 12317, 1329555, 20502,
                        20502, 1323963, 1323963, 12328, 1323963, 23584, 23584, 23584, 12319, 12319,
                        12319, 23584, 23584, 23881, 16462, 16462, 16462, 16462, 16462, 12286,
                        12286, 12286, 12295, 12295, 12295, 12296, 12834, 12834, 12834, 16493,
                        16493,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt35303013002-050530055120100031_t0/0A1BDHkMeepejjjTjjv0BCEgHM",
                },
            },
        },
        -------------------------------------------------------------------
        {
            key = "dungeon", label = "Dungeon",
            note = "Two routes in dungeons: a relaxed deep Protection build, or a cleave build for the most damage.",
            builds = {
                {
                    key = "deepprot", name = "Deep Protection", icon = I .. "INV_Shield_04",
                    summary = "The standard deep Protection build for a relaxed dungeon style: stay in Defensive "
                        .. "Stance, and Enrage is up almost all the time on packs.",
                    notes = {
                        "Differs from the raid Standard build: Improved Thunder Clap 3/3, Anticipation only 2/5.",
                        "Flex: move 1 point from Deflection into Piercing Howl for an AoE slow when you need to kite.",
                    },
                    points = { 16462, 4,  12320, 5,  12322, 5,  12317, 5,  12298, 5,  12297, 2,  12797, 3,  12287, 3,
                        12975, 1,  1310316, 2,  12792, 3,  1310317, 1,  12312, 2,  12809, 1,  29787, 3,  16538, 5,
                        23922, 1 },
                    order = {
                        12298, 12298, 12298, 12298, 12298, 12797, 12797, 12797, 12287, 12287,
                        1310316, 1310316, 12287, 12792, 12792, 1310317, 12792, 12975, 12297, 12297,
                        12809, 29787, 29787, 29787, 12312, 16538, 16538, 16538, 16538, 16538,
                        23922, 12312, 12320, 12320, 12320, 12320, 12320, 12322, 12322, 12322,
                        12322, 12322, 12317, 12317, 12317, 12317, 12317, 16462, 16462, 16462,
                        16462,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt04-05050005-050233120301021351_t0/2BEffHfkknkgddrSqTvq1BDH0bbbb",
                },
                {
                    key = "cleave", name = "Cleave", icon = I .. "Ability_Rogue_SliceDice",
                    summary = "The highest-damage tank build in the game: Sweeping Strikes spreads Revenge and "
                        .. "Cleave across the pack.",
                    notes = {
                        "Sweeping Strikes benefits both targets of a Cleave: one Cleave hits 4 times instead of 2.",
                        "Sweeping Strikes needs Battle Stance, so you stance-dance: more effort, more reward.",
                        "Leans into a slow weapon, such as Thrash Blade.",
                    },
                    points = { 12282, 3,  16462, 5,  12286, 3,  12295, 3,  12296, 1,  12834, 3,  16493, 2,  12292, 1,
                        1290261, 5,  12862, 2,  12320, 5,  12298, 5,  12797, 3,  12287, 3,  12975, 1,  1310316, 2,
                        12792, 3,  1310317, 1 },
                    order = {
                        16462, 16462, 16462, 16462, 12298, 12298, 12298, 12298, 12298, 12797,
                        12797, 12797, 12287, 12287, 1310316, 1310316, 12792, 12792, 12792, 1310317,
                        12975, 12287, 16462, 12286, 12286, 12286, 12282, 12282, 12282, 12834,
                        12834, 12834, 12295, 12295, 12295, 12296, 16493, 16493, 12292, 1290261,
                        1290261, 1290261, 1290261, 1290261, 12320, 12320, 12320, 12320, 12320, 12862,
                        12862,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt353030130020152-05-050033120301_t0/0bbbb2BEffHKngf0bCAHEgMpQ1B0R",
                },
            },
        },
        -------------------------------------------------------------------
        {
            key = "pvp", label = "PvP",
            builds = {
                {
                    key = "pvp", name = "PvP", icon = I .. "Ability_ThunderBolt",
                    summary = "Tanks are no PvP stars, but Protection has surprising burst, lots of control and "
                        .. "handles melee 1v1s very well.",
                    notes = {
                        "Control: Concussion Blow (5 s stun), Improved Shield Bash (3 s silence), Disarm on a 40 s cooldown.",
                        "Shield Slam hits hard and dispels a magic effect; Blood Craze gives some self-healing.",
                        "The guide's calculator only covers 43 of the 51 points since Iron Will dropped to 3 ranks. Its text "
                            .. "still counts on Shield Slam (and Bastion before it), so plan your last points for those.",
                        "Burst combo, every 30 min: proc Revenge with Shield Block > Berserker Stance > Recklessness > "
                            .. "Defensive Stance > Bloodrage > Concussion Blow > Revenge > Shield Slam > Heroic Strike.",
                    },
                    points = { 12320, 5,  12322, 5,  12323, 1,  16487, 3,  12317, 5,  12298, 5,  12962, 3,  12797, 3,
                        12975, 1,  1310316, 2,  12313, 3,  1310317, 1,  12311, 2,  12809, 1,  29787, 3 },
                    order = {
                        12320, 12320, 12320, 12320, 12320, 12298, 12298, 12298, 12298, 12298,
                        12962, 12962, 12962, 12797, 12797, 12797, 12975, 1310316, 1310316, 12313,
                        12313, 12313, 1310317, 12311, 12311, 29787, 29787, 29787, 12809, 12322,
                        12322, 12322, 12322, 12322, 16487, 16487, 16487, 12317, 12317, 12317,
                        12317, 12317, 12323,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt-05050135-0530301230012013_t0/1B2BCEgHJnPSr1DGHf",
                },
            },
        },
    },
})
