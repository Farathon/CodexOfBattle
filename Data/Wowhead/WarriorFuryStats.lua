-- Fury Warrior stat priority.
-- Source of truth: Wowhead "Fury Warrior Stat Priority & Attributes - WoW: Forever" (Babyhoof),
-- https://www.wowhead.com/forever/guide/classes/warrior/fury/stat-priority-pve-dps  (updated 2026-12-19)
-- Format: see Data/Wowhead/WarriorProtectionStats.lua.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddStats("WARRIOR_FURY", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/fury/stat-priority-pve-dps",
    author = "Babyhoof",
    updated = "2026-12-19",
    credit = "Wowhead - Babyhoof - updated 2026-12-19",

    priorities = {
        {
            key = "raid", name = "Stat Priority", icon = I .. "Ability_Warrior_InnerRage",
            summary = "Weapon skill is rare (no more weapon-skill racials), so take it when you can; then the soft "
                .. "hit cap, then crit. Stamina gives no DPS but keeps you alive through mechanics.",
            stats = {
                { "weaponskill", "Weapon Skill until 305", cap = 305 },
                { "hit", "Hit Chance until 8%", cap = 8 },
                { "expertise", "Expertise" },
                { "crit", "Critical Strike Chance" },
                { "strength", "Strength" },
                { "agility", "Agility" },
                { "stamina", "Stamina" },
            },
        },
    },

    caps = {
        { "weaponskill", 305, "Weapon skill 305 (+5)", note = "Lowers the hit cap from 8% to 6% and cuts glancing blows." },
        { "hit", 8, "Special attack hit cap",
          note = "Level 63 boss, 6% with 305 weapon skill: your abilities can no longer miss. Dual-wield auto attacks miss 27% of the time; Furious "
            .. "Precision gives the off hand 10% hit." },
    },

    conversions = {
        { "strength", "1 Strength", "2 Attack Power" },
        { "agility", "20 Agility", "1% Crit and 1% Dodge" },
        { "agility", "1 Agility", "2 Armor" },
        { "stamina", "1 Stamina", "15 Health (15.75 for Tauren)" },
        { "weaponskill", "1 Weapon Skill", "-0.04% target dodge" },
    },

    about = {
        weaponskill = "Cuts the glancing-blow penalty, lowers the target's dodge (0.04% a point) and your miss chance. "
            .. "305 (+5) drops the hit cap from 8% to 6%.",
        hit = "Base 8% miss for abilities against a raid boss; extra hit past it is a slight gain for auto attacks.",
        crit = "Talents raise ability crits to 220%, and crits trigger Flurry and Deep Wounds: almost always worth it.",
        strength = "The primary attribute: affects every damaging button you press.",
        agility = "Crit, dodge and a little armor.",
        stamina = "No DPS, but more time alive in the fight.",
    },
})
