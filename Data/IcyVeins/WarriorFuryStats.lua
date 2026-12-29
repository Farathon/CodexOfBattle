-- Fury Warrior stat priority.
-- Source of truth: Icy Veins "Forever Fury Warrior Stat Priority" (Abide),
-- https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-stat-priority  (updated 2026-12-17)
-- Format: see Data/Wowhead/WarriorProtectionStats.lua.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddStats("WARRIOR_FURY", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-stat-priority",
    author = "Abide",
    updated = "2026-12-17",
    credit = "Icy Veins - Abide - updated 2026-12-17",

    note = "Level 60 recommendations; subject to change as Forever is updated.",

    priorities = {
        {
            key = "raid", name = "Stat Priority", icon = I .. "Ability_Warrior_InnerRage",
            summary = "A starting point, not fixed stat weights: compare haste, agility, Attack Power and extra hit "
                .. "alongside crit and strength. The amount of each stat matters, not just its place.",
            stats = {
                { "weapondps", "Weapon DPS", note = "Both weapons; Dual Wield Specialization adds to the off hand." },
                { "hit", "Hit Chance", cap = 8, note = "The special attack target: 8%." },
                { "expertise", "Expertise", cap = 6.5, note = "6.5% from behind removes dodge." },
                { "crit", "Critical Strike" },
                { "strength", "Strength" },
            },
        },
    },

    caps = {
        { "hit", 8, "Special attack hit cap", note = "Against level 63 bosses." },
        { "expertise", 6.5, "Expertise - dodge cap", note = "From behind: removes a level 63 boss's dodge. "
            .. "No further benefit from behind." },
        { "hit", 17, "Off-hand hit cap", info = true, note = "Hit from gear, with maxed Furious Precision: off-hand auto "
            .. "attacks stop missing. The main hand still misses 10%." },
        { "hit", 27, "Dual-wield auto attack cap", info = true, note = "Before talent bonuses: extra hit past 8% "
            .. "still trims off-hand and auto-attack misses." },
    },

    conversions = {
        { "strength", "1 Strength", "2 Attack Power" },
        { "strength", "20 Strength", "40 Attack Power" },
        { "agility", "20 Agility", "1% Crit" },
    },

    about = {
        weapondps = "Both weapons add their damage and their stats; judge the whole weapon.",
        hit = "A missed auto attack gives no damage and no rage; a missed special attack wastes a cast.",
        expertise = "Stops dodges and parries; attack from behind so only dodge is left to remove.",
        crit = "Crit auto attacks give double rage and trigger Flurry; Deep Wounds and Impale add damage.",
        agility = "Crit (which feeds Flurry and rage), dodge and armor - no Attack Power.",
        strength = "2 Attack Power a point; Blessing of Kings makes it worth more than flat Attack Power.",
        ap = "Not a weaker Strength: compare the amount with what Strength would give. Bloodthirst uses 45% of it.",
        haste = "More swings: more damage and rage over time, same rage per swing.",
        weaponskill = "Keep it trained; bonus weapon skill cuts glancing blows. Forever items give less than Classic ones.",
        stamina = "No damage, but do not give up too much survival for a small gain.",
    },
})
