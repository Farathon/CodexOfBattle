-- Arms Warrior talent builds.
-- Source of truth: Wowhead "Best Arms Warrior Talent Tree Builds - WoW: Forever" (shoop),
-- https://www.wowhead.com/forever/guide/classes/warrior/arms/talent-builds-pve-dps  (updated 2026-12-16)
-- Format: see Data/Wowhead/WarriorProtectionTalents.lua.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddTalents("WARRIOR_ARMS", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/arms/talent-builds-pve-dps",
    author = "shoop",
    updated = "2026-12-16",
    credit = "Wowhead - shoop - updated 2026-12-16",

    groups = {
        -------------------------------------------------------------------
        {
            key = "pve", label = "PvE",
            builds = {
                {
                    key = "standard", name = "Standard", icon = I .. "Ability_Warrior_SavageBlow",
                    summary = "The standard Arms PvE build: deep in Arms for Mortal Strike, with the Fury points "
                        .. "for crit and Rage.",
                    notes = {
                        "Goes just deep enough into Fury for Reckless Swings, Enrage and Improved Execute. Death "
                            .. "Wish would cost you Mortal Strike.",
                        "Flexible: Unbridled Wrath is about 0.3% better on a single target; Lingering Rage is "
                            .. "better for overall damage outside of bosses.",
                        "Flexible: Reckless Swings is a small gain that adds complexity. New to Arms? Put the "
                            .. "point into Improved Bloodrage instead.",
                    },
                    points = { 12282, 3,  12286, 3,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  1310222, 1,  12163, 3,
                        16493, 2,  1289682, 2,  12292, 1,  1290261, 5,  12862, 2,  12294, 1,  12320, 5,  12322, 5,
                        12317, 5,  20502, 2,  1329555, 1,  12301, 1 },
                    order = {
                        12282, 12282, 12282, 12286, 12286, 12286, 12290, 12290, 12295, 12295,
                        12295, 12834, 12834, 12834, 12296, 16493, 16493, 12163, 12163, 12163,
                        12292, 1289682, 1289682, 1290261, 1290261, 1290261, 1290261, 1290261, 12862, 12862,
                        12294, 12301, 12320, 12320, 12320, 12320, 12320, 1310222, 12322, 12322,
                        12322, 12322, 12322, 12317, 12317, 12317, 12317, 12317, 1329555, 20502,
                        20502,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt30303213132215201-05050005012-1_t0/0ACFEHgMKpNQRt2a1B0j1DHkM",
                },
            },
        },
        -------------------------------------------------------------------
        {
            key = "pvp", label = "PvP",
            builds = {
                {
                    key = "pvp", name = "PvP", icon = I .. "Ability_Parry",
                    summary = "Rage is scarce in PvP and Heroic Strike rarely gets used, so the Improved Heroic "
                        .. "Strike points go into Deflection for survivability.",
                    notes = {
                        "Flexible talents: Improved Slam, Spearing Strike and Enrage - you can move them into Iron Will. "
                            .. "The best choice depends on your opponents and where you fight.",
                        "Spearing Strike is valuable in world PvP; drop it if you only play battlegrounds.",
                        "Enrage does nothing against casters such as Mages, but is great against melee.",
                        "Slam is hard to land against classes with roots and mobility, such as Druids.",
                    },
                    points = { 16462, 3,  12286, 3,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  1310222, 1,  12163, 3,
                        16493, 2,  1289682, 2,  12292, 1,  1290261, 5,  12862, 2,  12289, 3,  12294, 1,  12321, 5,
                        12320, 5,  12323, 1,  12317, 5 },
                    order = {
                        12286, 12286, 12286, 16462, 16462, 12290, 12290, 12295, 12295, 12295,
                        12296, 12834, 12834, 12834, 16462, 16493, 16493, 12163, 12163, 12163,
                        1310222, 1289682, 1289682, 1290261, 1290261, 1290261, 1290261, 1290261, 12289, 12289,
                        12289, 12292, 12294, 12320, 12320, 12320, 12320, 12320, 12321, 12321,
                        12321, 12321, 12321, 12323, 12317, 12317, 12317, 12317, 12317, 12862,
                        12862,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt03303213132215231-55000105_t0/0CbbFEgHbMKjNQSpt1BAfH0R",
                },
            },
        },
        -------------------------------------------------------------------
        {
            key = "leveling", label = "Leveling",
            builds = {
                {
                    key = "leveling", name = "Leveling", icon = I .. "Ability_Warrior_Charge",
                    summary = "Like the PvE build, but without Improved Bloodrage and Improved Heroic Strike: "
                        .. "better for Rage and health while questing.",
                    notes = {
                        "Heroic Strike costs Rage and stops Rage generation; while questing the target is usually "
                            .. "dead before it would be cast.",
                        "Bloodrage turns health into Rage inefficiently while leveling, even with the talent.",
                        "Those points go into Deflection 2/5 and Improved Charge 1/2 first; finish them (4/5, 2/2) "
                            .. "after the Fury points.",
                    },
                    points = { 16462, 4,  12286, 3,  12285, 2,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  1310222, 1,
                        12163, 3,  16493, 2,  1289682, 2,  12292, 1,  1290261, 5,  12862, 2,  12294, 1,  12320, 5,
                        1323964, 5,  12323, 1,  12317, 5 },
                    order = {
                        12286, 12286, 12286, 16462, 16462, 12290, 12290, 12295, 12295, 12295,
                        12834, 12834, 12834, 12296, 12285, 12163, 12163, 12163, 16493, 16493,
                        1289682, 1289682, 12292, 1290261, 1290261, 12862, 1290261, 1290261, 1290261, 12862,
                        12294, 12320, 12320, 12320, 12320, 12320, 1323964, 1323964, 1323964, 1323964,
                        1323964, 12317, 12317, 12317, 12323, 12317, 12317, 12285, 16462, 16462,
                        1310222,
                    },
                    calc = "https://www.wowhead.com/forever/talent-calc/warrior/vohgvt04323213132215201-05500105_t0/0CbbFEHgdKMNpqqrqqqrt1BChhhfhh0dbbj",
                },
            },
        },
    },
})
