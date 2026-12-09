-- Arms Warrior stat priority.
-- Source of truth: Icy Veins "Forever Arms Warrior Stat Priority" (Abide),
-- https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-stat-priority  (updated 2026-11-04)
-- Format: see Data/Wowhead/WarriorProtectionStats.lua.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddStats("WARRIOR_ARMS", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-stat-priority",
    author = "Abide",
    updated = "2026-11-04",
    credit = "Icy Veins - Abide - updated 2026-11-04",

    note = "Level 60 recommendations; subject to change as Forever is updated.",

    priorities = {
        {
            key = "raid", name = "Stat Priority", icon = I .. "Ability_Warrior_SavageBlow",
            summary = "A starting point for comparing gear: keep the hit and expertise caps in mind, then judge the "
                .. "whole item - haste, agility, Attack Power and the amounts still matter.",
            stats = {
                { "weapondps", "Weapon DPS", note = "Your two-hander is your most important piece of gear." },
                { "hit", "Hit Chance", cap = 8, note = "8% with a two-handed weapon." },
                { "expertise", "Expertise", cap = 6.5, note = "6.5% from behind removes dodge." },
                { "crit", "Critical Strike" },
                { "strength", "Strength" },
            },
        },
    },

    caps = {
        { "hit", 8, "Hit cap (two-hander)", note = "Auto attacks and special attacks against level 63 bosses." },
        { "expertise", 6.5, "Expertise - dodge cap", note = "From behind: removes a level 63 boss's dodge. "
            .. "No further benefit from behind." },
        { "hit", 27, "Dual-wield auto attack cap", info = true, note = "Before talent bonuses." },
    },

    conversions = {
        { "strength", "1 Strength", "2 Attack Power" },
        { "strength", "20 Strength", "40 Attack Power (44 with Blessing of Kings)" },
        { "agility", "20 Agility", "1% Crit" },
        { "ap", "14 Attack Power", "1 auto-attack DPS" },
    },

    about = {
        weapondps = "Drives auto attacks, Mortal Strike, Slam and Whirlwind. Compare DPS, damage per swing and stats together.",
        hit = "A missed auto attack deals nothing and gives no rage. No value past 8% with a two-hander.",
        expertise = "Hit only stops misses; expertise stops dodges. Attack from behind: bosses cannot parry there.",
        crit = "Extra value from Deep Wounds and Impale; crit auto attacks give double rage.",
        agility = "Crit, dodge and armor, but no Attack Power.",
        strength = "2 Attack Power a point; Blessing of Kings makes it worth more than flat Attack Power.",
        ap = "Every 14 AP adds 1 auto-attack DPS before modifiers; also Mortal Strike and Whirlwind.",
        haste = "More swings: more damage and rage over time, same rage per swing.",
        stamina = "Survival only: no damage.",
    },
})
