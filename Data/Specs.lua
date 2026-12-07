-- Warrior specializations. Each spec gets one guide per source of truth
-- (Data/Wowhead/Warrior<Spec>.lua, Data/IcyVeins/Warrior<Spec>.lua, ...) via ns:AddGuide.
local _, ns = ...

ns:RegisterSpec({
    key = "WARRIOR_PROTECTION",
    class = "WARRIOR",
    name = "Protection Warrior",
    short = "Prot",
    slotLabels = { MAINHAND = "One-Hand", OFFHAND = "Shield" },
    icon = "Interface\\Icons\\INV_Shield_06",
})

ns:RegisterSpec({
    key = "WARRIOR_ARMS",
    class = "WARRIOR",
    name = "Arms Warrior",
    short = "Arms",
    icon = "Interface\\Icons\\Ability_Warrior_SavageBlow",
})

ns:RegisterSpec({
    key = "WARRIOR_FURY",
    class = "WARRIOR",
    name = "Fury Warrior",
    short = "Fury",
    slotLabels = { MAINHAND = "Main Hand", OFFHAND = "Off-Hand" },
    icon = "Interface\\Icons\\Ability_Warrior_InnerRage",
})
