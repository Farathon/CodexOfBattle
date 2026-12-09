-- Arms Warrior stat priority.
-- Source of truth: Wowhead "Arms Warrior Stat Priority & Attributes - WoW: Forever" (shoop),
-- https://www.wowhead.com/forever/guide/classes/warrior/arms/stat-priority-pve-dps  (updated 2026-11-04)
-- Format: see Data/Wowhead/WarriorProtectionStats.lua.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddStats("WARRIOR_ARMS", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/arms/stat-priority-pve-dps",
    author = "shoop",
    updated = "2026-11-04",
    credit = "Wowhead - shoop - updated 2026-11-04",

    note = "Speculative for level 60: the beta was capped at level 30, so this order is untested at endgame.",

    priorities = {
        {
            key = "raid", name = "Stat Priority", icon = I .. "Ability_Warrior_SavageBlow",
            summary = "Caps first, then crit. Without reforging, an item with about 1.5 times more Agility than "
                .. "Strength usually gives more DPS.",
            stats = {
                { "hit", "Hit Chance until 8%", cap = 8 },
                { "expertise", "Expertise until 6.5%", cap = 6.5 },
                { "crit", "Critical Strike Chance" },
                { "strength", "Strength" },
                { "agility", "Agility" },
                { "haste", "Haste" },
                { "hit", "Hit Chance after 8%", note = "Fewer missed auto attacks; less than crit." },
            },
        },
    },

    caps = {
        { "hit", 8, "Melee hit cap", note = "Level 63 boss. Against level 60 / 61 / 62: 5% / 5.5% / 6%. "
            .. "Arms gets no hit from talents: all of it comes from gear." },
        { "expertise", 6.5, "Expertise", note = "Removes the boss's dodge." },
        { "weaponskill", 310, "Weapon skill +10", info = true,
          note = "No glancing-blow penalty against a level 63 boss; each point below costs 3% (30% at +0)." },
    },

    conversions = {
        { "strength", "1 Strength", "2 Attack Power" },
        { "agility", "20 Agility", "1% Crit and 1% Dodge" },
        { "agility", "1 Agility", "2 Armor" },
    },

    about = {
        hit = "The biggest priority until 8%: misses cost the most. Past 8% it still trims auto-attack misses.",
        expertise = "New in Forever: lowers the enemy's chance to dodge or parry. 6.5% is your second priority.",
        crit = "Impale raises crit damage to 220%, and weapon crits give double rage: crit is very valuable for Arms.",
        strength = "2 melee Attack Power per point.",
        agility = "No Attack Power for warriors: crit, dodge and armor only.",
        haste = "One of the poorer stats for Arms: weaker than the same amount of crit.",
        weaponskill = "Rare on items. Each point up to +10 cuts the glancing-blow penalty against bosses.",
    },
})
