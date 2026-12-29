-- Fury Warrior talent builds.
-- Source of truth: Icy Veins "WoW Forever Fury Warrior - Spec, Builds, and Talents" (Abide),
-- https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-spec-builds-talents  (updated 2026-12-17)
-- Format: see Data/Wowhead/WarriorProtectionTalents.lua. Icy Veins gives no talent order: builds have no `order`.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddTalents("WARRIOR_FURY", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-spec-builds-talents",
    author = "Abide",
    updated = "2026-12-17",
    credit = "Icy Veins - Abide - updated 2026-12-17",

    groups = {
        -------------------------------------------------------------------
        {
            key = "pve", label = "Dungeons & Raids",
            builds = {
                {
                    key = "btdw", name = "Bloodthirst Dual Wield", icon = I .. "Spell_Nature_BloodLust",
                    summary = "Dual-wield Fury for dungeons and raids: Bloodthirst, Whirlwind and Flurry. Strong "
                        .. "single target, with Whirlwind and Cleave for smaller groups.",
                    notes = {
                        "Furious Precision and Dual Wield Specialization make the off-hand better for damage and "
                            .. "Rage; Enrage gives 6% physical damage after you take a hit.",
                        "Improved Whirlwind: 8 s cooldown and +30% damage on the closest enemy - Whirlwind goes "
                            .. "ahead of Bloodthirst and Execute. Spend leftover Rage on Heroic Strike or Cleave.",
                        "Arms points: Deep Wounds and Impale, plus Improved Overpower (+50% crit) after a dodge - "
                            .. "swap to Battle Stance, spending Rage above 25 first (Improved Tactical Mastery keeps 25).",
                        "Spearing Strike in Battle Stance gives 15 Rage every 15 s - use it at 10 Rage or less, so the swap "
                            .. "keeps it all (25 stay). Double damage against Giants, Dragonkin, mounted enemies and "
                            .. "targets with a physical absorb.",
                        "Death Wish is the main cooldown: use it when you can attack for its whole duration, not "
                            .. "right before heavy incoming damage. Reckless Swings and Improved Berserker Rage add Rage.",
                    },
                    points = { 12282, 3,  12286, 3,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  1310222, 1,  16493, 2,
                        12320, 5,  12322, 5,  1323963, 3,  12317, 3,  23584, 5,  1329555, 1,  20502, 2,  20500, 2,  12328, 1,
                        1310315, 2,  12319, 3,  23881, 1 },
                    calc = "https://www.icy-veins.com/wow-forever/warrior-talent-calculator#tc-2220055444677708aaiiiiikkkkkqqllloooooQrrtssppvvxvq~71427-116dcc74",
                },
            },
        },
    },
})
