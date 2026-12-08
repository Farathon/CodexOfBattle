-- Arms Warrior consumables.
-- Source of truth: Icy Veins "World of Warcraft: Forever Arms Warrior - Consumables" (Abide),
-- https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-consumables-consumables  (updated 2026-12-05)
-- Same layout as Data/IcyVeins/WarriorProtectionConsumables.lua (see its header). The Fury page is word for word
-- the same list today; it keeps its own file because the two pages may diverge.
local _, ns = ...

ns:AddConsumables("WARRIOR_ARMS", "icyveins", {
    url = "https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-consumables-consumables",
    author = "Abide",
    updated = "2026-12-05",
    credit = "Icy Veins - Abide - updated 2026-12-05",

    groups = {
        -------------------------------------------------------------------
        {
            key = "raid", label = "Raid Prep", checklist = "pick",
            note = "Strength, Agility and Attack Power improve your damage. A consumable and a class buff giving the "
                .. "same primary stat do not stack.",
            cats = {
                { key = "elixir", label = "Flask & Elixirs", limit = "One flask; one buff per stat",
                  info = "Use one Strength choice and one Attack Power choice; Elixir of the Mongoose works with either. "
                      .. "Scrolls no longer stack with elixirs in Forever.",
                  items = {
                    { 274274, "Flask of Natural Aggression", "later", type = "Flask",
                      effect = "+30 Stamina for 2 h (+2% crit in Hyjal zones), persists through death",
                      note = "Hyjal regions - not yet available" },
                    { 13452, "Elixir of the Mongoose", "pick", type = "Agility", effect = "+25 Agility and +2% crit for 30 min" },
                    { 12451, "Juju Power", "pick", type = "Strength", effect = "+30 Strength for 30 min" },
                    { 9206, "Elixir of Greater Strength", "alt", type = "Strength", effect = "+25 Strength for 1 h", note = "If Jujus are too expensive" },
                    { 12460, "Juju Might", "pick", type = "Attack Power", effect = "+40 Attack Power for 10 min", note = "Works alongside Juju Power" },
                    { 246948, "Distilled Firewater", "alt", type = "Attack Power", effect = "+35 Attack Power for 20 min" },
                    { 8412, "Ground Scorpok Assay", "pick", type = "Blasted Lands (one at a time)", effect = "+25 Agility for 1 h" },
                    { 8410, "R.O.I.D.S.", "alt", type = "Blasted Lands (one at a time)", effect = "+25 Strength for 1 h" },
                  } },
                { key = "weapon", label = "Weapon Stones", limit = "One per weapon",
                  info = "Each adds 8 weapon damage for 30 minutes and works alongside Windfury Totem in Forever.",
                  items = {
                    { 12404, "Dense Sharpening Stone", "pick", note = "Edged weapons" },
                    { 12643, "Dense Weightstone", "pick", note = "Blunt weapons" },
                  } },
                { key = "food", label = "Food", limit = "One Well Fed buff",
                  info = "Eat your main food first, wait for Well Fed, then use the chili to keep both. The rum's drink "
                      .. "buff stacks with both.",
                  items = {
                    { 20452, "Smoked Desert Dumplings", "pick", type = "Well Fed", effect = "+20 Strength for 15 min" },
                    { 12217, "Dragonbreath Chili", "pick", type = "Extra buffs", effect = "Melee attacks can deal extra Fire damage, 10 min" },
                    { 21151, "Rumsey Rum Black Label", "pick", type = "Extra buffs", effect = "+15 Stamina for 15 min" },
                  } },
            },
        },
        -------------------------------------------------------------------
        {
            key = "combat", label = "Combat",
            note = "Potions share a cooldown: plan when to use your damage and your survival consumables.",
            cats = {
                { key = "potion", label = "Potions", limit = "Shared cooldown",
                  items = {
                    { 13442, "Mighty Rage Potion", "pick", type = "Main potions", effect = "+45-75 Rage and +60 Strength for 20 sec",
                      note = "Main damage potion - line it up with your cooldowns" },
                    { 13446, "Major Healing Potion", "pick", type = "Main potions", note = "Emergency healing" },
                    { 9224, "Potion of Demon Slaying", "pick", type = "Against specific enemies", effect = "+180 melee Attack Power vs Demons, 5 min" },
                    { 250955, "Potion of Beast Slaying", "pick", type = "Against specific enemies", effect = "+180 melee Attack Power vs Beasts, 5 min" },
                    { 13459, "Greater Shadow Protection Potion", "situ", type = "Magic protection", note = "Match the encounter's damage" },
                    { 13461, "Greater Arcane Protection Potion", "situ", type = "Magic protection" },
                    { 13458, "Greater Nature Protection Potion", "situ", type = "Magic protection" },
                    { 13457, "Greater Fire Protection Potion", "situ", type = "Magic protection" },
                    { 13456, "Greater Frost Protection Potion", "situ", type = "Magic protection" },
                    { 5634, "Free Action Potion", "situ", type = "Utility", effect = "Immune to stuns and slows for 30 sec",
                      note = "Use before the effect lands" },
                    { 3387, "Limited Invulnerability Potion", "situ", type = "Utility", effect = "Immune to physical attacks for 6 sec" },
                  } },
                { key = "profession", label = "Profession Consumables", limit = "Extra AoE damage",
                  info = "The sapper also damages you. Dynamite and grenades work from a distance.",
                  items = {
                    { 10646, "Goblin Sapper Charge", "pick", type = "Engineering" },
                    { 18641, "Dense Dynamite", "pick", type = "Engineering" },
                    { 15993, "Thorium Grenade", "pick", type = "Engineering" },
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
