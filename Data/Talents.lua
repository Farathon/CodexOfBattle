-- Warrior talent trees of WoW Forever (shared by every talent build of every source).
-- Read from the Wowhead Forever talent calculator (embedded in the Wowhead talent guides), 2026-12-09.
-- Forever changed the Classic trees (new talents such as Vanguard, Master of Defense, Gore Drinker, ...),
-- so this table is the reference, not the Classic one.
--
-- T(tree, row, col, maxRank, spellId, "Name", "icon")
--   tree = 1 Arms, 2 Fury, 3 Protection (the order of the game's talent tabs)
--   row  = tier 1..7, col = column 1..4 (as the game's GetTalentInfo returns them)
--   spellId = the talent's rank-1 spell (Wowhead links); icon = file in Interface\Icons
local _, ns = ...

ns.TALENT_TREES = {
    { key = "arms", name = "Arms",       icon = "Interface\\Icons\\Ability_Rogue_Eviscerate", talents = {} },
    { key = "fury", name = "Fury",       icon = "Interface\\Icons\\Ability_Warrior_InnerRage", talents = {} },
    { key = "prot", name = "Protection", icon = "Interface\\Icons\\INV_Shield_06", talents = {} },
}
ns.TALENTS = {} -- spellId -> talent

local function T(tree, row, col, max, id, name, icon)
    local t = { tree = tree, row = row, col = col, max = max, id = id, name = name,
        icon = "Interface\\Icons\\" .. icon }
    table.insert(ns.TALENT_TREES[tree].talents, t)
    ns.TALENTS[id] = t
end

-- Arms
T(1, 1, 1, 3, 12282, "Improved Heroic Strike", "ability_rogue_ambush")
T(1, 1, 2, 5, 16462, "Deflection", "ability_parry")
T(1, 1, 3, 3, 12286, "Improved Rend", "ability_gouge")
T(1, 2, 1, 2, 12285, "Improved Charge", "ability_warrior_charge")
T(1, 2, 2, 3, 12295, "Improved Tactical Mastery", "spell_nature_enchantarmor")
T(1, 2, 4, 2, 12290, "Improved Overpower", "inv_sword_05")
T(1, 3, 2, 1, 12296, "Anger Management", "spell_holy_blessingofstamina")
T(1, 3, 3, 3, 12834, "Deep Wounds", "ability_backstab")
T(1, 4, 1, 1, 1310222, "Spearing Strike", "inv_spear_01")
T(1, 4, 2, 3, 12163, "Two-Handed Weapon Specialization", "inv_axe_09")
T(1, 4, 3, 2, 16493, "Impale", "ability_searingarrow")
T(1, 5, 1, 2, 1289682, "Bloodthrill", "inv_sword_01")
T(1, 5, 2, 1, 12292, "Sweeping Strikes", "ability_rogue_slicedice")
T(1, 5, 3, 5, 1290261, "Weaponmaster", "garrison_weaponupgrade")
T(1, 6, 1, 2, 12862, "Improved Slam", "ability_warrior_decisivestrike")
T(1, 6, 3, 3, 12289, "Improved Hamstring", "ability_shockwave")
T(1, 7, 2, 1, 12294, "Mortal Strike", "ability_warrior_savageblow")
-- Fury
T(2, 1, 2, 5, 12321, "Booming Voice", "spell_nature_purge")
T(2, 1, 3, 5, 12320, "Cruelty", "ability_rogue_eviscerate")
T(2, 2, 2, 5, 1323964, "Lingering Rage", "ability_warrior_secondwind")
T(2, 2, 3, 5, 12322, "Unbridled Wrath", "spell_nature_stoneclawtotem")
T(2, 3, 1, 3, 1323963, "Furious Precision", "ability_warrior_incite")
T(2, 3, 2, 1, 12323, "Piercing Howl", "spell_shadow_deathscream")
T(2, 3, 3, 3, 16487, "Blood Craze", "spell_shadow_summonimp")
T(2, 3, 4, 5, 12317, "Enrage", "spell_shadow_unholyfrenzy")
T(2, 4, 1, 5, 23584, "Dual Wield Specialization", "ability_dualwield")
T(2, 4, 2, 1, 1329555, "Reckless Swings", "ability_warrior_bloodfrenzy")
T(2, 4, 4, 2, 20502, "Improved Execute", "inv_sword_48")
T(2, 5, 1, 2, 20500, "Improved Berserker Rage", "spell_nature_ancestralguardian")
T(2, 5, 2, 1, 12328, "Death Wish", "spell_shadow_deathpact")
T(2, 5, 3, 2, 1323967, "Gore Drinker", "racial_troll_berserk")
T(2, 5, 4, 2, 20504, "Improved Intercept", "ability_rogue_sprint")
T(2, 6, 1, 2, 1310315, "Improved Whirlwind", "ability_whirlwind")
T(2, 6, 3, 3, 12319, "Flurry", "ability_ghoulfrenzy")
T(2, 7, 2, 1, 23881, "Bloodthirst", "spell_nature_bloodlust")
-- Protection
T(3, 1, 1, 2, 12301, "Improved Bloodrage", "ability_racial_bloodrage")
T(3, 1, 2, 5, 12298, "Shield Specialization", "inv_shield_06")
T(3, 1, 3, 5, 12962, "Iron Will", "spell_magic_magearmor")
T(3, 2, 1, 5, 12297, "Anticipation", "spell_nature_mirrorimage")
T(3, 2, 3, 3, 12797, "Improved Revenge", "ability_warrior_revenge")
T(3, 2, 4, 3, 12287, "Improved Thunder Clap", "ability_thunderclap")
T(3, 3, 1, 1, 12975, "Last Stand", "spell_holy_ashestoashes")
T(3, 3, 2, 2, 1310316, "Master of Defense", "ability_warrior_shieldguard")
T(3, 3, 3, 3, 12313, "Improved Disarm", "ability_warrior_disarm")
T(3, 3, 4, 3, 12792, "Defiance", "ability_warrior_innerrage")
T(3, 4, 1, 3, 12308, "Improved Sunder Armor", "ability_warrior_sunder")
T(3, 4, 2, 1, 1310317, "Vanguard", "ability_warrior_shieldcharge")
T(3, 4, 3, 2, 12311, "Improved Shield Bash", "ability_warrior_shieldbash")
T(3, 5, 1, 2, 12312, "Improved Shield Wall", "ability_warrior_shieldwall")
T(3, 5, 2, 1, 12809, "Concussion Blow", "ability_thunderbolt")
T(3, 5, 3, 3, 29787, "Focused Rage", "ability_warrior_focusedrage")
T(3, 6, 3, 5, 16538, "Bastion", "inv_shield_04")
T(3, 7, 2, 1, 23922, "Shield Slam", "inv_shield_05")
