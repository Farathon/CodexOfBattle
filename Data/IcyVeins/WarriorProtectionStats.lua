-- Protection Warrior stat priority.
-- Source of truth: Icy Veins "Forever Protection Warrior Stat Priority" (Abide),
-- https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-stat-priority  (updated 2026-12-20)
-- Format: see Data/Wowhead/WarriorProtectionStats.lua.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddStats("WARRIOR_PROTECTION", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-stat-priority",
    author = "Abide",
    updated = "2026-12-20",
    credit = "Icy Veins - Abide - updated 2026-12-20",

    note = "Level 60 recommendations; subject to change as Forever is updated.",

    priorities = {
        {
            key = "offensive", name = "Offensive", icon = I .. "Ability_Warrior_OffensiveStance",
            summary = "Consistency is the backbone of tanking: hit and expertise first so your threat lands, "
                .. "especially at the start of a pull.",
            stats = {
                { "expertise", "Expertise", note = "6.5% removes dodge, 14% removes parry (from the front)." },
                { "hit", "Hit Chance", note = "8% with a weapon and shield." },
                { "agility", "Agility", note = "Armor, dodge and crit: one of the best overall tank stats." },
                { "strength", "Strength", note = "Damage and threat through Attack Power." },
                { "stamina", "Stamina", note = "The health pool you need to survive while holding threat." },
            },
        },
        {
            key = "defensive", name = "Defensive", icon = I .. "Ability_Warrior_DefensiveStance",
            summary = "Stamina is the best general survival stat; Armor is the strongest against pure physical damage.",
            stats = {
                { "stamina", "Stamina", note = "Helps against physical and magic damage alike." },
                { "armor", "Armor", note = "Your strongest option against physical damage." },
                { "agility", "Agility", note = "Dodge and armor on top of its offensive value." },
                { "avoidance", "Avoidance", note = "Dodge and Parry: they prevent melee attacks entirely." },
                { "defense", "Defense", note = "Last, because Shield Block also stops normal melee crits." },
            },
        },
    },

    caps = {
        { "expertise", 6.5, "Expertise - dodge cap", note = "6.5% removes a level 63 boss's dodge. The first 6.5% is "
            .. "worth the most: it cuts both dodge and parry." },
        { "expertise", 14, "Expertise - parry cap", note = "14% removes a level 63 boss's parry when attacking from the front." },
        { "hit", 8, "Hit cap (weapon and shield)", note = "Melee auto attacks and special attacks against level 63 bosses." },
        { "defense", 440, "Crit immunity", note = "440 total Defense: passive crit immunity (5.6%) against level 63 bosses. "
            .. "5/5 Anticipation gives 20 of it, so 120 from gear and enchants is enough." },
    },

    conversions = {
        { "strength", "1 Strength", "2 Attack Power" },
        { "strength", "20 Strength", "1 Block Value" },
        { "agility", "20 Agility", "1% Crit" },
        { "agility", "1 Agility", "2 Armor" },
        { "ap", "14 Attack Power", "1 auto-attack DPS" },
        { "stamina", "1 Stamina", "15 Health" },
    },

    about = {
        expertise = "Fewer dodges and parries: steadier threat, and fewer parry hastes from the boss. Still useful "
            .. "past 6.5% for the parry part.",
        hit = "A missed Shield Slam loses damage and threat; a missed auto attack also loses its rage. No value past 8%.",
        agility = "Crit, dodge and armor, but no Attack Power. Crit alone is stronger offence at the same budget.",
        crit = "Damage and threat; crit auto attacks give double rage (crit abilities do not).",
        strength = "2 Attack Power, and 1 Block Value per 20. Shield Slam scales with Block Value, not Attack Power.",
        ap = "Auto attacks, Revenge and Thunder Clap; Sunder Armor gains threat from Attack Power in Forever.",
        haste = "More auto attacks and more rage over time; not more rage per swing.",
        stamina = "15 health a point before buffs; works against damage you cannot block or avoid.",
        armor = "Cuts physical damage without relying on chance. No effect on magic.",
        avoidance = "Dodge and parry stop the hit and enable Revenge; with 2/2 Master of Defense each one gives 5 rage. "
            .. "Balance it: being hit gives full rage.",
        dodge = "Avoidance: stops the hit and enables Revenge.",
        parry = "Avoidance: stops the hit and enables Revenge.",
        defense = "More misses, dodges, parries and blocks, fewer crits taken. 440 = crit immunity against bosses.",
        blockvalue = "More damage stopped per block, and more Shield Slam damage.",
        blockchance = "How often you block; worth less while Shield Block already covers the combat table.",
    },
})
