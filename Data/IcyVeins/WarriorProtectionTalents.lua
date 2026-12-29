-- Protection Warrior talent builds.
-- Source of truth: Icy Veins "WoW Forever Protection Warrior - Spec, Builds, and Talents" (Abide),
-- https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-spec-builds-talents  (updated 2026-12-20)
-- Format: see Data/Wowhead/WarriorProtectionTalents.lua. Icy Veins gives no talent order: builds have no `order`.
-- Points read from the embedded calculators (`section.tbctalent`: input value + data-spell per talent).
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddTalents("WARRIOR_PROTECTION", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-spec-builds-talents",
    author = "Abide",
    updated = "2026-12-20",
    credit = "Icy Veins - Abide - updated 2026-12-20",

    groups = {
        -------------------------------------------------------------------
        {
            key = "raid", label = "Raid",
            builds = {
                {
                    key = "raid", name = "Raid", icon = I .. "INV_Shield_05",
                    summary = "The recommended raid build, built around Rage: cheaper attacks and more Rage from every "
                        .. "block, dodge, parry and swing.",
                    notes = {
                        "Focused Rage and Improved Sunder Armor together save 6 Rage on every Sunder Armor.",
                        "2/2 Improved Shield Wall brings Shield Wall down to a 4-minute cooldown; with one point "
                            .. "fewer it is 9 min 30 s.",
                        "Shield Specialization and Master of Defense give Rage when you block, dodge or parry.",
                        "Enrage: 30% chance for +10% physical damage for 12 s when you are hit; a crit taken "
                            .. "always triggers +25%.",
                        "Off-tanking: Unbridled Wrath and Reckless Swings (four hits within 8 s give 20 extra "
                            .. "Rage) keep you going. Save Rage for Shield Slam when you take over.",
                    },
                    points = { 12282, 3,  12320, 5,  12322, 5,  12317, 5,  1329555, 1,  12298, 5,  12797, 3,  12287, 2,
                        12975, 1,  1310316, 2,  12792, 3,  12308, 3,  1310317, 1,  12312, 2,  12809, 1,  29787, 3,
                        16538, 5,  23922, 1 },
                    calc = "https://www.icy-veins.com/wow-forever/warrior-talent-calculator#tc-zzzzzCCCDDEFFHHHIIIJLLMNNNOOOOOPiiiiikkkkkqqqqqQ000~71427-116dcc74",
                },
            },
        },
        -------------------------------------------------------------------
        {
            key = "dungeon", label = "Dungeon",
            builds = {
                {
                    key = "farming", name = "Dungeon Farming", icon = I .. "Ability_Warrior_FocusedRage",
                    summary = "For farming dungeons while you gear up: more Rage generation and cheaper attacks.",
                    notes = {
                        "Focused Rage and Improved Thunder Clap cut your costs; Shield Specialization and Master of "
                            .. "Defense give Rage from blocks and avoided attacks.",
                        "Lingering Rage gives you more time between packs before your Rage drains.",
                        "Piercing Howl slows nearby enemies so you can kite a pull that is too big to tank in place.",
                        "Reckless Swings trades health for Rage on your next four swings - useful against casters or "
                            .. "elementals you cannot block. Watch your health.",
                    },
                    points = { 16462, 2,  12320, 5,  1323964, 5,  12323, 1,  12317, 5,  1329555, 1,  12298, 5,  12797, 3,
                        12287, 3,  12975, 1,  1310316, 2,  12792, 3,  1310317, 1,  12311, 2,  12312, 2,  12809, 1,
                        29787, 3,  16538, 5,  23922, 1 },
                    calc = "https://www.icy-veins.com/wow-forever/warrior-talent-calculator#tc-zzzzzCCCDDEFFHHHDJKKNNNMLOOOOOPiiiiijjjjjmqqqqQqL11~70938-6eef7e93",
                },
            },
        },
    },
})
