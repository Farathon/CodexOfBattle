-- Fury Warrior consumables.
-- Source of truth: Wowhead "Fury Warrior Enchants & Consumables - WoW: Forever" (Babyhoof),
-- https://www.wowhead.com/forever/guide/classes/warrior/fury/enchants-consumables-pve-dps  (updated 2026-12-08)
-- The guide gives one short "Best" table (type -> item), no importance ratings: every entry is its pick
-- and starts out on the Raid Checklist. Field reference: Data/Wowhead/WarriorProtectionConsumables.lua.
-- The guide links Dense Weightstone's recipe (spell 16640); the item 12643 is used.
local _, ns = ...

ns:AddConsumables("WARRIOR_FURY", "wowhead", {
    url = "https://www.wowhead.com/forever/guide/classes/warrior/fury/enchants-consumables-pve-dps",
    author = "Babyhoof",
    updated = "2026-12-08",
    credit = "Wowhead - Babyhoof - updated 2026-12-08",

    groups = {
        {
            key = "raid", label = "Raiding", checklist = "pick",
            note = "The guide's best consumables for raiding, one per type.",
            cats = {
                { key = "best", label = "Best Consumables", limit = "One per type",
                  items = {
                    { 13510, "Flask of the Titans", "pick", type = "Flask" },
                    { 12451, "Juju Power", "pick", type = "Strength Increase" },
                    { 13452, "Elixir of the Mongoose", "pick", type = "Agility / Critical Strike" },
                    { 12460, "Juju Might", "pick", type = "Attack Power" },
                    { 250329, "Elixir of the Phalanx", "pick", type = "Health / Armor" },
                    { 8410, "R.O.I.D.S.", "pick", type = "Blasted Lands (unique)" },
                    { 13442, "Mighty Rage Potion", "pick", type = "Combat Potion" },
                    { 12404, "Dense Sharpening Stone", "pick", type = "Weapon Buff", note = "Edged weapons" },
                    { 12643, "Dense Weightstone", "pick", type = "Weapon Buff", note = "Blunt weapons" },
                    { 20452, "Smoked Desert Dumplings", "pick", type = "Food", note = "Any one of the three" },
                    { 250071, "Steaming Stag Steak", "pick", type = "Food", note = "Any one of the three" },
                    { 250070, "Bear Bruscitti", "pick", type = "Food", note = "Any one of the three" },
                    { 12217, "Dragonbreath Chili", "pick", type = "Additional Food Buff" },
                    { 18641, "Dense Dynamite", "pick", type = "Engineering Items" },
                    { 10646, "Goblin Sapper Charge", "pick", type = "Engineering Items" },
                    { 11951, "Whipper Root Tuber", "pick", type = "Health Consumable" },
                    { 247755, "Elixir of Minor Force", "pick", type = "Physical Damage" },
                  } },
            },
        },
    },
})
