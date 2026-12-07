-- Protection Warrior BiS data.
-- Source of truth: Wowhead "Protection Warrior Tank Best in Slot Gear - WoW: Forever" (Riyani),
-- https://www.wowhead.com/forever/guide/classes/warrior/protection/bis-gear  (updated 2026-11-29)
--
-- HOW TO ADD A NEW PHASE (e.g. Tier 1 once Molten Core opens):
--   1. Add any new items to Data/Items.lua with their source (S.Drop / S.Quest / ...).
--      For a raid, also add the raid to ns.ACTIVITIES in Core.lua (cat = "dungeon" works fine).
--   2. Copy the phase block below, give it a new key/name, change the slot lists and sets,
--      and append it to `phases` at the bottom.
--   The newest phase (last in the list) is shown by default; older ones stay selectable.
--   Use the same phase key (p1, t1, ...) in every source's file so switching source keeps the phase.
--
-- PHASE FIELDS (all optional except slots; each source fills in what its guide has):
--   slots    = { SLOT = { { itemId, rank, label = "...", tags = "...", note = "...", horde/alliance = twinId }, ... } }
--              rank = a key of ns.RANKS (Core.lua); label overrides the rank text; tags = the guide's own categories.
--   tips     = { SLOT = "short note" }            enchants = { SLOT = { { "label", "enchant" }, ... } }
--   sets     = { { key, name, short, color, icon, desc, items = { SLOT = id or { id, id } },
--                  enchants = { SLOT = "enchant" } }, ... }      caps = "one line"   source = "footer credit"
--   Set items use the base id of a twin entry (the one listed first in `slots`); the faction swap applies.
local _, ns = ...

---------------------------------------------------------------------------
-- Phases
---------------------------------------------------------------------------
local SET_COLORS = {
    balanced  = { 1.00, 0.82, 0.30 },
    offensive = { 1.00, 0.42, 0.36 },
    defensive = { 0.40, 0.72, 1.00 },
    budget    = { 0.45, 0.90, 0.45 },
}

local phase1 = {
    key = "p1",
    name = "Phase 1",
    sub = "Pre-raid",
    source = "Wowhead - Riyani - updated 2026-11-29",
    caps = "Caps: Defense 440 (uncrittable)  -  Hit 8%  -  Expertise 6.5% (no dodge) / 14% (no parry)",

    slots = {
        HEAD = {
            { 12640, "bis" }, { 22411, "great" }, { 226869, "great" }, { 226860, "great" },
            { 12620, "good" }, { 287019, "option" },
        },
        SHOULDER = {
            { 226867, "bis" }, { 287022, "obis" }, { 12557, "great" }, { 20517, "great" },
            { 272637, "good", alliance = 272741 }, { 250577, "option" },
        },
        BACK = {
            { 272415, "bis" }, { 272414, "obis" }, { 18511, "great" }, { 13397, "good" }, { 276737, "option" },
        },
        CHEST = {
            { 12895, "bis" }, { 226862, "obis" }, { 11726, "great" }, { 226872, "great" },
            { 280073, "good" }, { 15413, "option" },
        },
        WRIST = {
            { 226865, "bis" }, { 12936, "obis" }, { 280010, "great" }, { 13400, "good" },
            { 280061, "option" }, { 21996, "set" },
        },
        HANDS = {
            { 226870, "bis" }, { 226861, "obis" }, { 14551, "obis" }, { 13162, "great" },
            { 280086, "good" }, { 12639, "option" }, { 867, "situ", label = "BiS vs Undead" },
        },
        WAIST = {
            { 272403, "bis" }, { 276742, "obis" }, { 13142, "great" }, { 226866, "good" }, { 13502, "option" },
        },
        LEGS = {
            { 13498, "bis" }, { 22672, "great", horde = 22651 }, { 226868, "good" }, { 280024, "good" }, { 22328, "option" },
        },
        FEET = {
            { 287033, "bis" }, { 226871, "great" }, { 13259, "good" }, { 13070, "good" }, { 18521, "option" },
        },
        NECK = {
            { 19491, "bis" }, { 22150, "great" }, { 15411, "great" }, { 275736, "great" },
            { 17044, "good" }, { 13091, "option" },
        },
        FINGER = {
            { 19325, "bis" }, { 272408, "great" }, { 17713, "great" }, { 12548, "great" }, { 13098, "great" },
            { 2246, "good" }, { 13373, "option" }, { 280015, "option" }, { 260216, "set" },
        },
        TRINKET = {
            { 272437, "bis" }, { 18466, "great" }, { 22321, "great" }, { 19289, "great" },
            { 272440, "good" }, { 280065, "good" }, { 11815, "good" }, { 13965, "good" }, { 14557, "good" },
            { 11810, "option" }, { 20071, "option", horde = 20072 },
        },
        MAINHAND = {
            { 11684, "bis" }, { 13952, "great" }, { 22384, "great" }, { 12590, "great" }, { 15806, "great" },
            { 280022, "great" }, { 12940, "great" }, { 280012, "good" }, { 2244, "good" }, { 17705, "good" },
            { 280029, "option" },
        },
        OFFHAND = {
            { 19321, "bis" }, { 1169, "obis" }, { 18696, "great" }, { 18673, "great" }, { 280063, "great" },
            { 18499, "good" }, { 12602, "option" },
        },
        RANGED = {
            { 18323, "bis" }, { 280020, "great" }, { 19107, "good" }, { 12651, "good" }, { 280083, "good" },
            { 16996, "good" }, { 2100, "option" },
        },
    },

    -- Short paraphrased notes from the guide, one per slot.
    tips = {
        HEAD = "Lionheart Helm's 2% Hit makes the 8% cap easy, but it has no Stamina. Doing the T0.5 chain? Its helm is the high-Stamina alternative.",
        SHOULDER = "T0.5 pauldrons are the defensive pick; Spaulders of Containment lead for threat thanks to Expertise.",
        BACK = "Both top cloaks cost 75 Reals and are close; Howler's Furs doubles as Fury/Arms BiS.",
        CHEST = "Chromatic Flight needs the Chromatic Carapace from Gyth (UBRS, low drop rate).",
        WRIST = "T0.5 wrists are the general pick; Battleborn Armbraces trade all Stamina for threat.",
        HANDS = "T0.5 gloves are best overall; Edgemaster's is valued for its 1% Expertise.",
        WAIST = "Valiant's Waistguard is the all-round pick; The Questioner (Alcaz Prison) is easy to solo at 60.",
        LEGS = "Expertise makes Mastersmith Leggings BiS in most sets; T0.5 legs are the defensive swap.",
        FEET = "Furbolg Berserker's Boots (1% Expertise) are a rare BoE from Blackmaw Hold trash - check the AH.",
        NECK = "Amulet of the Darkmoon is pricey but lasts. Mark of Fordring locks out Ornate Adamantium Breastplate.",
        FINGER = "Don Julio's Band is ~15 h of Stormpike rep; Cutthroat's Signet and Blackstone Ring are realistic.",
        TRINKET = "Swap per fight. Lion Horn / Defender's Grip cut the most damage; Adaptive Combat Assistant is the threat pick.",
        MAINHAND = "Rage is normalized, so speed matters little. Iceblade Hacker's Frost proc also hits on Sunder and Revenge.",
        OFFHAND = "The Immovable Object shares the Stormpike grind with the BiS ring; Blackskull Shield is the threat pick.",
        RANGED = "Ranged is a stat stick. Satyr's Bow gives round numbers; Bloodseeker is an easy AV reward.",
    },

    enchants = {
        HEAD = { { "Def", "Lesser Arcanum of Constitution" }, { "Off", "Lesser Arcanum of Voracity" } },
        SHOULDER = { { "Best", "Chromatic Mantle of the Dawn" } },
        BACK = { { "Best", "Enchant Cloak - Agility" } },
        CHEST = { { "Def", "Enchant Chest - Major Stamina" }, { "Off", "Enchant Chest - Greater Stats" } },
        WRIST = { { "Def", "Enchant Bracer - Superior Stamina" }, { "Off", "Enchant Bracer - Superior Strength" } },
        HANDS = { { "Def", "Enchant Gloves - Greater Agility" }, { "Off", "Enchant Gloves - Superior Strength" } },
        LEGS = { { "Def", "Lesser Arcanum of Constitution" }, { "Off", "Lesser Arcanum of Voracity" } },
        FEET = { { "Def", "Enchant Boots - Greater Stamina" }, { "Off", "Enchant Boots - Greater Agility" }, { "Move", "Enchant Boots - Speed" } },
        NECK = { { "Def", "Enchant Necklace - Agility" }, { "Off", "Enchant Necklace - Strength" } },
    },

    -- Full gear sets from the guide's gear planner.
    sets = {
        { key = "balanced", name = "Balanced", short = "Bal", color = SET_COLORS.balanced,
          icon = "Interface\\Icons\\Ability_Warrior_DefensiveStance",
          desc = "Recommended for most tanks: high Hit and Expertise while staying sturdy.",
          items = { HEAD = 12640, NECK = 22150, SHOULDER = 226867, BACK = 272415, CHEST = 12895, WRIST = 12936,
                    HANDS = 226870, WAIST = 272403, LEGS = 13498, FEET = 287033, FINGER = { 272408, 19325 },
                    TRINKET = { 272437, 18466 }, MAINHAND = 11684, OFFHAND = 19321, RANGED = 18323 } },
        { key = "offensive", name = "Offensive", short = "Off", color = SET_COLORS.offensive,
          icon = "Interface\\Icons\\Ability_Warrior_BattleShout",
          desc = "Maximum threat and damage, at the cost of Stamina and armor.",
          items = { HEAD = 12640, NECK = 19491, SHOULDER = 287022, BACK = 272414, CHEST = 226862, WRIST = 12936,
                    HANDS = 226861, WAIST = 276742, LEGS = 13498, FEET = 287033, FINGER = { 272408, 19325 },
                    TRINKET = { 272437, 22321 }, MAINHAND = 11684, OFFHAND = 1169, RANGED = 18323 } },
        { key = "defensive", name = "Defensive", short = "Def", color = SET_COLORS.defensive,
          icon = "Interface\\Icons\\Ability_Defend",
          desc = "Maximum effective health: Tier 0.5 heavy, more Stamina and Defense.",
          items = { HEAD = 226869, NECK = 275736, SHOULDER = 226867, BACK = 272415, CHEST = 12895, WRIST = 21996,
                    HANDS = 226870, WAIST = 226866, LEGS = 226868, FEET = 18521, FINGER = { 272408, 260216 },
                    TRINKET = { 272437, 18466 }, MAINHAND = 22384, OFFHAND = 19321, RANGED = 18323 } },
        { key = "budget", name = "Budget", short = "Bud", color = SET_COLORS.budget,
          icon = "Interface\\Icons\\INV_Misc_Coin_02",
          desc = "Easier to obtain: no long reputation grinds or very rare drops.",
          items = { HEAD = 22411, NECK = 275736, SHOULDER = 287022, BACK = 272415, CHEST = 15413, WRIST = 12936,
                    HANDS = 13162, WAIST = 272403, LEGS = 13498, FEET = 287033, FINGER = { 272408, 280015 },
                    TRINKET = { 272437, 18466 }, MAINHAND = 13952, OFFHAND = 18696, RANGED = 18323 } },
    },
}

ns:AddGuide("WARRIOR_PROTECTION", "wowhead", {
    author = "Riyani",
    url = "https://www.wowhead.com/forever/guide/classes/warrior/protection/bis-gear",
    phases = { phase1 },
})
