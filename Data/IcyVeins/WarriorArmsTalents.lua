-- Arms Warrior talent builds.
-- Source of truth: Icy Veins "WoW Forever Arms Warrior - Spec, Builds, and Talents" (Abide),
-- https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-spec-builds-talents  (updated 2026-11-04)
-- Format: see Data/Wowhead/WarriorProtectionTalents.lua. Icy Veins gives no talent order: builds have no `order`.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddTalents("WARRIOR_ARMS", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-spec-builds-talents",
    author = "Abide",
    updated = "2026-11-04",
    credit = "Icy Veins - Abide - updated 2026-11-04",

    groups = {
        -------------------------------------------------------------------
        {
            key = "pve", label = "Dungeons & Raids",
            builds = {
                {
                    key = "ms2h", name = "Mortal Strike Two-Handed", icon = I .. "Ability_Warrior_SavageBlow",
                    summary = "Two-handed Arms around Mortal Strike for dungeons and raids. Sweeping Strikes makes "
                        .. "Arms especially useful when you can keep two enemies close together.",
                    notes = {
                        "Bloodthrill makes Rend worth keeping up: your main-hand hits on that target can trigger "
                            .. "Overpower, giving you more Overpowers between Mortal Strikes.",
                        "Switch between Battle Stance (Overpower) and Berserker Stance (Whirlwind); Improved Tactical "
                            .. "Mastery keeps your Rage through the swaps.",
                        "Improved Slam: Slam on a 10 s cooldown that no longer interrupts or delays your swings.",
                        "Spearing Strike adds a Battle Stance attack, strong against Giants and Dragonkin.",
                        "Reckless Swings and Improved Bloodrage add Rage - but too many Heroic Strikes or Cleaves "
                            .. "leave you short for Mortal Strike and Overpower.",
                    },
                    points = { 12282, 3,  12286, 3,  12295, 3,  12290, 2,  12296, 1,  12834, 3,  1310222, 1,  12163, 3,
                        16493, 2,  1289682, 2,  12292, 1,  1290261, 5,  12862, 2,  12294, 1,  12320, 5,  12322, 5,
                        12317, 5,  1329555, 1,  20502, 1,  12301, 2 },
                    calc = "https://www.icy-veins.com/wow-forever/warrior-talent-calculator#tc-0002224445567778999aabbcdddddeegiiiiikkkkkqqqqqQryy~70755-d1899b7d",
                },
            },
        },
    },
})
