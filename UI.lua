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

local W, H = 840, 560
local NAV_W = 208
local ROW_H, ROW_GAP = 44, 4
local NAV_H = 24
local CONTENT_W = W - 12 - NAV_W - 8 - 12
local ROWS_W = CONTENT_W - 16 - 8

local TABS = {
    { key = "slot", label = "By Slot" },
    { key = "act",  label = "By Activity" },
    { key = "set",  label = "Gear Sets" },
}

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
        RowTooltip(self)
    end)
    r:SetScript("OnLeave", function(self)
        local bg = self.isTop and C.rowTop or C.row
        self:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
        GameTooltip:Hide()
    end)
    r:SetScript("OnClick", function(self)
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

    -- Phase selector (cycles through phases when more than one exists)
    local phaseBtn = CreateFrame("Button", nil, head, "BackdropTemplate")
    phaseBtn:SetSize(170, 26)
    phaseBtn:SetPoint("RIGHT", close, "LEFT", -6, 0)
    Flat(phaseBtn, C.tab, C.border)
    phaseBtn.text = Font(phaseBtn, "GameFontNormal", 12, C.title)
    phaseBtn.text:SetPoint("CENTER")
    phaseBtn.text:SetJustifyH("CENTER")
    phaseBtn:SetScript("OnClick", function()
        local phases, cur = ns:GetPhases(), ns:GetPhase()
        if #phases < 2 then return end
        for i, p in ipairs(phases) do
            if p == cur then ns:SetPhase(phases[i % #phases + 1].key) break end
        end
        UI:Refresh(true)
    end)
    phaseBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText("Gear phase")
        local cur = ns:GetPhase()
        for _, p in ipairs(ns:GetPhases()) do
            local c = p == cur and C.title or C.muted
            GameTooltip:AddLine((p == cur and "> " or "   ") .. p.name .. " - " .. p.sub, c[1], c[2], c[3])
        end
        if #ns:GetPhases() < 2 then
            GameTooltip:AddLine("More phases (Tier 1, ...) appear here once they are added.", 0.6, 0.6, 0.6, true)
        else
            GameTooltip:AddLine("Click to switch.", 0.6, 0.6, 0.6)
        end
        GameTooltip:Show()
    end)
    phaseBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    self.phaseBtn = phaseBtn

    -- Tabs ----------------------------------------------------------------
    self.tabs = {}
    for i, def in ipairs(TABS) do
        local b = TabButton(f, def)
        b:SetPoint("TOPLEFT", f, "TOPLEFT", 12 + (i - 1) * 130, -64)
        self.tabs[i] = b
    end

    -- "Top picks only" toggle (activity tab)
    local toggle = CreateFrame("Button", nil, f)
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

    -- Left navigation -------------------------------------------------------
    local nav = CreateFrame("Frame", nil, f, "BackdropTemplate")
    nav:SetPoint("TOPLEFT", f, "TOPLEFT", 12, -96)
    nav:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 12, 34)
    nav:SetWidth(NAV_W)
    Flat(nav, C.panel, C.soft)
    self.navScroll = CreateScroll(nav, NAV_W - 10)
    self.navScroll:SetPoint("TOPLEFT", 4, -4)
    self.navScroll:SetPoint("BOTTOMRIGHT", -4, 4)
    self.navButtons = {}

    -- Content -----------------------------------------------------------------
    local content = CreateFrame("Frame", nil, f, "BackdropTemplate")
    content:SetPoint("TOPLEFT", nav, "TOPRIGHT", 8, 0)
    content:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -12, 34)
    Flat(content, C.panel, C.soft)
    self.content = content

    local cIconBorder = CreateFrame("Frame", nil, content, "BackdropTemplate")
    cIconBorder:SetSize(42, 42)
    cIconBorder:SetPoint("TOPLEFT", 10, -10)
    cIconBorder:SetBackdrop({ edgeFile = WHITE, edgeSize = 1 })
    cIconBorder:SetBackdropBorderColor(C.soft[1] * 2, C.soft[2] * 2, C.soft[3] * 2, 1)
    self.cIcon = cIconBorder:CreateTexture(nil, "ARTWORK")
    self.cIcon:SetPoint("TOPLEFT", 1, -1)
    self.cIcon:SetPoint("BOTTOMRIGHT", -1, 1)
    self.cIcon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    self.cTitle = Font(content, "GameFontNormalLarge", 17, C.title)
    self.cTitle:SetPoint("TOPLEFT", cIconBorder, "TOPRIGHT", 10, -3)
    self.cSub = Font(content, "GameFontHighlightSmall", 12, C.muted)
    self.cSub:SetPoint("BOTTOMLEFT", cIconBorder, "BOTTOMRIGHT", 10, 3)
    self.cSub:SetPoint("RIGHT", content, "RIGHT", -12, 0)
    self.cSub:SetWordWrap(false)

    self.cInfo = Font(content, "GameFontHighlight", 12, C.text)
    self.cInfo:SetPoint("TOPLEFT", cIconBorder, "BOTTOMLEFT", 0, -9)
    self.cInfo:SetWidth(CONTENT_W - 24)
    self.cInfo:SetSpacing(3)

    self.divider = content:CreateTexture(nil, "ARTWORK")
    self.divider:SetHeight(1)
    self.divider:SetColorTexture(C.border[1], C.border[2], C.border[3], 0.5)

    self.rowScroll = CreateScroll(content, ROWS_W + 8)
    self.rows = {}

    self.empty = Font(content, "GameFontHighlight", 13, C.muted)
    self.empty:SetJustifyH("CENTER")

    -- Footer ------------------------------------------------------------------
    self.footLeft = Font(f, "GameFontHighlightSmall", 11, C.dim)
    self.footLeft:SetPoint("BOTTOMLEFT", 16, 13)
    self.footRight = Font(f, "GameFontHighlightSmall", 11, C.dim)
    self.footRight:SetPoint("BOTTOMRIGHT", -16, 13)
    self.footRight:SetJustifyH("RIGHT")
    self.footRight:SetText("Shift-click: link  -  Ctrl-click: try on  -  /codex help")

    -- Live updates only while the window is open
    local ev = CreateFrame("Frame")
    ev:SetScript("OnEvent", function() UI:QueueRefresh() end)
    f:SetScript("OnShow", function()
        ev:RegisterEvent("GET_ITEM_INFO_RECEIVED")
        ev:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
        ev:RegisterEvent("BAG_UPDATE_DELAYED")
        UI:PreloadItems()
        UI:Refresh(true)
    end)
    f:SetScript("OnHide", function()
        ev:UnregisterAllEvents()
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
        local shown = ns:GetSource()
        for _, src in ipairs(ns.SOURCES) do
            local has = ns.spec.guides[src.key] ~= nil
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
    if not best then return Color(C.dim, "-"), false end
    local r, g, b = ns.RankColor(best.rank)
    return "|c" .. ns.Hex(r, g, b) .. ns.RankLabel(best) .. "|r", ns.IsTop(best)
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

function UI:BuildNav(entries)
    local child, selected = self.navScroll.child, self:SelectedKey()
    local y, n = 0, 0
    for _, e in ipairs(entries) do
        n = n + 1
        local b = self.navButtons[n]
        if not b then
            b = NavButton(child, self.navScroll)
            self.navButtons[n] = b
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
            b.icon:SetTexture(e.icon)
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
                UI:Select(self.key)
                UI:Refresh(true)
            end
        end
        b:Show()
        y = y + NAV_H + 1
    end
    for i = n + 1, #self.navButtons do self.navButtons[i]:Hide() end
    child:SetHeight(max(y, 1))
end

---------------------------------------------------------------------------
-- Content per tab
---------------------------------------------------------------------------
function UI:SetHeader(icon, title, sub, info)
    self.cIcon:SetTexture(icon or QUESTION)
    self.cTitle:SetText(title or "")
    self.cSub:SetText(sub or "")
    self.cInfo:SetText(info or "")
    local infoH = (info and info ~= "") and (self.cInfo:GetStringHeight() + 10) or 0
    local top = 10 + 42 + infoH + 8
    self.divider:ClearAllPoints()
    self.divider:SetPoint("TOPLEFT", self.content, "TOPLEFT", 10, -top)
    self.divider:SetPoint("TOPRIGHT", self.content, "TOPRIGHT", -10, -top)
    self.rowScroll:ClearAllPoints()
    self.rowScroll:SetPoint("TOPLEFT", self.content, "TOPLEFT", 8, -(top + 8))
    self.rowScroll:SetPoint("BOTTOMRIGHT", self.content, "BOTTOMRIGHT", -8, 8)
end

-- lineFn(rec) -> source line; rightFn(rec) -> lower-right text, tooltip enchant (both optional)
local function SetChips(rec) return ns.SetNames(rec, true) end

function UI:SetRows(list, lineFn, rightFn, emptyText)
    local child = self.rowScroll.child
    for i, rec in ipairs(list) do
        local r = self.rows[i]
        if not r then
            r = ItemRow(child, self.rowScroll)
            self.rows[i] = r
        end
        r:ClearAllPoints()
        r:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -(i - 1) * (ROW_H + ROW_GAP))
        local right, enchant
        if rightFn then right, enchant = rightFn(rec) end
        FillRow(r, rec, lineFn(rec), right, enchant)
    end
    for i = #list + 1, #self.rows do self.rows[i]:Hide() end
    child:SetHeight(max(#list * (ROW_H + ROW_GAP), 1))
    if #list == 0 and emptyText then
        self.empty:ClearAllPoints()
        self.empty:SetPoint("TOP", self.rowScroll, "TOP", 0, -40)
        self.empty:SetText(emptyText)
        self.empty:Show()
    else
        self.empty:Hide()
    end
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
            if rank then
                local r, g, b = ns.RankColor(rank.rank)
                tinsert(wearing, link .. " |c" .. ns.Hex(r, g, b) .. "(" .. ns.RankLabel(rank) .. ")|r")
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
    self:SetHeader(ns.SlotIcon(slot), label, #list .. " options, best first", table.concat(lines, "\n"))
    self:SetRows(list, function(rec) return ns.SourceText(rec.src) end, SetChips)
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

    self:SetHeader(all[1] and ns.GetItemIcon(all[1].id) or QUESTION, act, sub, info)
    self:SetRows(list, function(rec)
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
    self:SetHeader(set.icon, Color(set.color, set.name) .. Color(C.title, " set"), phase.name .. " - " .. phase.sub, info)
    local ench = set.enchants or {}
    self:SetRows(list, function(rec)
        return Color(C.text, ns.SlotLabel(rec.slot)) .. "  -  " .. ns.SourceText(rec.src)
    end, function(rec)
        local e = ench[rec.slot]
        if e then return Color({ 0.6, 0.85, 1 }, e), e end
    end)
end

---------------------------------------------------------------------------
-- Refresh / open
---------------------------------------------------------------------------
function UI:Refresh(resetScroll)
    local f = self.frame
    if not f or not f:IsShown() or not ns.spec then return end
    local phase, idx, tab = ns:GetPhase(), ns:GetIndex(), ns.db.tab

    local src = ns:GetSource()
    self.specIcon:SetTexture(ns.spec.icon)
    self.sourceIcon:SetTexture(src.logo)
    self.subtitle:SetText(ns.spec.name .. "  -  " .. Color(src.color, src.name) .. " guide  -  where to get your best items")
    self.phaseBtn.text:SetText(phase.name .. " - " .. phase.sub)
    self.footLeft:SetText("Source: " .. (phase.source or src.name))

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
    local sel, valid, first = self:SelectedKey(), false, nil
    for _, e in ipairs(entries) do
        if e.key then
            first = first or e.key
            if e.key == sel then valid = true end
        end
    end
    if not valid then
        if tab == "act" then
            local here = ns:CurrentInstanceActivities()
            self:Select(here[1] or first)
        else
            self:Select(first)
        end
    end
    self:BuildNav(entries)

    sel = self:SelectedKey()
    if tab == "slot" then self:ShowSlot(sel, phase, idx)
    elseif tab == "act" then self:ShowActivity(sel, phase, idx)
    else self:ShowSet(sel, phase, idx) end

    if resetScroll then
        self.rowScroll:SetVerticalScroll(0)
        self.rowScroll:UpdateBar()
    end
end

function UI:Toggle()
    self:Create()
    if self.frame:IsShown() then self.frame:Hide() else self.frame:Show() end
end

function UI:OpenHere()
    local acts = ns:CurrentInstanceActivities()
    if #acts == 0 then
        print(ns.PREFIX .. " you are not inside a dungeon that has items on your list.")
        return
    end
    self:Create()
    ns.db.tab = "act"
    ns.db.act = acts[1]
    if self.frame:IsShown() then self:Refresh(true) else self.frame:Show() end
end
