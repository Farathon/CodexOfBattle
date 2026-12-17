-- Codex of Battle - main window. Built lazily on first open; refreshes only while shown.
local _, ns = ...
local UI = {}
ns.UI = UI

local CreateFrame, GameTooltip, UIParent = CreateFrame, GameTooltip, UIParent
local tinsert, ipairs, pairs, format, max = table.insert, ipairs, pairs, string.format, math.max

local WHITE = "Interface\\Buttons\\WHITE8X8"
local EDGE = "Interface\\Tooltips\\UI-Tooltip-Border"
local QUESTION = "Interface\\Icons\\INV_Misc_QuestionMark"

-- Palette: warm dark stone with gold accents (in the spirit of DungeonJournal's themes).
local C = {
    bg         = { 0.035, 0.030, 0.026, 0.97 },
    border     = { 0.55, 0.40, 0.18, 1 },
    soft       = { 0.27, 0.20, 0.11, 1 },
    header     = { 0.12, 0.085, 0.055, 0.96 },
    panel      = { 0.065, 0.052, 0.040, 0.94 },
    row        = { 0.105, 0.082, 0.060, 0.94 },
    rowHover   = { 0.185, 0.135, 0.080, 0.97 },
    rowTop     = { 0.150, 0.100, 0.045, 0.96 },
    sel        = { 0.36, 0.22, 0.08, 0.95 },
    tab        = { 0.10, 0.075, 0.05, 0.95 },
    title      = { 1.00, 0.80, 0.34 },
    text       = { 0.93, 0.86, 0.72 },
    muted      = { 0.66, 0.60, 0.50 },
    dim        = { 0.45, 0.41, 0.35 },
}

local RAIL_W = 74                  -- left rail with the section tabs (Gear, Consumables, ...)
local LEFT = 12 + RAIL_W + 6       -- left edge of the section's own area
local W, H = 840 + RAIL_W + 6, 560
local NAV_W = 208
local ROW_H, ROW_GAP = 44, 4
local NAV_H = 24
local SECTION_H = 52
local CONTENT_W = W - LEFT - NAV_W - 8 - 12
local ROWS_W = CONTENT_W - 16 - 8

-- Sub-tabs of the Gear section
local TABS = {
    { key = "slot", label = "By Slot" },
    { key = "act",  label = "By Activity" },
    { key = "set",  label = "Gear Sets" },
}

-- Top-level sections in the left rail. soon = shown, but not clickable yet (tooltip only).
local SECTIONS = {
    { key = "gear", label = "Gear", icon = "Interface\\Icons\\INV_Chest_Plate06",
      desc = "Best-in-slot gear: by slot, by activity and gear sets." },
    { key = "consumables", label = "Consumables", icon = "Interface\\Icons\\INV_Potion_41",
      desc = "Flasks, elixirs, potions, food and other consumables for your spec." },
    { key = "enchants", label = "Enchants", icon = "Interface\\Icons\\Trade_Engraving",
      desc = "Enchants, armor kits and other permanent item upgrades, per gear slot." },
    { key = "talents",  label = "Talents",  icon = "Interface\\Icons\\INV_Misc_Book_11",
      desc = "Talent builds for raids, dungeons and PvP, compared with your own talents." },
    { key = "stats",    label = "Stats",    icon = "Interface\\Icons\\Spell_Holy_FistOfJustice",
      desc = "Stat priorities, caps and stat values, compared with your own stats." },
    { key = "rotation", label = "Rotation", icon = "Interface\\Icons\\Ability_Warrior_Cleave", soon = true },
    { key = "sims",     label = "Sims",     icon = "Interface\\Icons\\Trade_Engineering", soon = true },
}
-- Sections built from guide lists (Core.lua ns:AddList); db = saved selection key.
local LIST_KINDS = {
    consumables = { db = "cons" },
    enchants    = { db = "ench" },
    talents     = { db = "talent" }, -- own content panel (UI:ShowTalents)
    stats       = { db = "stat" },   -- stat rows of its own (UI:ShowStats)
}

local SECTION_BY_KEY = {}
for _, s in ipairs(SECTIONS) do SECTION_BY_KEY[s.key] = s end
UI.SECTIONS, UI.SECTION_BY_KEY = SECTIONS, SECTION_BY_KEY

---------------------------------------------------------------------------
-- Small widget helpers
---------------------------------------------------------------------------
local function Backdrop(f, bg, border, edgeSize)
    f:SetBackdrop({ bgFile = WHITE, edgeFile = EDGE, edgeSize = edgeSize or 12,
        insets = { left = 3, right = 3, top = 3, bottom = 3 } })
    f:SetBackdropColor(bg[1], bg[2], bg[3], bg[4] or 1)
    f:SetBackdropBorderColor(border[1], border[2], border[3], border[4] or 1)
end

local function Flat(f, bg, border)
    f:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    f:SetBackdropColor(bg[1], bg[2], bg[3], bg[4] or 1)
    f:SetBackdropBorderColor(border[1], border[2], border[3], border[4] or 1)
end

local function Font(parent, template, size, color)
    local fs = parent:CreateFontString(nil, "OVERLAY", template or "GameFontNormal")
    if size then
        local file, _, flags = fs:GetFont()
        if file then fs:SetFont(file, size, flags) end
    end
    if color then fs:SetTextColor(color[1], color[2], color[3]) end
    fs:SetJustifyH("LEFT")
    return fs
end

local function Color(c, text) return "|c" .. ns.Hex(c[1], c[2], c[3]) .. text .. "|r" end

-- Mouse-wheel scroll area with a thin position bar (no scrollbar widgets to keep it light).
local function CreateScroll(parent, width)
    local sf = CreateFrame("ScrollFrame", nil, parent)
    local child = CreateFrame("Frame", nil, sf)
    child:SetSize(width, 10)
    sf:SetScrollChild(child)
    sf.child = child
    sf:EnableMouseWheel(true)

    local bar = sf:CreateTexture(nil, "OVERLAY")
    bar:SetColorTexture(C.title[1], C.title[2], C.title[3], 0.45)
    bar:SetWidth(3)
    bar:Hide()

    function sf:UpdateBar()
        local range, h = self:GetVerticalScrollRange(), self:GetHeight()
        if range <= 1 or h <= 0 then bar:Hide() return end
        local th = max(24, h * h / (h + range))
        bar:SetHeight(th)
        bar:ClearAllPoints()
        bar:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, -(h - th) * (self:GetVerticalScroll() / range))
        bar:Show()
    end

    function sf:Wheel(delta)
        local range = self:GetVerticalScrollRange()
        local v = self:GetVerticalScroll() - delta * (ROW_H + ROW_GAP)
        if v < 0 then v = 0 elseif v > range then v = range end
        self:SetVerticalScroll(v)
        self:UpdateBar()
    end

    sf:SetScript("OnMouseWheel", sf.Wheel)
    sf:SetScript("OnScrollRangeChanged", function(self)
        local range = self:GetVerticalScrollRange()
        if self:GetVerticalScroll() > range then self:SetVerticalScroll(range) end
        self:UpdateBar()
    end)
    return sf, child
end

---------------------------------------------------------------------------
-- Nav button (left list) and item row (right list)
---------------------------------------------------------------------------
local function NavButton(parent, scroll)
    local b = CreateFrame("Button", nil, parent)
    b:SetHeight(NAV_H)
    b.bg = b:CreateTexture(nil, "BACKGROUND")
    b.bg:SetAllPoints()
    b.bg:SetColorTexture(C.sel[1], C.sel[2], C.sel[3], C.sel[4])
    b.hl = b:CreateTexture(nil, "HIGHLIGHT")
    b.hl:SetAllPoints()
    b.hl:SetColorTexture(1, 0.85, 0.5, 0.07)
    b.bar = b:CreateTexture(nil, "ARTWORK")
    b.bar:SetPoint("TOPLEFT")
    b.bar:SetPoint("BOTTOMLEFT")
    b.bar:SetWidth(3)
    b.bar:SetColorTexture(C.title[1], C.title[2], C.title[3], 1)

    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetSize(18, 18)
    b.icon:SetPoint("LEFT", 9, 0)
    b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    b.badge = Font(b, "GameFontHighlightSmall", 11, C.muted)
    b.badge:SetPoint("RIGHT", -8, 0)
    b.badge:SetJustifyH("RIGHT")

    b.star = b:CreateTexture(nil, "OVERLAY")
    b.star:SetSize(12, 12)
    b.star:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_1")
    b.star:SetPoint("RIGHT", b.badge, "LEFT", -4, 0)

    b.text = Font(b, "GameFontHighlight", 12, C.text)
    b.text:SetPoint("LEFT", b.icon, "RIGHT", 7, 0)
    b.text:SetPoint("RIGHT", b.star, "LEFT", -4, 0)
    b.text:SetWordWrap(false)

    b:SetScript("OnClick", function(self) if self.onClick then self.onClick(self) end end)
    b:SetScript("OnMouseWheel", function(_, d) scroll:Wheel(d) end)
    return b
end

local function RowTooltip(row)
    local rec = row.rec
    if not rec then return end
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    if GameTooltip.SetItemByID then GameTooltip:SetItemByID(rec.id) else GameTooltip:SetHyperlink("item:" .. rec.id) end
    local r, g, b = ns.RankColor(rec.rank)
    GameTooltip:AddLine(" ")
    GameTooltip:AddDoubleLine(ns.spec.name .. " - " .. ns.SlotLabel(rec.slot), ns.RankLabel(rec), 1, 0.8, 0.33, r, g, b)
    if rec.tags then GameTooltip:AddLine(ns:GetSource().name .. " tags: " .. rec.tags, 0.75, 0.75, 0.75, true) end
    GameTooltip:AddLine(ns.SourceText(rec.src), 1, 1, 1, true)
    if rec.note then GameTooltip:AddLine(rec.note, 0.8, 0.8, 0.8, true) end
    if row.enchant then GameTooltip:AddLine("Enchant: " .. row.enchant, 0.6, 0.85, 1, true) end
    if rec.sets then GameTooltip:AddLine("In gear sets: " .. ns.SetNames(rec), 1, 1, 1, true) end
    if rec.side then GameTooltip:AddLine(rec.side .. " only", 1, 0.45, 0.45) end
    GameTooltip:AddLine("Shift-click: link in chat  -  Ctrl-click: try on", 0.5, 0.5, 0.5)
    GameTooltip:Show()
end

local function ItemRow(parent, scroll)
    local r = CreateFrame("Button", nil, parent, "BackdropTemplate")
    r.fbisRow = true -- lets the global tooltip hook skip our own rows
    r:SetSize(ROWS_W, ROW_H)
    r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    Flat(r, C.row, C.soft)

    r.iconFrame = CreateFrame("Frame", nil, r, "BackdropTemplate")
    r.iconFrame:SetSize(36, 36)
    r.iconFrame:SetPoint("LEFT", 5, 0)
    r.iconFrame:SetBackdrop({ edgeFile = WHITE, edgeSize = 1 })
    r.icon = r.iconFrame:CreateTexture(nil, "ARTWORK")
    r.icon:SetPoint("TOPLEFT", 1, -1)
    r.icon:SetPoint("BOTTOMRIGHT", -1, 1)
    r.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    r.check = r.iconFrame:CreateTexture(nil, "OVERLAY")
    r.check:SetSize(16, 16)
    r.check:SetPoint("BOTTOMRIGHT", 5, -5)
    r.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")

    r.rank = CreateFrame("Frame", nil, r, "BackdropTemplate")
    r.rank:SetHeight(17)
    r.rank:SetPoint("TOPRIGHT", -7, -6)
    r.rank:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    r.rankText = Font(r.rank, "GameFontNormalSmall", 10)
    r.rankText:SetPoint("CENTER", 0, 0)
    r.rankText:SetJustifyH("CENTER")

    r.status = Font(r, "GameFontHighlightSmall", 11)
    r.status:SetPoint("RIGHT", r.rank, "LEFT", -8, 0)
    r.status:SetJustifyH("RIGHT")

    r.name = Font(r, "GameFontNormal", 13)
    r.name:SetPoint("TOPLEFT", r.iconFrame, "TOPRIGHT", 9, -2)
    r.name:SetPoint("RIGHT", r.status, "LEFT", -8, 0)
    r.name:SetWordWrap(false)

    r.sets = Font(r, "GameFontHighlightSmall", 10)
    r.sets:SetPoint("BOTTOMRIGHT", -8, 7)
    r.sets:SetJustifyH("RIGHT")

    r.src = Font(r, "GameFontHighlightSmall", 11, C.muted)
    r.src:SetPoint("BOTTOMLEFT", r.iconFrame, "BOTTOMRIGHT", 9, 2)
    r.src:SetPoint("RIGHT", r.sets, "LEFT", -8, 0)
    r.src:SetWordWrap(false)

    r:SetScript("OnEnter", function(self)
        self:SetBackdropColor(C.rowHover[1], C.rowHover[2], C.rowHover[3], C.rowHover[4])
        if self.tooltipFn then self.tooltipFn(self) else RowTooltip(self) end
    end)
    r:SetScript("OnLeave", function(self)
        local bg = self.isTop and C.rowTop or C.row
        self:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
        GameTooltip:Hide()
    end)
    r:SetScript("OnClick", function(self)
        if not self.rec then return end
        if self.rec.isSpell then
            local link = ns.GetSpellLink(self.rec.id)
            if link and _G.IsModifiedClick("CHATLINK") and _G.ChatEdit_InsertLink then _G.ChatEdit_InsertLink(link) end
            return
        end
        local _, link = ns.GetItemInfo(self.rec.id)
        if link and _G.HandleModifiedItemClick then _G.HandleModifiedItemClick(link) end
    end)
    r:SetScript("OnMouseWheel", function(_, d) scroll:Wheel(d) end)
    return r
end

-- right = text for the lower-right corner (set chips, or the set's enchant); enchant = tooltip line.
local function FillRow(r, rec, line, right, enchant)
    r.rec = rec
    r.enchant = enchant
    local name, _, quality, _, _, _, _, _, _, icon = ns.GetItemInfo(rec.id)
    icon = icon or ns.GetItemIcon(rec.id) or QUESTION
    if not name then ns.RequestItem(rec.id) end
    local qr, qg, qb = ns.QualityColor(quality)

    r.icon:SetTexture(icon)
    r.iconFrame:SetBackdropBorderColor(qr, qg, qb, 0.9)
    local text = name or rec.name
    if rec.tags then text = text .. "  " .. Color(C.dim, rec.tags) end
    r.name:SetText(text)
    r.name:SetTextColor(qr, qg, qb)
    r.src:SetText(line or "")

    local cr, cg, cb = ns.RankColor(rec.rank)
    r.rankText:SetText(ns.RankLabel(rec))
    r.rankText:SetTextColor(cr, cg, cb)
    r.rank:SetWidth(r.rankText:GetStringWidth() + 14)
    r.rank:SetBackdropColor(cr * 0.22, cg * 0.22, cb * 0.22, 0.9)
    r.rank:SetBackdropBorderColor(cr, cg, cb, 0.75)

    r.sets:SetText(right or "")

    local state = ns.OwnedState(rec.id)
    r.check:SetShown(state == "equipped")
    if state == "equipped" then
        r.status:SetText("|cff40ff40Equipped|r")
    elseif state == "bags" then
        r.status:SetText("|cffe0d0a0In bags|r")
    elseif state == "bank" then
        r.status:SetText("|cffb0a080In bank|r")
    else
        r.status:SetText("")
    end

    r.tooltipFn = nil
    if r.starBtn then r.starBtn:Hide() end
    r.isTop = ns.IsTop(rec)
    local bg = r.isTop and C.rowTop or C.row
    r:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
    r:SetBackdropBorderColor(C.soft[1], C.soft[2], C.soft[3], 1)
    r:Show()
end

---------------------------------------------------------------------------
-- Window
---------------------------------------------------------------------------
function UI:SavePosition()
    local point, _, relPoint, x, y = self.frame:GetPoint(1)
    ns.db.pos = { point, relPoint, x, y }
end

function UI:RestorePosition()
    local f, p = self.frame, ns.db.pos
    f:ClearAllPoints()
    if p then f:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else f:SetPoint("CENTER", 0, 40) end
end

local function TabButton(parent, def)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(124, 26)
    Flat(b, C.tab, C.soft)
    b.text = Font(b, "GameFontNormal", 12, C.muted)
    b.text:SetPoint("CENTER")
    b.text:SetJustifyH("CENTER")
    b.text:SetText(def.label)
    b.key = def.key
    b:SetScript("OnClick", function(self)
        ns.db.tab = self.key
        UI:Refresh(true)
    end)
    b:SetScript("OnEnter", function(self) if ns.db.tab ~= self.key then self.text:SetTextColor(C.text[1], C.text[2], C.text[3]) end end)
    b:SetScript("OnLeave", function(self) if ns.db.tab ~= self.key then self.text:SetTextColor(C.muted[1], C.muted[2], C.muted[3]) end end)
    return b
end

-- Vertical tab in the left rail: icon with the label under it.
local function SectionButton(parent, def)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(RAIL_W - 8, SECTION_H)
    b.key = def.key
    b.bg = b:CreateTexture(nil, "BACKGROUND")
    b.bg:SetAllPoints()
    b.bg:SetColorTexture(C.sel[1], C.sel[2], C.sel[3], C.sel[4])
    b.bar = b:CreateTexture(nil, "ARTWORK")
    b.bar:SetPoint("TOPLEFT")
    b.bar:SetPoint("BOTTOMLEFT")
    b.bar:SetWidth(3)
    b.bar:SetColorTexture(C.title[1], C.title[2], C.title[3], 1)
    if not def.soon then
        local hl = b:CreateTexture(nil, "HIGHLIGHT")
        hl:SetAllPoints()
        hl:SetColorTexture(1, 0.85, 0.5, 0.07)
    end

    local border = CreateFrame("Frame", nil, b, "BackdropTemplate")
    border:SetSize(28, 28)
    border:SetPoint("TOP", 0, -5)
    border:SetBackdrop({ edgeFile = WHITE, edgeSize = 1 })
    b.border = border
    b.icon = border:CreateTexture(nil, "ARTWORK")
    b.icon:SetPoint("TOPLEFT", 1, -1)
    b.icon:SetPoint("BOTTOMRIGHT", -1, 1)
    b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    b.icon:SetTexture(def.icon)

    b.text = Font(b, "GameFontNormalSmall", 10, C.muted)
    b.text:SetPoint("BOTTOMLEFT", 1, 5)
    b.text:SetPoint("BOTTOMRIGHT", -1, 5)
    b.text:SetJustifyH("CENTER")
    b.text:SetWordWrap(false)
    b.text:SetText(def.label)

    if def.soon then
        b.icon:SetDesaturated(true)
        b.icon:SetAlpha(0.45)
        b.border:SetBackdropBorderColor(C.soft[1], C.soft[2], C.soft[3], 1)
        b.text:SetTextColor(C.dim[1], C.dim[2], C.dim[3])
    end

    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(def.label)
        if def.soon then
            GameTooltip:AddLine("Coming soon", 0.65, 0.65, 0.65)
        else
            GameTooltip:AddLine(def.desc, 1, 1, 1, true)
            if ns.db.section ~= def.key then self.text:SetTextColor(C.text[1], C.text[2], C.text[3]) end
        end
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function(self)
        GameTooltip:Hide()
        if not def.soon and ns.db.section ~= def.key then self.text:SetTextColor(C.muted[1], C.muted[2], C.muted[3]) end
    end)
    b:SetScript("OnClick", function()
        if def.soon then return end
        UI:SetSection(def.key)
    end)
    return b
end

-- Navigation list (left) + content panel (right): the layout shared by the Gear, Consumables, ... sections.
-- top = y offset of the pane's top edge inside the window.
local function ListPane(parent, f, top)
    local p = { navButtons = {}, rows = {}, heads = {} }

    local nav = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    nav:SetPoint("TOPLEFT", f, "TOPLEFT", LEFT, top)
    nav:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", LEFT, 34)
    nav:SetWidth(NAV_W)
    Flat(nav, C.panel, C.soft)
    p.nav = nav
    p.navScroll = CreateScroll(nav, NAV_W - 10)
    p.navScroll:SetPoint("TOPLEFT", 4, -4)
    p.navScroll:SetPoint("BOTTOMRIGHT", -4, 4)

    local content = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    content:SetPoint("TOPLEFT", nav, "TOPRIGHT", 8, 0)
    content:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -12, 34)
    Flat(content, C.panel, C.soft)
    p.content = content

    local cIconBorder = CreateFrame("Frame", nil, content, "BackdropTemplate")
    cIconBorder:SetSize(42, 42)
    cIconBorder:SetPoint("TOPLEFT", 10, -10)
    cIconBorder:SetBackdrop({ edgeFile = WHITE, edgeSize = 1 })
    cIconBorder:SetBackdropBorderColor(C.soft[1] * 2, C.soft[2] * 2, C.soft[3] * 2, 1)
    p.cIcon = cIconBorder:CreateTexture(nil, "ARTWORK")
    p.cIcon:SetPoint("TOPLEFT", 1, -1)
    p.cIcon:SetPoint("BOTTOMRIGHT", -1, 1)
    p.cIcon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    p.cTitle = Font(content, "GameFontNormalLarge", 17, C.title)
    p.cTitle:SetPoint("TOPLEFT", cIconBorder, "TOPRIGHT", 10, -3)
    p.cSub = Font(content, "GameFontHighlightSmall", 12, C.muted)
    p.cSub:SetPoint("BOTTOMLEFT", cIconBorder, "BOTTOMRIGHT", 10, 3)
    p.cSub:SetPoint("RIGHT", content, "RIGHT", -12, 0)
    p.cSub:SetWordWrap(false)

    p.cInfo = Font(content, "GameFontHighlight", 12, C.text)
    p.cInfo:SetPoint("TOPLEFT", cIconBorder, "BOTTOMLEFT", 0, -9)
    p.cInfo:SetWidth(CONTENT_W - 24)
    p.cInfo:SetSpacing(3)

    p.divider = content:CreateTexture(nil, "ARTWORK")
    p.divider:SetHeight(1)
    p.divider:SetColorTexture(C.border[1], C.border[2], C.border[3], 0.5)

    p.rowScroll = CreateScroll(content, ROWS_W + 8)

    p.empty = Font(content, "GameFontHighlight", 13, C.muted)
    p.empty:SetJustifyH("CENTER")

    local act = CreateFrame("Button", nil, content, "BackdropTemplate")
    act:SetSize(150, 22)
    act:SetPoint("TOPRIGHT", -10, -10)
    Flat(act, C.tab, C.border)
    act.text = Font(act, "GameFontNormalSmall", 11, C.title)
    act.text:SetPoint("CENTER")
    act.text:SetJustifyH("CENTER")
    act:SetScript("OnEnter", function(self)
        self:SetBackdropColor(C.sel[1], C.sel[2], C.sel[3], C.sel[4])
        if self.tip then
            GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
            GameTooltip:SetText(self.text:GetText())
            GameTooltip:AddLine(self.tip, 1, 1, 1, true)
            GameTooltip:Show()
        end
    end)
    act:SetScript("OnLeave", function(self)
        self:SetBackdropColor(C.tab[1], C.tab[2], C.tab[3], C.tab[4])
        GameTooltip:Hide()
    end)
    act:Hide()
    p.action = act
    return p
end

function UI:Create()
    if self.frame then return end
    local f = CreateFrame("Frame", "CodexOfBattleFrame", UIParent, "BackdropTemplate")
    self.frame = f
    f:SetSize(W, H)
    f:SetFrameStrata("HIGH")
    f:SetToplevel(true)
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(s) s:StopMovingOrSizing() UI:SavePosition() end)
    Backdrop(f, C.bg, C.border, 14)
    tinsert(_G.UISpecialFrames, "CodexOfBattleFrame")
    f:Hide()
    self:RestorePosition()

    -- Header band -------------------------------------------------------
    local head = CreateFrame("Frame", nil, f, "BackdropTemplate")
    head:SetPoint("TOPLEFT", 6, -6)
    head:SetPoint("TOPRIGHT", -6, -6)
    head:SetHeight(52)
    Flat(head, C.header, C.soft)

    -- Spec icon (click: Protection / Arms / Fury) and source logo (click: Wowhead / Icy Veins)
    local function PickerButton(anchorTo, crop)
        local b = CreateFrame("Button", nil, head, "BackdropTemplate")
        b:SetSize(38, 38)
        if anchorTo then b:SetPoint("LEFT", anchorTo, "RIGHT", 6, 0) else b:SetPoint("LEFT", 9, 0) end
        b:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
        b:SetBackdropColor(0, 0, 0, 0.55)
        b:SetBackdropBorderColor(C.title[1], C.title[2], C.title[3], 0.8)
        b.tex = b:CreateTexture(nil, "ARTWORK")
        b.tex:SetPoint("TOPLEFT", 1, -1)
        b.tex:SetPoint("BOTTOMRIGHT", -1, 1)
        if crop then b.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93) end
        local hl = b:CreateTexture(nil, "HIGHLIGHT")
        hl:SetAllPoints(b.tex)
        hl:SetColorTexture(1, 0.9, 0.6, 0.18)
        local arrowBg = b:CreateTexture(nil, "OVERLAY")
        arrowBg:SetSize(14, 14)
        arrowBg:SetPoint("BOTTOMRIGHT", 3, -3)
        arrowBg:SetColorTexture(0, 0, 0, 0.75)
        local arrow = b:CreateTexture(nil, "OVERLAY", nil, 1)
        arrow:SetSize(12, 12)
        arrow:SetPoint("CENTER", arrowBg, "CENTER", 0, 0)
        arrow:SetTexture("Interface\\Buttons\\Arrow-Down-Up")
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
        return b
    end

    local specBtn = PickerButton(nil, true)
    self.specIcon = specBtn.tex
    specBtn:SetScript("OnClick", function(self) UI:ToggleMenu("spec", self) end)
    specBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
        GameTooltip:SetText(ns.spec.name)
        GameTooltip:AddLine("Click to choose a specialization.", 1, 1, 1)
        GameTooltip:Show()
    end)

    local srcBtn = PickerButton(specBtn, false)
    self.sourceIcon = srcBtn.tex
    srcBtn:SetScript("OnClick", function(self) UI:ToggleMenu("source", self) end)
    srcBtn:SetScript("OnEnter", function(self)
        local cons = UI.lists and UI.lists[ns.db.section] and ns:GetList(ns.db.section)
        if cons then
            GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
            GameTooltip:SetText("Source: " .. ns.SOURCE_BY_KEY[cons.source].name)
            GameTooltip:AddLine(cons.credit, 0.8, 0.8, 0.8)
            GameTooltip:AddLine(cons.url, 0.55, 0.55, 0.55, true)
            if cons.source ~= ns:GetSourceKey() then
                GameTooltip:AddLine(ns.SOURCE_BY_KEY[ns:GetSourceKey()].name .. " has no " .. ns.spec.name .. " " .. ns.db.section .. " list yet.", 1, 0.5, 0.4, true)
            end
            GameTooltip:AddLine("Click to choose the guide the lists come from.", 1, 1, 1, true)
            GameTooltip:Show()
            return
        end
        local src, guide = ns:GetSource(), ns:GetGuide()
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
        GameTooltip:SetText("Source: " .. src.name)
        local phase = ns:GetPhase()
        if phase and phase.source then GameTooltip:AddLine(phase.source, 0.8, 0.8, 0.8) end
        if guide and guide.url then GameTooltip:AddLine(guide.url, 0.55, 0.55, 0.55, true) end
        if src.key ~= ns:GetSourceKey() then
            GameTooltip:AddLine(ns.SOURCE_BY_KEY[ns:GetSourceKey()].name .. " has no " .. ns.spec.name .. " guide yet.", 1, 0.5, 0.4, true)
        end
        GameTooltip:AddLine("Click to choose the guide the lists come from.", 1, 1, 1, true)
        GameTooltip:Show()
    end)

    local title = Font(head, "GameFontNormalLarge", 18, C.title)
    title:SetPoint("TOPLEFT", srcBtn, "TOPRIGHT", 10, -2)
    title:SetText("Codex of Battle")
    self.subtitle = Font(head, "GameFontHighlightSmall", 12, C.muted)
    self.subtitle:SetPoint("BOTTOMLEFT", srcBtn, "BOTTOMRIGHT", 10, 2)

    local close = CreateFrame("Button", nil, head, "UIPanelCloseButton")
    close:SetPoint("RIGHT", head, "RIGHT", -2, 0)
    close:SetScript("OnClick", function() f:Hide() end)

    -- Phase selector: one button per phase (ns.PHASES), laid out right to left from the close button.
    -- A phase the selected guide has no list for is shown dimmed and can't be picked.
    self.phaseBtns = {}
    local prevBtn
    for i = #ns.PHASES, 1, -1 do
        local def = ns.PHASES[i]
        local b = CreateFrame("Button", nil, head, "BackdropTemplate")
        b:SetSize(168, 26)
        b:SetPoint("RIGHT", prevBtn or close, "LEFT", prevBtn and -4 or -6, 0)
        Flat(b, C.tab, C.soft)
        b.text = Font(b, "GameFontNormal", 12, C.muted)
        b.text:SetPoint("CENTER")
        b.text:SetJustifyH("CENTER")
        b.text:SetText(def.label)
        b.key = def.key
        b:SetScript("OnClick", function(self)
            if not ns:FindPhase(self.key) then return end
            ns:SetPhase(self.key)
            UI:Refresh(true)
        end)
        b:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
            GameTooltip:SetText(def.label)
            local phase = ns:FindPhase(self.key)
            if phase then
                if phase.source then GameTooltip:AddLine(phase.source, 0.8, 0.8, 0.8) end
                if def.desc then GameTooltip:AddLine(def.desc, 1, 1, 1, true) end
            else
                GameTooltip:AddLine(ns:GetSource().name .. " has no " .. ns.spec.name .. " list for this phase yet.", 1, 0.5, 0.4, true)
            end
            GameTooltip:Show()
        end)
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
        self.phaseBtns[i] = b
        prevBtn = b
    end

    -- Section rail (left) ---------------------------------------------------
    local rail = CreateFrame("Frame", nil, f, "BackdropTemplate")
    rail:SetPoint("TOPLEFT", f, "TOPLEFT", 12, -64)
    rail:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 12, 34)
    rail:SetWidth(RAIL_W)
    Flat(rail, C.panel, C.soft)
    self.sections = {}
    local y, prevSoon = 4, false
    for i, def in ipairs(SECTIONS) do
        if def.soon and not prevSoon and i > 1 then
            -- thin divider between the working sections and the coming-soon ones
            local line = rail:CreateTexture(nil, "ARTWORK")
            line:SetHeight(1)
            line:SetPoint("TOPLEFT", rail, "TOPLEFT", 10, -(y + 4))
            line:SetPoint("TOPRIGHT", rail, "TOPRIGHT", -10, -(y + 4))
            line:SetColorTexture(C.border[1], C.border[2], C.border[3], 0.4)
            y = y + 9
        end
        prevSoon = def.soon and true or false
        local b = SectionButton(rail, def)
        b:SetPoint("TOP", rail, "TOP", 0, -y)
        self.sections[i] = b
        y = y + SECTION_H + 2
    end

    -- Gear section: sub-tabs, toggle, nav list and content all live in one pane
    local gear = CreateFrame("Frame", nil, f)
    gear:SetAllPoints(f)
    self.gearPane = gear

    -- Tabs ----------------------------------------------------------------
    self.tabs = {}
    for i, def in ipairs(TABS) do
        local b = TabButton(gear, def)
        b:SetPoint("TOPLEFT", f, "TOPLEFT", LEFT + (i - 1) * 130, -64)
        self.tabs[i] = b
    end

    -- "Top picks only" toggle (activity tab)
    local toggle = CreateFrame("Button", nil, gear)
    toggle:SetSize(170, 22)
    toggle:SetPoint("TOPRIGHT", f, "TOPRIGHT", -14, -66)
    local box = CreateFrame("Frame", nil, toggle, "BackdropTemplate")
    box:SetSize(16, 16)
    box:SetPoint("RIGHT", 0, 0)
    Flat(box, C.tab, C.border)
    toggle.check = box:CreateTexture(nil, "OVERLAY")
    toggle.check:SetSize(22, 22)
    toggle.check:SetPoint("CENTER", 1, 1)
    toggle.check:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
    toggle.text = Font(toggle, "GameFontHighlightSmall", 12, C.text)
    toggle.text:SetPoint("RIGHT", box, "LEFT", -6, 0)
    toggle.text:SetJustifyH("RIGHT")
    toggle.text:SetText("Only BiS & set items")
    toggle:SetScript("OnClick", function()
        ns.db.topOnly = not ns.db.topOnly
        UI:Refresh(true)
    end)
    toggle:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
        GameTooltip:SetText("Only BiS & set items")
        GameTooltip:AddLine("Hide lower-ranked items and keep only BiS ranks (BiS, Offensive BiS, Affordable BiS) and items used in one of the guide's gear sets.", 1, 1, 1, true)
        GameTooltip:Show()
    end)
    toggle:SetScript("OnLeave", function() GameTooltip:Hide() end)
    self.toggle = toggle

    -- Gear list: nav + content ------------------------------------------------
    self.gear = ListPane(gear, f, -96)

    -- List sections (Consumables, Enchants) ------------------------------------
    self.lists = {}
    for kind in pairs(LIST_KINDS) do
        local holder = CreateFrame("Frame", nil, f)
        holder:SetAllPoints(f)
        holder:Hide()
        local ls = { frame = holder, p = ListPane(holder, f, -64) }
        self.lists[kind] = ls

        -- shown instead of the list while the spec has no list of this kind yet
        local none = CreateFrame("Frame", nil, holder, "BackdropTemplate")
        none:SetPoint("TOPLEFT", f, "TOPLEFT", LEFT, -64)
        none:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -12, 34)
        Flat(none, C.panel, C.soft)
        none:Hide()
        ls.none = none
        local cb = CreateFrame("Frame", nil, none, "BackdropTemplate")
        cb:SetSize(54, 54)
        cb:SetPoint("CENTER", 0, 60)
        cb:SetBackdrop({ edgeFile = WHITE, edgeSize = 1 })
        cb:SetBackdropBorderColor(C.border[1], C.border[2], C.border[3], 1)
        local ci = cb:CreateTexture(nil, "ARTWORK")
        ci:SetPoint("TOPLEFT", 1, -1)
        ci:SetPoint("BOTTOMRIGHT", -1, 1)
        ci:SetTexCoord(0.07, 0.93, 0.07, 0.93)
        ci:SetTexture(SECTION_BY_KEY[kind].icon)
        local ct = Font(none, "GameFontNormalLarge", 18, C.title)
        ct:SetPoint("TOP", cb, "BOTTOM", 0, -12)
        ct:SetJustifyH("CENTER")
        ct:SetText(SECTION_BY_KEY[kind].label)
        ls.noneText = Font(none, "GameFontHighlight", 13, C.muted)
        ls.noneText:SetPoint("TOP", ct, "BOTTOM", 0, -10)
        ls.noneText:SetWidth(420)
        ls.noneText:SetJustifyH("CENTER")
        ls.noneText:SetSpacing(3)
    end

    -- Footer ------------------------------------------------------------------
    self.footLeft = Font(f, "GameFontHighlightSmall", 11, C.dim)
    self.footLeft:SetPoint("BOTTOMLEFT", 16, 13)
    self.footRight = Font(f, "GameFontHighlightSmall", 11, C.dim)
    self.footRight:SetPoint("BOTTOMRIGHT", -16, 13)
    self.footRight:SetJustifyH("RIGHT")

    -- Live updates only while the window is open
    local ev = CreateFrame("Frame")
    ev:SetScript("OnEvent", function() UI:QueueRefresh() end)
    -- the character's stats: only the Stats section shows them
    local statEv = CreateFrame("Frame")
    statEv:SetScript("OnEvent", function() if ns.db.section == "stats" then UI:QueueRefresh() end end)
    f:SetScript("OnShow", function()
        ev:RegisterEvent("GET_ITEM_INFO_RECEIVED")
        ev:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
        ev:RegisterEvent("BAG_UPDATE_DELAYED")
        for _, e in ipairs({ "CHARACTER_POINTS_CHANGED", "PLAYER_TALENT_UPDATE" }) do pcall(ev.RegisterEvent, ev, e) end
        for _, e in ipairs({ "UNIT_STATS", "UNIT_ATTACK_POWER", "UNIT_RESISTANCES", "UNIT_AURA" }) do
            if statEv.RegisterUnitEvent then pcall(statEv.RegisterUnitEvent, statEv, e, "player")
            else pcall(statEv.RegisterEvent, statEv, e) end
        end
        for _, e in ipairs({ "COMBAT_RATING_UPDATE", "SKILL_LINES_CHANGED" }) do pcall(statEv.RegisterEvent, statEv, e) end
        UI:PreloadItems()
        UI:Refresh(true)
    end)
    f:SetScript("OnHide", function()
        ev:UnregisterAllEvents()
        statEv:UnregisterAllEvents()
        if UI.menu then UI.menu:Hide() end
    end)
    f:SetScript("OnMouseDown", function()
        if UI.menu then UI.menu:Hide() end
    end)
end

-- Menu entries: { icon, crop, text, on (selected), off (unavailable), pick = function }
function UI:MenuEntries(kind)
    local out = {}
    if kind == "spec" then
        for _, spec in ipairs(ns.specs) do
            tinsert(out, { icon = spec.icon, crop = true, text = spec.name, on = spec == ns.spec,
                pick = function() ns:SetSpec(spec.key) end })
        end
    else
        -- in a list section (Consumables, Enchants) the sources are judged by that section's lists
        local kind = UI.lists and UI.lists[ns.db.section] and ns.db.section
        local shown = ns:GetSource()
        if kind then
            local list = ns:GetList(kind)
            shown = list and ns.SOURCE_BY_KEY[list.source] or nil
        end
        for _, src in ipairs(ns.SOURCES) do
            local has
            if kind then
                has = ns.spec.lists and ns.spec.lists[kind] and ns.spec.lists[kind][src.key] ~= nil
            else
                has = ns.spec.guides[src.key] ~= nil
            end
            tinsert(out, { icon = src.logo, text = src.name .. (has and "" or Color(C.dim, "  (no guide)")),
                on = src == shown, off = not has, pick = function() ns:SetSource(src.key) end })
        end
    end
    return out
end

-- One small drop-down, shared by the spec and source pickers.
function UI:ToggleMenu(kind, anchor)
    local m = self.menu
    if not m then
        m = CreateFrame("Frame", nil, self.frame, "BackdropTemplate")
        Backdrop(m, C.bg, C.border, 12)
        m:SetFrameStrata("DIALOG")
        m:EnableMouse(true)
        m.buttons = {}
        m:Hide()
        self.menu = m
    end
    if m:IsShown() and m.kind == kind then m:Hide() return end
    m.kind = kind

    local BTN_H, MENU_W = 30, 214
    local entries = self:MenuEntries(kind)
    for i, e in ipairs(entries) do
        local b = m.buttons[i]
        if not b then
            b = CreateFrame("Button", nil, m)
            b:SetSize(MENU_W - 12, BTN_H - 2)
            b.bg = b:CreateTexture(nil, "BACKGROUND")
            b.bg:SetAllPoints()
            b.bg:SetColorTexture(C.sel[1], C.sel[2], C.sel[3], C.sel[4])
            local hl = b:CreateTexture(nil, "HIGHLIGHT")
            hl:SetAllPoints()
            hl:SetColorTexture(1, 0.85, 0.5, 0.10)
            b.icon = b:CreateTexture(nil, "ARTWORK")
            b.icon:SetSize(22, 22)
            b.icon:SetPoint("LEFT", 5, 0)
            b.text = Font(b, "GameFontNormal", 13, C.text)
            b.text:SetPoint("LEFT", b.icon, "RIGHT", 8, 0)
            m.buttons[i] = b
        end
        b:SetPoint("TOPLEFT", m, "TOPLEFT", 6, -6 - (i - 1) * BTN_H)
        b.icon:SetTexture(e.icon)
        if e.crop then b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93) else b.icon:SetTexCoord(0, 1, 0, 1) end
        b.icon:SetDesaturated(e.off and true or false)
        b.text:SetText(e.text)
        b.bg:SetShown(e.on and true or false)
        local c = e.on and C.title or (e.off and C.dim or C.text)
        b.text:SetTextColor(c[1], c[2], c[3])
        b:SetScript("OnClick", function()
            if e.off then return end
            e.pick()
            m:Hide()
            UI:Refresh(true)
        end)
        b:Show()
    end
    for i = #entries + 1, #m.buttons do m.buttons[i]:Hide() end
    m:SetSize(MENU_W, 12 + #entries * BTN_H - 2)
    m:ClearAllPoints()
    m:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", -4, -6)
    m:Show()
end

function UI:PreloadItems()
    for id in pairs(ns.ITEMS) do
        if not ns.GetItemInfo(id) then ns.RequestItem(id) end
    end
end

function UI:QueueRefresh()
    if self.pending then return end
    self.pending = true
    C_Timer.After(0.25, function()
        self.pending = false
        self:Refresh(false)
    end)
end

---------------------------------------------------------------------------
-- Navigation contents per tab
---------------------------------------------------------------------------
local function EquippedRankBadge(slot, idx)
    local best
    for _, id in ipairs(ns.EquippedIn(slot)) do
        for _, rec in ipairs(idx.byItem[id] or {}) do
            if rec.slot == slot and (not best or ns.RankOrder(rec.rank) < ns.RankOrder(best.rank)) then best = rec end
        end
    end
    local later
    if not best then
        -- nothing worn is on this phase's list: maybe it is on a later phase's ("P1 BiS")
        for _, id in ipairs(ns.EquippedIn(slot)) do
            local rec, p = ns:LaterPhaseRec(id, slot)
            if rec and (not best or ns.RankOrder(rec.rank) < ns.RankOrder(best.rank)) then best, later = rec, p end
        end
    end
    if not best then return Color(C.dim, "-"), false end
    local r, g, b = ns.RankColor(best.rank)
    local text = "|c" .. ns.Hex(r, g, b) .. ns.RankLabel(best) .. "|r"
    if later then text = Color(C.dim, ns.PhaseShort(later)) .. " " .. text end
    return text, ns.IsTop(best)
end

local function SetEquippedCount(set, idx)
    local have, total = 0, 0
    for _, v in pairs(set.items) do
        local list = type(v) == "table" and v or { v }
        for _, id in ipairs(list) do
            id = idx.swap[id] or id -- faction twin
            total = total + 1
            if ns.IsEquippedItem and ns.IsEquippedItem(id) then have = have + 1 end
        end
    end
    return have, total
end

function UI:NavEntries()
    local idx, tab, out = ns:GetIndex(), ns.db.tab, {}
    if tab == "slot" then
        for _, slot in ipairs(ns.SLOT_ORDER) do
            if #(idx.bySlot[slot] or {}) > 0 then
                local badge, top = EquippedRankBadge(slot, idx)
                tinsert(out, { key = slot, label = ns.SlotLabel(slot), icon = ns.SlotIcon(slot), badge = badge, star = top })
            end
        end
    elseif tab == "act" then
        local here = {}
        for _, a in ipairs(ns:CurrentInstanceActivities()) do here[a] = true end
        for _, group in ipairs(ns:GetActivityGroups()) do
            tinsert(out, { header = group.label })
            for _, act in ipairs(group.acts) do
                local list = idx.byAct[act]
                local tops = 0
                for _, rec in ipairs(list) do if ns.IsTop(rec) then tops = tops + 1 end end
                tinsert(out, {
                    key = act, label = here[act] and ("|cff60ff60" .. act .. "|r") or act,
                    icon = ns.GetItemIcon(list[1].id) or QUESTION,
                    badge = tostring(#list), star = tops > 0,
                })
            end
        end
    else
        for _, set in ipairs(ns:GetPhase().sets or {}) do
            local have, total = SetEquippedCount(set, idx)
            tinsert(out, { key = set.key, label = Color(set.color, set.name), icon = set.icon,
                badge = have .. "/" .. total, star = have == total })
        end
    end
    return out
end

function UI:SelectedKey()
    local tab = ns.db.tab
    if tab == "slot" then return ns.db.slot elseif tab == "act" then return ns.db.act else return ns.db.set end
end

function UI:Select(key)
    local tab = ns.db.tab
    if tab == "slot" then ns.db.slot = key elseif tab == "act" then ns.db.act = key else ns.db.set = key end
end

-- p = a ListPane; entries = { { key, label, icon, badge, star } or { header = "..." } }
function UI:BuildNav(p, entries, selected, onPick)
    local child = p.navScroll.child
    local y, n = 0, 0
    for _, e in ipairs(entries) do
        n = n + 1
        local b = p.navButtons[n]
        if not b then
            b = NavButton(child, p.navScroll)
            p.navButtons[n] = b
        end
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -y)
        b:SetWidth(NAV_W - 10)
        if e.header then
            if n > 1 then y = y + 6 end
            b:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -y)
            b.icon:Hide()
            b.star:Hide()
            b.badge:SetText("")
            b.text:SetText(string.upper(e.header))
            b.text:SetTextColor(C.title[1], C.title[2], C.title[3])
            b.text:ClearAllPoints()
            b.text:SetPoint("LEFT", 6, -2)
            b.text:SetPoint("RIGHT", -6, -2)
            b.bg:Hide()
            b.bar:Hide()
            b.hl:Hide()
            b:EnableMouse(false)
            b.onClick = nil
        else
            b.icon:Show()
            b.icon:SetTexture(e.icon or QUESTION)
            b.text:ClearAllPoints()
            b.text:SetPoint("LEFT", b.icon, "RIGHT", 7, 0)
            b.text:SetPoint("RIGHT", b.star, "LEFT", -4, 0)
            b.text:SetText(e.label)
            b.text:SetTextColor(C.text[1], C.text[2], C.text[3])
            b.badge:SetText(e.badge or "")
            b.star:SetShown(e.star and true or false)
            local isSel = e.key == selected
            b.bg:SetShown(isSel)
            b.bar:SetShown(isSel)
            b.hl:Show()
            b:EnableMouse(true)
            b.key = e.key
            b.onClick = function(self)
                onPick(self.key)
                UI:Refresh(true)
            end
        end
        b:Show()
        y = y + NAV_H + 1
    end
    for i = n + 1, #p.navButtons do p.navButtons[i]:Hide() end
    child:SetHeight(max(y, 1))
end

-- First selectable key of a nav list, and whether `sel` is one of its keys.
local function NavCheck(entries, sel)
    local first, valid
    for _, e in ipairs(entries) do
        if e.key then
            first = first or e.key
            if e.key == sel then valid = true end
        end
    end
    return first, valid
end
UI.NavCheck = NavCheck

---------------------------------------------------------------------------
-- Content panel
---------------------------------------------------------------------------
function UI:SetHeader(p, icon, title, sub, info)
    p.cIcon:SetTexture(icon or QUESTION)
    p.cTitle:SetText(title or "")
    p.cSub:SetText(sub or "")
    p.cInfo:SetText(info or "")
    local infoH = (info and info ~= "") and (p.cInfo:GetStringHeight() + 10) or 0
    local top = 10 + 42 + infoH + 8
    p.divider:ClearAllPoints()
    p.divider:SetPoint("TOPLEFT", p.content, "TOPLEFT", 10, -top)
    p.divider:SetPoint("TOPRIGHT", p.content, "TOPRIGHT", -10, -top)
    p.rowScroll:ClearAllPoints()
    p.rowScroll:SetPoint("TOPLEFT", p.content, "TOPLEFT", 8, -(top + 8))
    p.rowScroll:SetPoint("BOTTOMRIGHT", p.content, "BOTTOMRIGHT", -8, 8)
end

local HEAD_H = 22

-- list = records and { head = "sub-heading" } entries; fill(row, rec) paints one item row.
function UI:SetRows(p, list, fill, emptyText)
    local child = p.rowScroll.child
    local y, nr, nh, items = 0, 0, 0, 0
    for _, rec in ipairs(list) do
        if rec.head then
            nh = nh + 1
            local h = p.heads[nh]
            if not h then
                h = Font(child, "GameFontNormal", 12, C.title)
                h:SetWidth(ROWS_W - 8)
                h:SetWordWrap(false)
                h.line = child:CreateTexture(nil, "ARTWORK")
                h.line:SetHeight(1)
                h.line:SetColorTexture(C.border[1], C.border[2], C.border[3], 0.35)
                p.heads[nh] = h
            end
            if y > 0 then y = y + 4 end
            h:ClearAllPoints()
            h:SetPoint("TOPLEFT", child, "TOPLEFT", 4, -(y + 4))
            h:SetText(rec.head)
            h.line:ClearAllPoints()
            h.line:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -(y + HEAD_H - 3))
            h.line:SetPoint("TOPRIGHT", child, "TOPLEFT", ROWS_W, -(y + HEAD_H - 3))
            h:Show()
            h.line:Show()
            y = y + HEAD_H
        else
            nr = nr + 1
            items = items + 1
            local r = p.rows[nr]
            if not r then
                r = ItemRow(child, p.rowScroll)
                p.rows[nr] = r
            end
            r:ClearAllPoints()
            r:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -y)
            fill(r, rec)
            y = y + ROW_H + ROW_GAP
        end
    end
    for i = nr + 1, #p.rows do p.rows[i]:Hide() end
    for i = nh + 1, #p.heads do p.heads[i]:Hide() p.heads[i].line:Hide() end
    child:SetHeight(max(y, 1))
    if items == 0 and emptyText then
        p.empty:ClearAllPoints()
        p.empty:SetPoint("TOP", p.rowScroll, "TOP", 0, -40)
        p.empty:SetText(emptyText)
        p.empty:Show()
    else
        p.empty:Hide()
    end
end

-- Gear rows: lineFn(rec) -> source line; rightFn(rec) -> lower-right text, tooltip enchant (both optional)
local function SetChips(rec) return ns.SetNames(rec, true) end

function UI:SetGearRows(list, lineFn, rightFn, emptyText)
    self:SetRows(self.gear, list, function(r, rec)
        local right, enchant
        if rightFn then right, enchant = rightFn(rec) end
        FillRow(r, rec, lineFn(rec), right, enchant)
    end, emptyText)
end

local function EnchantLine(phase, slot)
    local list = phase.enchants and phase.enchants[slot]
    if not list then return nil end
    local parts = {}
    for _, e in ipairs(list) do tinsert(parts, Color(C.muted, e[1] .. ":") .. " " .. e[2]) end
    return Color(C.title, "Enchant  ") .. table.concat(parts, "   ")
end

function UI:ShowSlot(slot, phase, idx)
    local list = idx.bySlot[slot] or {}
    local wearing = {}
    for _, inv in ipairs(ns.SLOTS[slot].inv) do
        local id = GetInventoryItemID("player", inv)
        if id then
            local link = GetInventoryItemLink("player", inv) or ("item " .. id)
            local rank
            for _, rec in ipairs(idx.byItem[id] or {}) do if rec.slot == slot then rank = rec end end
            local later
            if not rank then rank, later = ns:LaterPhaseRec(id, slot) end
            if rank then
                local r, g, b = ns.RankColor(rank.rank)
                local prefix = later and (later.name .. ": ") or ""
                tinsert(wearing, link .. " |c" .. ns.Hex(r, g, b) .. "(" .. prefix .. ns.RankLabel(rank) .. ")|r")
            else
                tinsert(wearing, link .. Color(C.dim, " (not on the list)"))
            end
        end
    end

    local lines = {}
    tinsert(lines, Color(C.title, "Wearing  ") .. (#wearing > 0 and table.concat(wearing, ",  ") or Color(C.dim, "nothing")))
    local ench = EnchantLine(phase, slot)
    if ench then tinsert(lines, ench) end
    if phase.tips and phase.tips[slot] then tinsert(lines, Color(C.muted, phase.tips[slot])) end

    local label = ns.SlotLabel(slot)
    self:SetHeader(self.gear, ns.SlotIcon(slot), label, #list .. " options, best first", table.concat(lines, "\n"))
    self:SetGearRows(list, function(rec) return ns.SourceText(rec.src) end, SetChips)
end

function UI:ShowActivity(act, phase, idx)
    local all = idx.byAct[act] or {}
    local list, tops = {}, 0
    for _, rec in ipairs(all) do
        local top = ns.IsTop(rec)
        if top then tops = tops + 1 end
        if top or not ns.db.topOnly then tinsert(list, rec) end
    end
    local meta = ns.ACTIVITIES[act] or {}
    local sub = meta.level and ("Level " .. meta.level .. "  -  " .. (meta.where or "")) or (meta.where or "")

    local here = false
    for _, a in ipairs(ns:CurrentInstanceActivities()) do if a == act then here = true end end

    local info = format("%s item(s) for your gear list here, %s of them %s.",
        Color(C.title, tostring(#all)), Color(C.title, tostring(tops)),
        Color({ 1, 0.5, 0 }, "BiS or used in a gear set"))
    if here then info = info .. "  " .. Color({ 0.4, 1, 0.4 }, "You are here.") end

    self:SetHeader(self.gear, all[1] and ns.GetItemIcon(all[1].id) or QUESTION, act, sub, info)
    self:SetGearRows(list, function(rec)
        local s = Color(C.text, ns.SlotLabel(rec.slot)) .. "  -  " .. ns.SourceShort(rec.src)
        if rec.side then s = s .. Color({ 1, 0.45, 0.45 }, "  (" .. rec.side .. ")") end
        return s
    end, SetChips, "Nothing top-tier here. Untick \"Only BiS & set items\" to see the rest.")
end

function UI:ShowSet(key, phase, idx)
    local set
    for _, s in ipairs(phase.sets or {}) do if s.key == key then set = s end end
    if not set then return end
    local list = {}
    for _, slot in ipairs(ns.SLOT_ORDER) do
        local v = set.items[slot]
        if v then
            for _, rawId in ipairs(type(v) == "table" and v or { v }) do
                local id = idx.swap[rawId] or rawId
                local rec
                for _, r in ipairs(idx.byItem[id] or {}) do if r.slot == slot then rec = r end end
                if not rec then
                    -- set item the guide doesn't list per slot: show it anyway, straight from the catalog
                    local it = ns.ITEMS[id] or {}
                    rec = { id = id, rank = "set", slot = slot, slotIndex = ns.SLOTS[slot].index, pos = 0,
                        name = it.name or ("item:" .. id), src = it.src, side = it.side, note = it.note }
                end
                tinsert(list, rec)
            end
        end
    end
    local have, total = SetEquippedCount(set, idx)
    local info = set.desc .. "\n"
    if phase.caps then info = info .. Color(C.muted, phase.caps) .. "\n" end
    info = info .. Color(C.title, "Wearing ") .. have .. " / " .. total .. " pieces of this set."
    self:SetHeader(self.gear, set.icon, Color(set.color, set.name) .. Color(C.title, " set"), phase.name .. " - " .. phase.sub, info)
    local ench = set.enchants or {}
    self:SetGearRows(list, function(rec)
        return Color(C.text, ns.SlotLabel(rec.slot)) .. "  -  " .. ns.SourceText(rec.src)
    end, function(rec)
        local e = ench[rec.slot]
        if e then return Color({ 0.6, 0.85, 1 }, e), e end
    end)
end

---------------------------------------------------------------------------
-- List sections (Consumables, Enchants): groups of categories, rows of items or enchanting spells
---------------------------------------------------------------------------
local CHECKLIST_ICON = "Interface\\Icons\\INV_Misc_Note_01"

-- Records of one category (built once): data entry -> { id, isSpell, name, tier, type, note, effect, level, label, cat }
local function CatRecs(cat, group)
    if cat._recs then return cat._recs end
    local out = {}
    for _, e in ipairs(cat.items) do
        tinsert(out, { id = e[1], name = e[2], tier = e[3], isSpell = e.spell, type = e.type, note = e.note,
            effect = e.effect, level = e.level, label = e.label, cat = cat, group = group })
    end
    cat._recs = out
    return out
end

local function RecIcon(rec)
    if rec.isSpell then return ns.GetSpellIcon(rec.id) or QUESTION end
    local _, _, _, _, _, _, _, _, _, icon = ns.GetItemInfo(rec.id)
    return icon or ns.GetItemIcon(rec.id) or QUESTION
end

-- name, r, g, b
local function RecName(rec)
    if rec.isSpell then
        local r, g, b = ns.QualityColor(1)
        return ns.GetSpellName(rec.id) or rec.name, r, g, b
    end
    local name, _, quality = ns.GetItemInfo(rec.id)
    if not name then ns.RequestItem(rec.id) end
    local r, g, b = ns.QualityColor(quality)
    return name or rec.name, r, g, b
end

-- The entry of an enchant slot's list that is the enchant you wear, judged by the tooltip text the game shows
-- for it ("Crusader", "+5 Agility") against the entry's name ("Enchant Weapon - Crusader") or effect ("+5 Agility").
local function EnchantKey(s)
    s = s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("%s*%b()", "")
    return (s:lower():gsub("^%s+", ""):gsub("%s+$", ""))
end
local function EnchantMatch(recs, enchantName)
    local want = EnchantKey(enchantName)
    if want == "" then return nil end
    for _, rec in ipairs(recs) do
        local name = EnchantKey(rec.name or "")
        if name == want or name:sub(-(#want + 2)) == "- " .. want
            or (rec.effect and EnchantKey(rec.effect) == want) then
            return rec
        end
    end
end

-- The player's raid checklist: every starred consumable of the list (each item once), by category.
-- have = how many of them are in your bags.
local function ChecklistRecs(list)
    local rows, seen, have, total = {}, {}, 0, 0
    for _, group in ipairs(list.groups) do
        for _, cat in ipairs(group.cats) do
            local headDone = false
            for _, rec in ipairs(CatRecs(cat, group)) do
                if not rec.isSpell and not seen[rec.id] and ns:IsChecklisted(list, rec.id) then
                    seen[rec.id] = true
                    if not headDone then
                        tinsert(rows, { head = cat.label .. "  " .. Color(C.dim, group.label .. (cat.limit and ("  -  " .. cat.limit) or "")) })
                        headDone = true
                    end
                    tinsert(rows, rec)
                    total = total + 1
                    if ns.ItemCounts(rec.id) > 0 then have = have + 1 end
                end
            end
        end
    end
    return rows, have, total
end

-- Only add our own key: never reassign the StaticPopupDialogs global itself.
-- Doing so taints it, and Escape (ToggleGameMenu -> StaticPopup_EscapePressed)
-- then gets blocked from calling the protected SpellStopCasting().
_G.StaticPopupDialogs.CODEXOFBATTLE_RESET_CHECKLIST = {
    text = "Reset your Raid Checklist to the guide's highly important picks?",
    button1 = _G.YES or "Yes",
    button2 = _G.NO or "No",
    OnAccept = function()
        ns:ResetChecklist(ns.spec)
        UI:Refresh(false)
    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

function UI:ToggleChecklist(rec)
    local list = ns:GetList("consumables")
    if not list or not rec then return end
    ns:SetChecklisted(list, rec.id, not ns:IsChecklisted(list, rec.id))
    self:Refresh(false)
end

local STAR = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_1"

-- Star in the lower-right corner of a consumable row: on / off the raid checklist.
local function StarButton(r)
    local b = CreateFrame("Button", nil, r)
    b:SetSize(18, 18)
    b:SetPoint("BOTTOMRIGHT", -7, 4)
    b.tex = b:CreateTexture(nil, "ARTWORK")
    b.tex:SetAllPoints()
    b.tex:SetTexture(STAR)
    local hl = b:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetTexture(STAR)
    hl:SetBlendMode("ADD")
    hl:SetAlpha(0.5)
    b:SetScript("OnClick", function() UI:ToggleChecklist(r.rec) end)
    b:SetScript("OnEnter", function(self)
        local on = r.list and r.rec and ns:IsChecklisted(r.list, r.rec.id)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(on and "On your Raid Checklist" or "Not on your Raid Checklist")
        GameTooltip:AddLine(on and "Click to remove it." or "Click to add it.", 1, 1, 1)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    r.starBtn = b
    return b
end

local function ListTooltip(row)
    local rec = row.rec
    if not rec then return end
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    if rec.isSpell then
        if GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(rec.id) else GameTooltip:SetHyperlink("spell:" .. rec.id) end
    elseif GameTooltip.SetItemByID then
        GameTooltip:SetItemByID(rec.id)
    else
        GameTooltip:SetHyperlink("item:" .. rec.id)
    end
    local r, g, b = ns.ConsTierColor(rec.tier)
    GameTooltip:AddLine(" ")
    GameTooltip:AddDoubleLine(ns.spec.name .. " - " .. rec.cat.label, ns.ConsTierLabel(rec), 1, 0.8, 0.33, r, g, b)
    if rec.type then GameTooltip:AddLine(rec.type, 0.8, 0.8, 0.8, true) end
    if rec.effect then GameTooltip:AddLine(rec.effect, 1, 1, 1, true) end
    if rec.note then GameTooltip:AddLine(rec.note, 0.8, 0.8, 0.8, true) end
    if rec.cat.limit then GameTooltip:AddLine(rec.cat.limit, 0.6, 0.85, 1) end
    if not rec.isSpell then
        local bags, bank = ns.ItemCounts(rec.id)
        GameTooltip:AddLine(format("You have %d in your bags, %d in the bank.", bags, bank), 1, 1, 1)
    end
    GameTooltip:AddLine("Shift-click: link in chat", 0.5, 0.5, 0.5)
    GameTooltip:Show()
end

-- list = the consumables list when the row gets a checklist star (nil for enchants).
local function FillListRow(r, rec, showType, list)
    r.rec = rec
    r.list = list
    r.enchant = nil
    local name, qr, qg, qb = RecName(rec)
    r.icon:SetTexture(RecIcon(rec))
    r.iconFrame:SetBackdropBorderColor(qr, qg, qb, 0.9)
    r.name:SetText(name)
    r.name:SetTextColor(qr, qg, qb)

    local parts = {}
    if showType and rec.type then tinsert(parts, Color(C.text, rec.type)) end
    if rec.effect then tinsert(parts, rec.effect) end
    if rec.note then tinsert(parts, Color(C.dim, rec.note)) end
    r.src:SetText(table.concat(parts, "  -  "))

    if list and not rec.isSpell then
        local b = r.starBtn or StarButton(r)
        local on = ns:IsChecklisted(list, rec.id)
        b.tex:SetDesaturated(not on)
        b.tex:SetAlpha(on and 1 or 0.3)
        b:Show()
        r.sets:SetText("      ") -- keeps the second line clear of the star
    else
        if r.starBtn then r.starBtn:Hide() end
        r.sets:SetText("")
    end

    local cr, cg, cb = ns.ConsTierColor(rec.tier)
    r.rankText:SetText(ns.ConsTierLabel(rec))
    r.rankText:SetTextColor(cr, cg, cb)
    r.rank:SetWidth(r.rankText:GetStringWidth() + 14)
    r.rank:SetBackdropColor(cr * 0.22, cg * 0.22, cb * 0.22, 0.9)
    r.rank:SetBackdropBorderColor(cr, cg, cb, 0.75)

    local bags, bank = 0, 0
    if not rec.isSpell then bags, bank = ns.ItemCounts(rec.id) end
    local status = {}
    if bags > 0 then tinsert(status, "|cff40ff40" .. bags .. " in bags|r") end
    if bank > 0 then tinsert(status, "|cffb0a080" .. bank .. " in bank|r") end
    r.status:SetText(table.concat(status, "  "))
    r.check:SetShown(bags > 0)

    r.tooltipFn = ListTooltip
    r.isTop = rec.tier == "high" or rec.tier == "pick"
    local bg = r.isTop and C.rowTop or C.row
    r:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
    r:SetBackdropBorderColor(C.soft[1], C.soft[2], C.soft[3], 1)
    r:Show()
end

function UI:ListNavEntries(list)
    local out = {}
    if list.kind == "consumables" then
        local _, have, total = ChecklistRecs(list)
        tinsert(out, { header = "Your raid" })
        tinsert(out, { key = "checklist", label = "Raid Checklist", icon = CHECKLIST_ICON,
            badge = have .. "/" .. total, star = total > 0 and have == total })
    end
    for _, group in ipairs(list.groups) do
        tinsert(out, { header = group.label })
        for _, cat in ipairs(group.cats) do
            local recs = CatRecs(cat, group)
            local e = { key = cat.key, label = cat.label, icon = recs[1] and RecIcon(recs[1]) }
            if cat.gear then
                -- enchant slots: the slot icon, and whether what you wear there is enchanted
                e.icon = ns.SlotIcon(cat.gear)
                local link, enchanted = ns.SlotEnchant(cat.gear)
                if not link then e.badge = Color(C.dim, "-")
                elseif enchanted then e.star = true
                else e.badge = "|cffff6050none|r" end
            else
                local have = 0
                for _, rec in ipairs(recs) do
                    if not rec.isSpell then
                        local bags, bank = ns.ItemCounts(rec.id)
                        if bags + bank > 0 then have = have + 1 end
                    end
                end
                e.badge = have > 0 and ("|cff40ff40" .. have .. "|r") or ""
            end
            tinsert(out, e)
        end
    end
    return out
end

function UI:ShowList(kind, resetScroll)
    local ls, list = self.lists[kind], ns:GetList(kind)
    local p, dbKey, label = ls.p, LIST_KINDS[kind].db, string.lower(SECTION_BY_KEY[kind].label)
    local hasList = list ~= nil
    p.nav:SetShown(hasList)
    p.content:SetShown(hasList)
    ls.none:SetShown(not hasList)
    self.footRight:SetText("Shift-click: link  -  /codex help")

    if not hasList then
        local src = ns:GetSource()
        self.sourceIcon:SetTexture(src.logo)
        self.subtitle:SetText(ns.spec.name .. "  -  " .. label)
        self.footLeft:SetText("")
        ls.noneText:SetText("No " .. label .. " list for " .. Color(C.text, ns.spec.name) .. " in any source yet.")
        return
    end

    local src = ns.SOURCE_BY_KEY[list.source]
    self.sourceIcon:SetTexture(src.logo)
    self.subtitle:SetText(ns.spec.name .. "  -  " .. Color(src.color, src.name) .. " guide  -  " .. label)
    self.footLeft:SetText("Source: " .. (list.credit or src.name))
    if kind == "talents" then return self:ShowTalents(p, list, resetScroll) end
    if kind == "stats" then return self:ShowStats(p, list, resetScroll) end

    local entries = self:ListNavEntries(list)
    local first, valid = NavCheck(entries, ns.db[dbKey])
    if not valid then ns.db[dbKey] = first end
    self:BuildNav(p, entries, ns.db[dbKey], function(key) ns.db[dbKey] = key end)

    local sel = ns.db[dbKey]
    local starList = kind == "consumables" and list or nil
    p.action:Hide()
    if sel == "checklist" and starList then
        local rows, have, total = ChecklistRecs(list)
        local info = "Click the star on any consumable to add it here or take it off. It starts with the guide's "
            .. "highly important raid buffs.\n" .. Color(C.title, "In your bags: ") .. have .. " / " .. total
            .. " consumables on your checklist."
        self:SetHeader(p, CHECKLIST_ICON, "Raid Checklist", "What you bring to the raid", info)
        self:SetRows(p, rows, function(r, rec) FillListRow(r, rec, true, starList) end,
            "Your checklist is empty. Click the star on any consumable to add it.")
        p.action.text:SetText("Reset to guide picks")
        p.action.tip = "Put back the guide's highly important raid buffs and drop your own changes."
        p.action:SetScript("OnClick", function() _G.StaticPopup_Show("CODEXOFBATTLE_RESET_CHECKLIST") end)
        p.action:Show()
    end
    for _, group in ipairs(list.groups) do
        for _, cat in ipairs(group.cats) do
            if cat.key == sel then
                local recs, rows, lastType = CatRecs(cat, group), {}, nil
                for _, rec in ipairs(recs) do
                    if rec.type and rec.type ~= lastType then
                        tinsert(rows, { head = rec.type })
                        lastType = rec.type
                    end
                    tinsert(rows, rec)
                end
                local sub = group.label .. (cat.limit and ("  -  " .. cat.limit) or "")
                local info, icon = cat.info or group.note, recs[1] and RecIcon(recs[1])
                if cat.gear then
                    icon = ns.SlotIcon(cat.gear)
                    local link, enchanted = ns.SlotEnchant(cat.gear)
                    local wearing = Color(C.title, "Wearing  ")
                    if not link then
                        wearing = wearing .. Color(C.dim, "nothing")
                    elseif not enchanted then
                        wearing = wearing .. link .. "  |cffff6050not enchanted|r"
                    else
                        local name = ns.EnchantName(link)
                        wearing = wearing .. link .. "\n" .. Color(C.title, "Enchant  ")
                            .. "|cff40ff40" .. (name or "enchanted") .. "|r"
                        local match = name and EnchantMatch(recs, name)
                        if match then
                            wearing = wearing .. Color(C.muted, "  -  on this list: ")
                                .. Color({ ns.ConsTierColor(match.tier) }, (RecName(match)))
                                .. Color(C.muted, " (" .. ns.ConsTierLabel(match) .. ")")
                        end
                    end
                    info = wearing .. "\n" .. Color(C.muted, info or "")
                end
                self:SetHeader(p, icon, cat.label, sub, info)
                self:SetRows(p, rows, function(r, rec) FillListRow(r, rec, false, starList) end)
            end
        end
    end

    if resetScroll then
        p.rowScroll:SetVerticalScroll(0)
        p.rowScroll:UpdateBar()
    end
end

---------------------------------------------------------------------------
-- Talents section: builds in the nav; the three trees, the guide's notes and the talent order in the content
---------------------------------------------------------------------------
local NODE, PITCH_X, PITCH_Y, TREE_HEAD = 30, 44, 40, 26
local TREE_W = math.floor(ROWS_W / 3)
local TREE_H = TREE_HEAD + 7 * PITCH_Y + 2
local GREEN, RED = { 0.35, 0.95, 0.35 }, { 1, 0.38, 0.32 }

-- { 10, 11, 12, 20 } -> "10-12, 20"
local function LevelRanges(levels)
    if not levels or #levels == 0 then return nil end
    local parts, from, prev = {}, levels[1], levels[1]
    for i = 2, #levels + 1 do
        local lv = levels[i]
        if lv ~= prev + 1 then
            tinsert(parts, from == prev and tostring(from) or (from .. "-" .. prev))
            from = lv
        end
        prev = lv
    end
    return table.concat(parts, ", ")
end

local function TalentTooltip(n)
    local t, st = n.talent, UI.talentState
    if not t or not st then return end
    GameTooltip:SetOwner(n, "ANCHOR_RIGHT")
    local w = st.where[t.id]
    if w and GameTooltip.SetTalent then
        GameTooltip:SetTalent(w.tab, w.index)
    elseif GameTooltip.SetSpellByID then
        GameTooltip:SetSpellByID(t.id)
    end
    if GameTooltip:NumLines() == 0 then GameTooltip:SetText(t.name) end
    local build = st.build
    local want, have = build.ranks[t.id] or 0, st.ranks[t.id] or 0
    GameTooltip:AddLine(" ")
    if want > 0 then
        GameTooltip:AddDoubleLine(build.name .. " build", want .. " / " .. t.max, C.title[1], C.title[2], C.title[3],
            C.title[1], C.title[2], C.title[3])
        local lv = LevelRanges(build.levels[t.id])
        if lv then GameTooltip:AddLine("Talent order: level " .. lv, 0.8, 0.8, 0.8, true) end
    else
        GameTooltip:AddLine("Not part of the " .. build.name .. " build.", 0.6, 0.6, 0.6)
    end
    if st.known then
        local c = (want > 0 and have >= want and have > 0) and GREEN or (have > want and RED) or C.text
        GameTooltip:AddDoubleLine("You", have .. " / " .. t.max, 1, 1, 1, c[1], c[2], c[3])
    end
    GameTooltip:Show()
end

local function TalentNode(parent, scroll)
    local n = CreateFrame("Button", nil, parent, "BackdropTemplate")
    n:SetSize(NODE, NODE)
    n:SetBackdrop({ edgeFile = WHITE, edgeSize = 1 })
    n.icon = n:CreateTexture(nil, "ARTWORK")
    n.icon:SetPoint("TOPLEFT", 1, -1)
    n.icon:SetPoint("BOTTOMRIGHT", -1, 1)
    n.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    n.rank = Font(n, "GameFontNormalSmall", 10)
    n.rank:SetPoint("BOTTOMRIGHT", n, "BOTTOMRIGHT", 6, -5)
    n.rank:SetJustifyH("RIGHT")
    n.rankBg = n:CreateTexture(nil, "ARTWORK", nil, 7)
    n.rankBg:SetColorTexture(0, 0, 0, 0.85)
    n.rankBg:SetPoint("TOPLEFT", n.rank, "TOPLEFT", -2, 1)
    n.rankBg:SetPoint("BOTTOMRIGHT", n.rank, "BOTTOMRIGHT", 2, -1)
    n:SetScript("OnEnter", TalentTooltip)
    n:SetScript("OnLeave", function() GameTooltip:Hide() end)
    n:SetScript("OnMouseWheel", function(_, d) scroll:Wheel(d) end)
    return n
end

local function TreePanel(parent, scroll, tree)
    local f = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    f:SetSize(TREE_W - 6, TREE_H)
    Flat(f, C.row, C.soft)
    f.icon = f:CreateTexture(nil, "ARTWORK")
    f.icon:SetSize(16, 16)
    f.icon:SetPoint("TOPLEFT", 7, -6)
    f.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    f.icon:SetTexture(tree.icon)
    f.title = Font(f, "GameFontNormal", 12, C.title)
    f.title:SetPoint("LEFT", f.icon, "RIGHT", 6, 0)
    f.title:SetText(tree.name)
    f.pts = Font(f, "GameFontHighlightSmall", 11, C.muted)
    f.pts:SetPoint("TOPRIGHT", -8, -8)
    f.pts:SetJustifyH("RIGHT")
    f.nodes = {}
    local x0 = math.floor((TREE_W - 6 - (3 * PITCH_X + NODE)) / 2)
    for _, t in ipairs(tree.talents) do
        local n = TalentNode(f, scroll)
        n:SetPoint("TOPLEFT", f, "TOPLEFT", x0 + (t.col - 1) * PITCH_X, -(TREE_HEAD + (t.row - 1) * PITCH_Y))
        n.talent = t
        n.icon:SetTexture(t.icon)
        tinsert(f.nodes, n)
    end
    f:EnableMouseWheel(true)
    f:SetScript("OnMouseWheel", function(_, d) scroll:Wheel(d) end)
    return f
end

-- Heading with a thin line under it, inside a scroll child.
local function ContentHead(child)
    local h = Font(child, "GameFontNormal", 12, C.title)
    h:SetWidth(ROWS_W - 8)
    h.line = child:CreateTexture(nil, "ARTWORK")
    h.line:SetHeight(1)
    h.line:SetColorTexture(C.border[1], C.border[2], C.border[3], 0.35)
    function h:Place(y, text)
        self:ClearAllPoints()
        self:SetPoint("TOPLEFT", child, "TOPLEFT", 4, -(y + 4))
        self:SetText(text)
        self.line:ClearAllPoints()
        self.line:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -(y + HEAD_H - 3))
        self.line:SetPoint("TOPRIGHT", child, "TOPLEFT", ROWS_W, -(y + HEAD_H - 3))
        return y + HEAD_H + 4
    end
    return h
end

local function TalentWidgets(p)
    if p.tal then return p.tal end
    local child, scroll = p.rowScroll.child, p.rowScroll
    local T = { trees = {} }
    for i, tree in ipairs(ns.TALENT_TREES) do
        local tp = TreePanel(child, scroll, tree)
        tp:SetPoint("TOPLEFT", child, "TOPLEFT", (i - 1) * TREE_W, 0)
        T.trees[i] = tp
    end
    T.notesHead = ContentHead(child)
    T.notes = Font(child, "GameFontHighlight", 12, C.text)
    T.notes:SetWidth(ROWS_W - 8)
    T.notes:SetSpacing(4)
    T.orderHead = ContentHead(child)
    T.order = {}
    for i = 1, 2 do
        local o = Font(child, "GameFontHighlightSmall", 12, C.text)
        o:SetWidth(ROWS_W / 2 - 12)
        o:SetSpacing(3)
        T.order[i] = o
    end
    p.tal = T
    return T
end

-- Consecutive points into one talent: { id, from, to, rank (reached at `to`) }
local function OrderRuns(build)
    if build._runs then return build._runs end
    local runs, count = {}, {}
    for i, id in ipairs(build.order or {}) do
        local lv = i + 9
        count[id] = (count[id] or 0) + 1
        local last = runs[#runs]
        if last and last.id == id and last.to == lv - 1 then
            last.to, last.rank = lv, count[id]
        else
            tinsert(runs, { id = id, from = lv, to = lv, rank = count[id] })
        end
    end
    build._runs = runs
    return runs
end

function UI:ShowTalents(p, list, resetScroll)
    self.footRight:SetText("Hover a talent for details  -  /codex help")
    local ranks, psplit, where, known = ns.PlayerTalents()

    local entries = {}
    for _, g in ipairs(list.groups) do
        tinsert(entries, { header = g.label })
        for _, b in ipairs(g.builds) do
            local have, off = ns.TalentMatch(b, ranks)
            tinsert(entries, { key = b.key, label = b.name, icon = b.icon,
                badge = Color(C.dim, table.concat(b.split, "/")), star = known and have == b.total and off == 0 })
        end
    end
    local first, valid = NavCheck(entries, ns.db.talent)
    if not valid then ns.db.talent = first end
    self:BuildNav(p, entries, ns.db.talent, function(key) ns.db.talent = key end)

    local build
    for _, g in ipairs(list.groups) do
        for _, b in ipairs(g.builds) do if b.key == ns.db.talent then build = b end end
    end
    if not build then return end
    self.talentState = { build = build, ranks = ranks, where = where, known = known }

    -- header: summary, how close your talents are, the next point in the guide's order
    local have, off = ns.TalentMatch(build, ranks)
    local nextId, nextRank, nextLevel = ns.NextTalent(build, ranks)
    local info = { build.summary }
    if known then
        local s = Color(C.title, "Your talents  ") .. table.concat(psplit, "/") .. Color(C.muted, "   -   ")
        if have == build.total and off == 0 then
            s = s .. Color(GREEN, "exactly this build")
        else
            s = s .. Color(have > 0 and GREEN or C.text, have .. " / " .. build.total) .. " points match"
            if off > 0 then s = s .. Color(C.muted, ",  ") .. Color(RED, off .. " spent elsewhere") end
        end
        tinsert(info, s)
        if nextId and ns.TALENTS[nextId] then
            local t = ns.TALENTS[nextId]
            tinsert(info, Color(C.title, "Next point  ") .. t.name .. Color(C.muted, "  (rank " .. nextRank .. "/"
                .. t.max .. ", level " .. nextLevel .. " in the guide's order)"))
        end
    end
    self:SetHeader(p, build.icon, build.name,
        build.group.label .. " build  -  " .. table.concat(build.split, " / "), table.concat(info, "\n"))

    local T = TalentWidgets(p)
    -- trees
    for ti, tp in ipairs(T.trees) do
        local pts = build.split[ti]
        local txt = Color(pts > 0 and C.title or C.dim, tostring(pts))
        if known then txt = txt .. Color(C.dim, "  (you " .. psplit[ti] .. ")") end
        tp.pts:SetText(txt)
        for _, n in ipairs(tp.nodes) do
            local t = n.talent
            local want, got = build.ranks[t.id] or 0, ranks[t.id] or 0
            local c
            if want > 0 then
                c = (known and got >= want) and GREEN or C.title
                n.icon:SetDesaturated(false)
                n.icon:SetAlpha(1)
                n.rank:SetText(want .. "/" .. t.max)
            elseif known and got > 0 then
                c = RED
                n.icon:SetDesaturated(false)
                n.icon:SetAlpha(0.75)
                n.rank:SetText(got .. "/" .. t.max)
            end
            if c then
                n:SetBackdropBorderColor(c[1], c[2], c[3], 1)
                n.rank:SetTextColor(c[1], c[2], c[3])
                n.rank:Show()
                n.rankBg:Show()
            else
                n:SetBackdropBorderColor(C.soft[1], C.soft[2], C.soft[3], 1)
                n.icon:SetDesaturated(true)
                n.icon:SetAlpha(0.35)
                n.rank:Hide()
                n.rankBg:Hide()
            end
        end
    end

    -- in a nutshell
    local y = TREE_H + 10
    y = T.notesHead:Place(y, "In a nutshell")
    local lines = {}
    for _, note in ipairs(build.notes or {}) do tinsert(lines, Color(C.title, "- ") .. note) end
    if build.group.note then tinsert(lines, Color(C.muted, build.group.label .. ": " .. build.group.note)) end
    T.notes:ClearAllPoints()
    T.notes:SetPoint("TOPLEFT", p.rowScroll.child, "TOPLEFT", 4, -y)
    T.notes:SetText(table.concat(lines, "\n"))
    y = y + T.notes:GetStringHeight() + 14

    -- talent order, two columns; your progress in green, the next step highlighted (not every guide has one)
    local runs = OrderRuns(build)
    local hasOrder = #runs > 0
    T.orderHead:SetShown(hasOrder)
    T.orderHead.line:SetShown(hasOrder)
    for _, o in ipairs(T.order) do o:SetShown(hasOrder) end
    if hasOrder then y = T.orderHead:Place(y, "Talent order  " .. Color(C.dim, "(level: talent, rank reached)")) end
    local cols, half = { {}, {} }, math.ceil(#runs / 2)
    for i, r in ipairs(runs) do
        local t = ns.TALENTS[r.id]
        local lv = r.from == r.to and tostring(r.from) or (r.from .. "-" .. r.to)
        local done = known and (ranks[r.id] or 0) >= r.rank
        local isNext = known and nextLevel and nextLevel >= r.from and nextLevel <= r.to
        local nc = done and GREEN or (isNext and C.title or C.text)
        local line = Color(C.muted, lv .. "  ") .. Color(nc, (isNext and "> " or "") .. (t and t.name or "?"))
            .. Color(C.dim, "  " .. r.rank .. "/" .. (t and t.max or "?"))
        tinsert(cols[i <= half and 1 or 2], line)
    end
    local h = 0
    for i, o in ipairs(T.order) do
        o:ClearAllPoints()
        o:SetPoint("TOPLEFT", p.rowScroll.child, "TOPLEFT", 4 + (i - 1) * (ROWS_W / 2), -y)
        o:SetText(table.concat(cols[i], "\n"))
        h = max(h, o:GetStringHeight())
    end
    if hasOrder then y = y + h + 10 end
    p.rowScroll.child:SetHeight(y)
    p.empty:Hide()

    if resetScroll then
        p.rowScroll:SetVerticalScroll(0)
        p.rowScroll:UpdateBar()
    end
end

---------------------------------------------------------------------------
-- Stats section: the guide's stat priorities, caps and stat values in the nav; stat rows with your own values
---------------------------------------------------------------------------
local function StatIcon(key)
    local s = ns.STATS[key]
    return s and ("Interface\\Icons\\" .. s.icon) or QUESTION
end

-- "You 6.2% / 8%" (green once reached, red below), or just your value when there is no cap; "" if unreadable.
local function StatStatus(key, cap)
    local v = ns.PlayerStat(key)
    if not v then return "" end
    if cap then
        local c = ns.StatReached(v, cap) and GREEN or RED
        return Color(C.muted, "You ") .. Color(c, ns.FormatStat(key, v)) .. Color(C.dim, " / " .. ns.FormatStat(key, cap))
    end
    return Color(C.muted, "You ") .. Color(C.text, ns.FormatStat(key, v))
end

local function StatTooltip(row)
    local st = row.stat
    if not st then return end
    local s = ns.STATS[st.key]
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    GameTooltip:SetText(st.title, C.title[1], C.title[2], C.title[3], 1, true)
    if st.tip then GameTooltip:AddLine(st.tip, 0.8, 0.8, 0.8, true) end
    if st.about then GameTooltip:AddLine(st.about, 1, 1, 1, true) end
    local v = ns.PlayerStat(st.key)
    if s and v then
        GameTooltip:AddLine(" ")
        local c = C.text
        if st.cap then c = ns.StatReached(v, st.cap) and GREEN or RED end
        GameTooltip:AddDoubleLine("Your " .. s.name, ns.FormatStat(st.key, v) .. (st.cap and (" / "
            .. ns.FormatStat(st.key, st.cap)) or ""), 1, 1, 1, c[1], c[2], c[3])
    elseif s and s.read then
        GameTooltip:AddLine("Your " .. s.name .. ": not available in this client.", 0.6, 0.6, 0.6, true)
    end
    GameTooltip:Show()
end

-- rec = { key = stat, title, line, badge, status, cap, done, tip, about }
local function FillStatRow(r, rec)
    r.rec, r.list, r.enchant, r.stat = nil, nil, nil, rec
    r.icon:SetTexture(StatIcon(rec.key))
    r.iconFrame:SetBackdropBorderColor(C.border[1], C.border[2], C.border[3], 0.9)
    r.name:SetText(rec.title)
    r.name:SetTextColor(C.text[1], C.text[2], C.text[3])
    r.src:SetText(rec.line or "")
    if rec.badge then
        local c = rec.dimBadge and C.muted or C.title
        r.rankText:SetText(rec.badge)
        r.rankText:SetTextColor(c[1], c[2], c[3])
        r.rank:SetWidth(r.rankText:GetStringWidth() + 14)
        r.rank:SetBackdropColor(c[1] * 0.22, c[2] * 0.22, c[3] * 0.22, 0.9)
        r.rank:SetBackdropBorderColor(c[1], c[2], c[3], 0.75)
        r.rank:Show()
    else
        r.rank:SetWidth(1)
        r.rank:Hide()
    end
    r.status:SetText(rec.status or "")
    r.check:SetShown(rec.done and true or false)
    if r.starBtn then r.starBtn:Hide() end
    r.sets:SetText("")
    r.tooltipFn = StatTooltip
    r.isTop = rec.done and true or false
    local bg = r.isTop and C.rowTop or C.row
    r:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
    r:SetBackdropBorderColor(C.soft[1], C.soft[2], C.soft[3], 1)
    r:Show()
end

-- Caps with a check (not `info`) that you can read: reached, total
local function CapCount(caps)
    local have, total = 0, 0
    for _, c in ipairs(caps or {}) do
        local v = not c.info and ns.PlayerStat(c.key)
        if v then
            total = total + 1
            if ns.StatReached(v, c.value) then have = have + 1 end
        end
    end
    return have, total
end

local function PriorityCapCount(prio)
    local have, total = 0, 0
    for _, e in ipairs(prio.stats) do
        local v = e.cap and ns.PlayerStat(e.key)
        if v then
            total = total + 1
            if ns.StatReached(v, e.cap) then have = have + 1 end
        end
    end
    return have, total
end

local function CountBadge(have, total)
    if total == 0 then return "" end
    return Color(have == total and GREEN or C.muted, have .. "/" .. total)
end

function UI:ShowStats(p, list, resetScroll)
    self.footRight:SetText("Hover a stat for details  -  /codex help")
    local about = list.about or {}

    local entries = { { header = "Stat priority" } }
    for _, prio in ipairs(list.priorities) do
        tinsert(entries, { key = prio.key, label = prio.name, icon = prio.icon,
            badge = CountBadge(PriorityCapCount(prio)) })
    end
    local hasValues = (list.values and #list.values > 0) or (list.conversions and #list.conversions > 0)
    if (list.caps and #list.caps > 0) or hasValues then tinsert(entries, { header = "Reference" }) end
    if list.caps and #list.caps > 0 then
        local have, total = CapCount(list.caps)
        tinsert(entries, { key = "caps", label = "Caps", icon = StatIcon("hit"), badge = CountBadge(have, total),
            star = total > 0 and have == total })
    end
    if hasValues then tinsert(entries, { key = "values", label = "Stat values", icon = StatIcon("ap") }) end
    local first, valid = NavCheck(entries, ns.db.stat)
    if not valid then ns.db.stat = first end
    self:BuildNav(p, entries, ns.db.stat, function(key) ns.db.stat = key end)
    p.action:Hide()

    local sel, rows = ns.db.stat, {}
    if sel == "caps" then
        local info = "The thresholds this guide names. " .. Color(GREEN, "Green") .. ": you have reached it, "
            .. Color(RED, "red") .. ": not yet. Your values are read from your character, buffs included."
        self:SetHeader(p, StatIcon("hit"), "Caps", "Hit, expertise, defense and other thresholds", info)
        for _, c in ipairs(list.caps) do
            local v = ns.PlayerStat(c.key)
            tinsert(rows, { key = c.key, title = c.label, line = c.note, badge = ns.FormatStat(c.key, c.value),
                dimBadge = c.info, cap = not c.info and c.value or nil,
                status = StatStatus(c.key, not c.info and c.value or nil),
                done = not c.info and ns.StatReached(v, c.value), tip = c.note, about = about[c.key] })
        end
    elseif sel == "values" then
        self:SetHeader(p, StatIcon("ap"), "Stat values", "What a point of each stat is worth, as the guide puts it",
            list.values and list.values.note)
        if list.values and #list.values > 0 then
            tinsert(rows, { head = "Worth in Attack Power" })
            for _, e in ipairs(list.values) do
                tinsert(rows, { key = e[1], title = e[2], badge = e[3], status = StatStatus(e[1]), about = about[e[1]] })
            end
        end
        if list.conversions and #list.conversions > 0 then
            tinsert(rows, { head = "Conversions" })
            for _, e in ipairs(list.conversions) do
                tinsert(rows, { key = e[1], title = e[2], badge = e[3], dimBadge = true, about = about[e[1]] })
            end
        end
    else
        local prio
        for _, pr in ipairs(list.priorities) do if pr.key == sel then prio = pr end end
        if not prio then return end
        local info = { prio.summary }
        if list.note then tinsert(info, Color(C.muted, list.note)) end
        self:SetHeader(p, prio.icon, prio.name, "Stat priority  -  most important first", table.concat(info, "\n"))
        for i, e in ipairs(prio.stats) do
            local v = e.cap and ns.PlayerStat(e.key)
            tinsert(rows, { key = e.key, title = Color(C.dim, i .. ".  ") .. e.label,
                line = e.note or about[e.key], cap = e.cap, status = StatStatus(e.key, e.cap),
                done = e.cap and ns.StatReached(v, e.cap), tip = e.note, about = about[e.key] })
        end
    end
    self:SetRows(p, rows, FillStatRow)

    if resetScroll then
        p.rowScroll:SetVerticalScroll(0)
        p.rowScroll:UpdateBar()
    end
end

---------------------------------------------------------------------------
-- Refresh / open
---------------------------------------------------------------------------
function UI:Refresh(resetScroll)
    local f = self.frame
    if not f or not f:IsShown() or not ns.spec then return end
    local phase, idx, tab = ns:GetPhase(), ns:GetIndex(), ns.db.tab

    local def = SECTION_BY_KEY[ns.db.section]
    if not def or def.soon then ns.db.section = "gear" end
    local section = ns.db.section

    local src = ns:GetSource()
    self.specIcon:SetTexture(ns.spec.icon)
    for _, b in ipairs(self.phaseBtns) do
        local on, avail = phase.key == b.key, ns:FindPhase(b.key) ~= nil
        local bg = on and C.sel or C.tab
        b:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
        local bc = on and C.border or C.soft
        b:SetBackdropBorderColor(bc[1], bc[2], bc[3], 1)
        local c = on and C.title or C.muted
        b.text:SetTextColor(c[1], c[2], c[3], avail and 1 or 0.4)
    end

    for _, b in ipairs(self.sections) do
        if not SECTION_BY_KEY[b.key].soon then
            local on = b.key == section
            b.bg:SetShown(on)
            b.bar:SetShown(on)
            local c = on and C.title or C.muted
            b.text:SetTextColor(c[1], c[2], c[3])
            local bc = on and C.title or C.border
            b.border:SetBackdropBorderColor(bc[1], bc[2], bc[3], on and 1 or 0.6)
        end
    end
    self.gearPane:SetShown(section == "gear")
    for kind, ls in pairs(self.lists) do ls.frame:SetShown(section == kind) end
    for _, b in ipairs(self.phaseBtns) do b:SetShown(section == "gear") end

    if self.lists[section] then
        self:ShowList(section, resetScroll)
        return
    end

    self.sourceIcon:SetTexture(src.logo)
    self.subtitle:SetText(ns.spec.name .. "  -  " .. Color(src.color, src.name) .. " guide  -  where to get your best items")
    self.footLeft:SetText("Source: " .. (phase.source or src.name))
    self.footRight:SetText("Shift-click: link  -  Ctrl-click: try on  -  /codex help")

    for _, b in ipairs(self.tabs) do
        local on = b.key == tab
        local bg = on and C.sel or C.tab
        b:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
        b:SetBackdropBorderColor(on and C.border[1] or C.soft[1], on and C.border[2] or C.soft[2], on and C.border[3] or C.soft[3], 1)
        local c = on and C.title or C.muted
        b.text:SetTextColor(c[1], c[2], c[3])
    end
    self.toggle:SetShown(tab == "act")
    self.toggle.check:SetShown(ns.db.topOnly)

    local entries = self:NavEntries()
    -- make sure the selection is valid for this tab/phase
    local first, valid = NavCheck(entries, self:SelectedKey())
    if not valid then
        if tab == "act" then
            local here = ns:CurrentInstanceActivities()
            self:Select(here[1] or first)
        else
            self:Select(first)
        end
    end
    self:BuildNav(self.gear, entries, self:SelectedKey(), function(key) UI:Select(key) end)

    local sel = self:SelectedKey()
    if tab == "slot" then self:ShowSlot(sel, phase, idx)
    elseif tab == "act" then self:ShowActivity(sel, phase, idx)
    else self:ShowSet(sel, phase, idx) end

    if resetScroll then
        self.gear.rowScroll:SetVerticalScroll(0)
        self.gear.rowScroll:UpdateBar()
    end
end

function UI:Toggle()
    self:Create()
    if self.frame:IsShown() then self.frame:Hide() else self.frame:Show() end
end

-- Switch the top-level section (left rail); opens the window if it is closed.
function UI:SetSection(key)
    local def = SECTION_BY_KEY[key]
    if not def or def.soon then return false end
    ns.db.section = key
    self:Create()
    if self.menu then self.menu:Hide() end
    if self.frame:IsShown() then self:Refresh(true) else self.frame:Show() end
    return true
end

function UI:OpenHere()
    local acts = ns:CurrentInstanceActivities()
    if #acts == 0 then
        print(ns.PREFIX .. " you are not inside a dungeon that has items on your list.")
        return
    end
    self:Create()
    ns.db.section = "gear"
    ns.db.tab = "act"
    ns.db.act = acts[1]
    if self.frame:IsShown() then self:Refresh(true) else self.frame:Show() end
end
