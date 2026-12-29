-- Protection Warrior consumables.
-- Source of truth: Icy Veins "World of Warcraft: Forever Protection Warrior - Consumables" (Abide),
-- https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-consumables-consumables  (updated 2026-12-20)
-- Icy Veins has no importance ratings: a summary table (type -> items, "X or Y" choices, short tags) and a
-- "Consumables Explained" part. Table items are the guide's picks ("or" choices after the first are alt);
-- items only named in the explanations are situ. Effects are short summaries of those explanations.
-- Field reference: Data/Wowhead/WarriorProtectionConsumables.lua.
local _, ns = ...

ns:AddConsumables("WARRIOR_PROTECTION", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-consumables-consumables",
    author = "Abide",
    updated = "2026-12-20",
    credit = "Icy Veins - Abide - updated 2026-12-20",

    groups = {
        -------------------------------------------------------------------
        {
            key = "raid", label = "Raid Prep", checklist = "pick",
            note = "Health, Armor and avoidance help you survive; Strength, Agility and Attack Power improve your "
                .. "threat. A consumable and a class buff giving the same primary stat do not stack.",
            cats = {
                { key = "elixir", label = "Flask & Elixirs", limit = "One flask; one buff per stat",
                  info = "Use one Strength choice and one Attack Power choice; Elixir of the Mongoose works with either. "
                      .. "Scrolls no longer stack with elixirs or class buffs in Forever.",
                  items = {
                    { 13510, "Flask of the Titans", "pick", type = "Flask", effect = "+1,200 max health for 2 h, persists through death" },
                    { 274275, "Flask of Natural Precision", "alt", type = "Flask",
                      effect = "+30 Stamina for 2 h (+2% Expertise in Mount Hyjal and its raids), persists through death",
                      note = "While you are short on Expertise" },
                    { 274273, "Flask of Natural Accuracy", "alt", type = "Flask",
                      effect = "+30 Stamina for 2 h (+2% Hit in Mount Hyjal and its raids), persists through death",
                      note = "While you are short on Hit" },
                    { 274274, "Flask of Natural Aggression", "alt", type = "Flask",
                      effect = "+30 Stamina for 2 h (+2% crit in Mount Hyjal and its raids), persists through death",
                      note = "Once Hit and Expertise are covered" },
                    { 250329, "Elixir of the Phalanx", "pick", type = "Health & Armor", effect = "+400 max health and +500 Armor for 1 h",
                      note = "Replaces separate health and armor elixirs" },
                    { 13452, "Elixir of the Mongoose", "pick", type = "Agility", effect = "+25 Agility and +2% crit for 1 h" },
                    { 12451, "Juju Power", "pick", type = "Strength", effect = "+30 Strength for 30 min" },
                    { 9206, "Elixir of Greater Strength", "alt", type = "Strength", effect = "+25 Strength for 1 h", note = "If Jujus are too expensive" },
                    { 12460, "Juju Might", "pick", type = "Attack Power", effect = "+40 Attack Power for 10 min", note = "Works alongside Juju Power" },
                    { 246948, "Distilled Firewater", "alt", type = "Attack Power", effect = "+35 Attack Power for 30 min" },
                    { 9088, "Gift of Arthas", "pick", type = "Shadow Resistance & Debuff",
                      effect = "+10 Shadow Resistance; attackers may take +8 physical damage for 3 min" },
                    { 3826, "Troll's Blood Elixir", "pick", type = "Health Regeneration", effect = "12 health every 5 sec for 1 h" },
                    { 8411, "Lung Juice Cocktail", "pick", type = "Blasted Lands (one at a time)", effect = "+25 Stamina for 1 h" },
                    { 8412, "Ground Scorpok Assay", "alt", type = "Blasted Lands (one at a time)", effect = "+25 Agility for 1 h" },
                    { 8410, "R.O.I.D.S.", "alt", type = "Blasted Lands (one at a time)", effect = "+25 Strength for 1 h" },
                  } },
                { key = "weapon", label = "Weapon Stones", limit = "One per weapon",
                  info = "The dense stones add 8 weapon damage and are the cheaper choice.",
                  items = {
                    { 18262, "Elemental Sharpening Stone", "pick", effect = "+2% melee crit for 30 min" },
                    { 12404, "Dense Sharpening Stone", "alt", effect = "+8 weapon damage for 30 min", note = "Cheaper - edged weapons" },
                    { 12643, "Dense Weightstone", "alt", effect = "+8 weapon damage for 30 min", note = "Cheaper - blunt weapons" },
                  } },
                { key = "food", label = "Food", limit = "One Well Fed buff",
                  info = "Eat your main food first, wait for Well Fed, then use the chili to keep both. The rum's drink "
                      .. "buff stacks with both.",
                  items = {
                    { 250068, "Savory Turtle Stew", "pick", type = "Well Fed", effect = "+20 Stamina for 15 min", note = "Defensive" },
                    { 250081, "Clam Linguine", "alt", type = "Well Fed", effect = "+20 Stamina for 15 min", note = "Defensive" },
                    { 20452, "Smoked Desert Dumplings", "pick", type = "Well Fed", effect = "+20 Strength for 15 min", note = "Threat" },
                    { 250070, "Bear Bruscitti", "alt", type = "Well Fed", effect = "+20 Strength for 15 min", note = "Threat" },
                    { 250071, "Steaming Stag Steak", "alt", type = "Well Fed", effect = "+20 Strength for 15 min", note = "Threat" },
                    { 12217, "Dragonbreath Chili", "pick", type = "Extra buffs", effect = "Melee attacks can deal extra Fire damage, 10 min" },
                    { 21151, "Rumsey Rum Black Label", "pick", type = "Extra buffs", effect = "+15 Stamina for 15 min" },
                  } },
            },
        },
        -------------------------------------------------------------------
        {
            key = "combat", label = "Combat",
            note = "Potions share a cooldown: choose between physical mitigation, threat, healing and the encounter's "
                .. "mechanics before using one.",
            cats = {
                { key = "potion", label = "Potions", limit = "Shared cooldown",
                  items = {
                    { 13455, "Greater Stoneshield Potion", "pick", type = "Main potions", effect = "+2,000 Armor for 2 min",
                      note = "Physical mitigation - use before heavy melee damage" },
                    { 13442, "Mighty Rage Potion", "pick", type = "Main potions", effect = "+45-75 Rage and +60 Strength for 20 sec",
                      note = "Threat, if you can spare the defensive potion" },
                    { 13446, "Major Healing Potion", "pick", type = "Main potions", effect = "1,313-2,188 health", note = "Emergency healing" },
                    { 250951, "Caustic Smog Potion", "pick", type = "Area damage", effect = "Cloud: 31-35 Nature damage a second for 12 sec",
                      note = "Sustained AoE threat" },
                    { 250953, "Dragonfire Potion", "pick", type = "Area damage", effect = "280 Fire damage in a frontal cone, then 35 every 2 sec for 8 sec" },
                    { 9224, "Potion of Demon Slaying", "pick", type = "Against specific enemies", effect = "+180 melee Attack Power vs Demons, 5 min" },
                    { 250955, "Potion of Beast Slaying", "pick", type = "Against specific enemies", effect = "+180 melee Attack Power vs Beasts, 5 min" },
                    { 13459, "Greater Shadow Protection Potion", "situ", type = "Magic protection", note = "Match the encounter's damage" },
                    { 13461, "Greater Arcane Protection Potion", "situ", type = "Magic protection" },
                    { 13458, "Greater Nature Protection Potion", "situ", type = "Magic protection" },
                    { 13457, "Greater Fire Protection Potion", "situ", type = "Magic protection" },
                    { 13456, "Greater Frost Protection Potion", "situ", type = "Magic protection" },
                    { 5634, "Free Action Potion", "situ", type = "Utility", effect = "Immune to stuns and slows for 30 sec",
                      note = "Use before the effect lands" },
                    { 3387, "Limited Invulnerability Potion", "situ", type = "Utility", effect = "Immune to physical attacks for 6 sec",
                      note = "Enemies can switch targets - not a normal tank cooldown" },
                  } },
                { key = "profession", label = "Profession Consumables", limit = "Extra AoE damage",
                  info = "Explosives share a 1-minute cooldown, the sapper has its own of 5 minutes and also damages you. "
                      .. "Dynamite and grenades work from a distance.",
                  items = {
                    { 10646, "Goblin Sapper Charge", "pick", type = "Engineering" },
                    { 18641, "Dense Dynamite", "pick", type = "Engineering" },
                    { 15993, "Thorium Grenade", "pick", type = "Engineering" },
                    { 260814, "SAF-T Clever Dynamite", "pick", type = "No profession required", effect = "340-460 Fire damage within 5 yd" },
                    { 260816, "EZ-Thro Thorium Grenade", "pick", type = "No profession required", note = "Brief stun, broken by damage" },
                  } },
                { key = "other", label = "Other Consumables", limit = "Encounter specific",
                  items = {
                    { 13180, "Stratholme Holy Water", "pick", effect = "438-562 damage to Undead within 10 yd", note = "Against Undead" },
                    { 5052, "Unconscious Dig Rat", "pick", effect = "Summons a rat - hit it for Rage just before a boss pull",
                      note = "Rare drop, Bael Modan (Barrens); unique" },
                  } },
            },
        },
    },
})
