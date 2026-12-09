-- Protection Warrior stat priority.
-- Source of truth: Wowhead "Protection Warrior Tank Attribute and Stat Guide - WoW: Forever" (Riyani),
-- https://www.wowhead.com/forever/guide/classes/warrior/protection/stat-priority-pve-tank  (updated 2026-11-21)
--
-- list = {
--   url, author, updated, credit,
--   note        = "the guide's framing, shown under every priority",
--   priorities  = { priority, ... }        one or more stat priorities (nav entries)
--   caps        = { cap, ... }             thresholds, compared with the character's own stats
--   values      = { note, { stat, "what", "worth" }, ... }    the guide's stat values (e.g. in Attack Power)
--   conversions = { { stat, "what", "gives" }, ... }          rating / attribute conversions the guide lists
--   about       = { [stat] = "what the guide says about it" } row tooltips
-- }
-- priority = { key, name, icon, summary, stats = { { stat, "label as the guide words it", cap = n, note = "..." }, ... } }
-- cap      = { stat, value, "label", note = "...", info = true (reference only: no "reached" check) }
-- stat     = a key of ns.STATS (Core.lua): stamina strength agility ap hit spellhit expertise crit haste
--            weaponskill weapondps defense armor dodge parry avoidance blockchance blockvalue
-- `cap` on a priority entry is the threshold the guide names in it ("Hit (8%)"): the row then shows your value
-- against it. Values are the guide's numbers for a level 63 boss unless a note says otherwise.
local _, ns = ...

local I = "Interface\\Icons\\"

ns:AddStats("WARRIOR_PROTECTION", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/protection/stat-priority-pve-tank",
    author = "Riyani",
    updated = "2026-11-21",
    credit = "Wowhead - Riyani - updated 2026-11-21",

    note = "Defence and threat are a spectrum: it is seldom wise to sit at either end. Start from Balanced. "
        .. "Chase efficiently itemized gear rather than a fixed stat order.",

    priorities = {
        {
            key = "balanced", name = "Balanced", icon = I .. "INV_Shield_05",
            summary = "The middle of the spectrum and the guide's starting point for most groups.",
            stats = {
                { "expertise", "Expertise to 6.5% (soft cap)", cap = 6.5 },
                { "stamina", "Stamina" },
                { "hit", "Hit to 8% (melee cap)", cap = 8 },
                { "expertise", "Expertise to 14% (hard cap)", cap = 14 },
                { "crit", "Crit" },
                { "armor", "Armor" },
                { "agility", "Agility" },
                { "blockvalue", "Block Value" },
                { "ap", "Attack Power / Strength" },
                { "defense", "Defense until 440", cap = 440 },
                { "haste", "Haste" },
                { "defense", "Defense after 440" },
                { "parry", "Parry" },
                { "dodge", "Dodge" },
                { "blockchance", "Block Chance" },
            },
        },
        {
            key = "defensive", name = "Defensive", icon = I .. "Ability_Warrior_DefensiveStance",
            summary = "Survival first: health, crit immunity and armor before threat.",
            stats = {
                { "stamina", "Stamina" },
                { "defense", "Defense until 440", cap = 440 },
                { "armor", "Armor" },
                { "agility", "Agility" },
                { "defense", "Defense after 440" },
                { "parry", "Parry" },
                { "dodge", "Dodge" },
                { "blockvalue", "Block Value" },
                { "expertise", "Expertise to 6.5% (soft cap)", cap = 6.5 },
                { "blockchance", "Block Chance" },
                { "ap", "Attack Power / Strength" },
                { "hit", "Hit to 8% (melee cap)", cap = 8 },
                { "crit", "Crit" },
                { "expertise", "Expertise to 14% (hard cap)", cap = 14 },
                { "haste", "Haste" },
            },
        },
        {
            key = "offensive", name = "Offensive", icon = I .. "Ability_Warrior_OffensiveStance",
            summary = "Threat first: the hit and expertise caps, then crit and Attack Power.",
            stats = {
                { "expertise", "Expertise to 6.5% (soft cap)", cap = 6.5 },
                { "hit", "Hit to 8% (melee cap)", cap = 8 },
                { "expertise", "Expertise to 14% (hard cap)", cap = 14 },
                { "crit", "Crit" },
                { "ap", "Attack Power / Strength" },
                { "stamina", "Stamina", note = "Still need to survive." },
                { "haste", "Haste" },
                { "agility", "Agility" },
                { "blockvalue", "Block Value" },
                { "defense", "Defense before 440", cap = 440 },
                { "armor", "Armor" },
                { "defense", "Defense after 440" },
                { "parry", "Parry" },
                { "dodge", "Dodge" },
                { "blockchance", "Block Chance" },
            },
        },
    },

    caps = {
        { "hit", 8, "Melee hit cap", note = "Level 63 boss. Against level 60 / 61 / 62: 5% / 5.5% / 6%." },
        { "expertise", 6.5, "Expertise soft cap", note = "Removes the boss's 6.5% dodge. Expertise past 6% counts half." },
        { "expertise", 14, "Expertise hard cap", note = "Removes the boss's 14% parry (and parry haste). Nothing past 14%." },
        { "defense", 440, "Defense cap", note = "A level 63 boss can no longer crit you. Not a must in Classic; unclear how needed in Forever." },
        { "weaponskill", 310, "Weapon skill +10", info = true,
          note = "No glancing-blow penalty against a level 63 boss; each point below costs 3% (30% at +0)." },
        { "spellhit", 17, "Spell hit cap", info = true,
          note = "Level 63 boss (4% / 6% / 11% against level 60 / 61 / 62). Only Taunt uses it - not worth chasing." },
    },

    values = {
        note = "Rough single-target values with the Deep Protection Impale build; they shift a little with gear and talents.",
        { "expertise", "1% Expertise before the soft cap", "115 AP" },
        { "hit", "1% Hit before the melee cap", "60 AP" },
        { "expertise", "1% Expertise between the caps", "46 AP" },
        { "crit", "1% Crit", "34 AP" },
        { "haste", "1% Haste", "21 AP" },
    },

    conversions = {
        { "stamina", "1 Stamina", "10 Health" },
        { "strength", "1 Strength", "2 Attack Power" },
        { "strength", "20 Strength", "1 Block Value" },
        { "agility", "1 Agility", "2 Armor" },
        { "agility", "20 Agility", "1% Crit and 1% Dodge" },
        { "defense", "1 Defense", "0.04% block, dodge, parry, miss; -0.04% chance to be crit" },
        { "blockvalue", "1 Block Value", "2 Shield Slam damage" },
    },

    about = {
        stamina = "By far the most valuable stat against dying, especially in raids. No cap, but there is a point "
            .. "where you stop trading offence for it.",
        strength = "The best primary stat for damage and threat. 20 Strength = 1 Block Value: a very inefficient tank stat.",
        agility = "The second-best primary stat for defence after Stamina (armor, dodge, crit); about 70% of "
            .. "Strength's offensive value.",
        ap = "How your abilities scale - the best way to more threat. Revenge 28%, Thunder Clap 7%, Sunder Armor 5% "
            .. "(threat) of AP; Shield Slam scales with Block Value instead.",
        hit = "8% stops your melee attacks missing a level 63 boss.",
        spellhit = "Few warrior abilities use spell hit (Taunt is one): not worth chasing.",
        expertise = "The most important secondary stat before the soft cap: more hits land, fewer parry hastes, more "
            .. "rage, steadier threat.",
        crit = "Little defensive value, but the best threat stat once hit and expertise are capped. Crit auto attacks "
            .. "give 75% more rage.",
        haste = "A poor offensive stat for Protection, and a small defensive loss (more swings the boss can parry-haste).",
        weaponskill = "Rare on items. Each point up to +10 cuts the glancing-blow penalty against bosses.",
        defense = "440 is the point where a boss can no longer crit you; Defense still helps after it, minus the crit part.",
        armor = "Smooths out physical damage taken: valued above avoidance.",
        parry = "Avoidance is unreliable; prefer Stamina, Defense and Armor. A parry speeds up your next swing (parry haste).",
        dodge = "Avoidance is unreliable; prefer Stamina, Defense and Armor.",
        blockchance = "Blocked hits cannot crit or crush, and blocks feed Revenge and Shield Specialization - but "
            .. "Shield Block already covers the combat table while it is up.",
        blockvalue = "Low value in raids, strong in dungeons (many small hits). Shield Slam gains 2 damage per point.",
    },
})
