-- Codex of Battle - core: data model, lookups, tooltip lines, instance hint, slash commands.
local ADDON_NAME, ns = ...
_G.CodexOfBattle_NS = ns

local tinsert, tsort, ipairs, pairs, type, tonumber = table.insert, table.sort, ipairs, pairs, type, tonumber
local format, lower, max = string.format, string.lower, math.max

ns.PREFIX = "|cffffcc55Codex of Battle|r"

---------------------------------------------------------------------------
-- API shims (Forever runs a modern client: prefer C_Item, fall back to old globals)
---------------------------------------------------------------------------
local C_Item = _G.C_Item
ns.GetItemInfo = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
ns.GetItemCount = (C_Item and C_Item.GetItemCount) or _G.GetItemCount
ns.IsEquippedItem = (C_Item and C_Item.IsEquippedItem) or _G.IsEquippedItem

function ns.GetItemIcon(id)
    if C_Item and C_Item.GetItemIconByID then
        local icon = C_Item.GetItemIconByID(id)
        if icon then return icon end
    end
    if _G.GetItemIcon then return _G.GetItemIcon(id) end
end

local C_Spell = _G.C_Spell
function ns.GetSpellName(id)
    if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
    if _G.GetSpellInfo then return (_G.GetSpellInfo(id)) end
end
function ns.GetSpellIcon(id)
    if C_Spell and C_Spell.GetSpellTexture then return C_Spell.GetSpellTexture(id) end
    if _G.GetSpellTexture then return _G.GetSpellTexture(id) end
end
function ns.GetSpellLink(id)
    if C_Spell and C_Spell.GetSpellLink then return C_Spell.GetSpellLink(id) end
    if _G.GetSpellLink then return _G.GetSpellLink(id) end
end

-- Enchant on the item worn in a gear slot: link, enchanted (nil link = nothing worn).
function ns.SlotEnchant(slot)
    local s = ns.SLOTS[slot]
    local link = s and _G.GetInventoryItemLink("player", s.inv[1])
    if not link then return nil, false end
    local e = tonumber(link:match("item:%d+:(%d+)") or "")
    return link, (e or 0) > 0
end

-- Left-hand tooltip lines of an item link (C_TooltipInfo, or a hidden tooltip on older clients).
local scanTip
local function TooltipLines(link)
    local out = {}
    if C_TooltipInfo and C_TooltipInfo.GetHyperlink then
        local ok, data = pcall(C_TooltipInfo.GetHyperlink, link)
        if ok and data and data.lines then
            for _, line in ipairs(data.lines) do
                if line.leftText and line.leftText ~= "" then tinsert(out, line.leftText) end
            end
        end
        return out
    end
    if not scanTip then
        scanTip = CreateFrame("GameTooltip", "CodexOfBattleScanTip", nil, "GameTooltipTemplate")
        scanTip:SetOwner(WorldFrame, "ANCHOR_NONE")
    end
    scanTip:ClearLines()
    scanTip:SetHyperlink(link)
    for i = 1, scanTip:NumLines() do
        local fs = _G["CodexOfBattleScanTipTextLeft" .. i]
        local t = fs and fs:GetText()
        if t and t ~= "" then tinsert(out, t) end
    end
    return out
end

-- Name of the permanent enchant on an item link, as the game's tooltip shows it ("Crusader", "+5 Agility").
-- The link has only the enchant's id, so the name is the one tooltip line the enchanted link has and the same
-- link without the enchant does not. nil if the item is not enchanted or the tooltip is not loaded yet.
local enchantNames = {}
function ns.EnchantName(link)
    if not link or (tonumber(link:match("item:%d+:(%d+)") or "") or 0) == 0 then return nil end
    if enchantNames[link] then return enchantNames[link] end
    local plain = link:gsub("(item:%d+:)%d+", "%10", 1)
    local base = {}
    for _, t in ipairs(TooltipLines(plain)) do base[t] = (base[t] or 0) + 1 end
    for _, t in ipairs(TooltipLines(link)) do
        if (base[t] or 0) > 0 then
            base[t] = base[t] - 1
        else
            local name = t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
            local prefix = _G.ENCHANTED_TOOLTIP_LINE and _G.ENCHANTED_TOOLTIP_LINE:match("^(.-)%%s")
            if prefix and prefix ~= "" and name:sub(1, #prefix) == prefix then name = name:sub(#prefix + 1) end
            enchantNames[link] = name
            return name
        end
    end
end

function ns.RequestItem(id)
    if C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, id) end
end

function ns.QualityColor(q)
    if q and _G.ITEM_QUALITY_COLORS and _G.ITEM_QUALITY_COLORS[q] then
        local c = _G.ITEM_QUALITY_COLORS[q]
        return c.r, c.g, c.b
    end
    return 0.9, 0.9, 0.9
end

---------------------------------------------------------------------------
-- Static tables
---------------------------------------------------------------------------
-- Gear slots in paper-doll order. inv = inventory slot ids used to read what you wear.
ns.SLOT_ORDER = { "HEAD", "NECK", "SHOULDER", "BACK", "CHEST", "WRIST", "HANDS", "WAIST", "LEGS", "FEET",
    "FINGER", "TRINKET", "MAINHAND", "TWOHAND", "OFFHAND", "RANGED" }

ns.SLOTS = {
    HEAD     = { label = "Head",      inv = { 1 },      invName = "HeadSlot" },
    NECK     = { label = "Neck",      inv = { 2 },      invName = "NeckSlot" },
    SHOULDER = { label = "Shoulders", inv = { 3 },      invName = "ShoulderSlot" },
    BACK     = { label = "Back",      inv = { 15 },     invName = "BackSlot" },
    CHEST    = { label = "Chest",     inv = { 5 },      invName = "ChestSlot" },
    WRIST    = { label = "Wrists",    inv = { 9 },      invName = "WristSlot" },
    HANDS    = { label = "Hands",     inv = { 10 },     invName = "HandsSlot" },
    WAIST    = { label = "Waist",     inv = { 6 },      invName = "WaistSlot" },
    LEGS     = { label = "Legs",      inv = { 7 },      invName = "LegsSlot" },
    FEET     = { label = "Feet",      inv = { 8 },      invName = "FeetSlot" },
    FINGER   = { label = "Rings",     inv = { 11, 12 }, invName = "Finger0Slot", pair = true },
    TRINKET  = { label = "Trinkets",  inv = { 13, 14 }, invName = "Trinket0Slot", pair = true },
    MAINHAND = { label = "One-Hand",  inv = { 16 },     invName = "MainHandSlot" },
    TWOHAND  = { label = "Two-Hand",  inv = { 16 },     invName = "MainHandSlot" },
    OFFHAND  = { label = "Off-Hand",  inv = { 17 },     invName = "SecondaryHandSlot" },
    RANGED   = { label = "Ranged",    inv = { 18 },     invName = "RangedSlot" },
}
for i, key in ipairs(ns.SLOT_ORDER) do ns.SLOTS[key].index = i end

-- Slot name as the given (or current) spec calls it, e.g. OFFHAND = "Shield" for Protection.
function ns.SlotLabel(key, spec)
    spec = spec or ns.spec
    local custom = spec and spec.slotLabels and spec.slotLabels[key]
    return custom or (ns.SLOTS[key] and ns.SLOTS[key].label) or key
end

function ns.SlotIcon(key)
    local s = ns.SLOTS[key]
    if not s then return "Interface\\Icons\\INV_Misc_QuestionMark" end
    if not s.icon then
        local ok, _, tex = pcall(_G.GetInventorySlotInfo, s.invName)
        s.icon = (ok and tex) or "Interface\\Icons\\INV_Misc_QuestionMark"
    end
    return s.icon
end

-- Rank tiers shared by all guides (each guide uses the subset that matches its own wording;
-- a slot entry can override the text with `label`). top = counts as "BiS" for highlights.
ns.RANKS = {
    bis    = { label = "BiS",           color = { 1.00, 0.50, 0.00 }, order = 1, top = true },
    obis   = { label = "Offensive BiS", color = { 1.00, 0.33, 0.27 }, order = 2, top = true },
    dbis   = { label = "Defensive BiS", color = { 0.40, 0.72, 1.00 }, order = 2.5, top = true },
    abis   = { label = "Affordable BiS", color = { 0.95, 0.80, 0.25 }, order = 3, top = true },
    amazing = { label = "Amazing",      color = { 0.95, 0.40, 0.75 }, order = 3.5 },
    great  = { label = "Great",         color = { 0.72, 0.38, 1.00 }, order = 4 },
    good   = { label = "Good",          color = { 0.25, 0.60, 1.00 }, order = 5 },
    decent = { label = "Decent",        color = { 0.40, 0.75, 0.80 }, order = 5.5 },
    fine   = { label = "Fine",          color = { 0.60, 0.72, 0.65 }, order = 5.8 },
    alt    = { label = "Alternative",   color = { 0.55, 0.70, 0.85 }, order = 6 },
    budget = { label = "Budget",        color = { 0.50, 0.85, 0.60 }, order = 7 },
    option = { label = "Option",        color = { 0.62, 0.62, 0.62 }, order = 8 },
    situ   = { label = "Situational",   color = { 0.20, 0.95, 0.35 }, order = 9 },
    set    = { label = "Set pick",      color = { 0.45, 0.85, 0.95 }, order = 10 },
}

---------------------------------------------------------------------------
-- Sources of truth. Each spec can have one guide per source (Data/<Source>/Warrior<Spec>.lua);
-- the header logo switches between them. The first source is the default.
---------------------------------------------------------------------------
local MEDIA = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Media\\"
ns.SOURCES = {
    { key = "wowhead",  name = "Wowhead",   short = "WH", logo = MEDIA .. "wowhead",  color = { 0.93, 0.22, 0.18 },
      url = "wowhead.com/forever" },
    { key = "icyveins", name = "Icy Veins", short = "IV", logo = MEDIA .. "icyveins", color = { 0.35, 0.62, 0.95 },
      url = "icy-veins.com/wow-forever" },
}
ns.SOURCE_BY_KEY = {}
for _, s in ipairs(ns.SOURCES) do ns.SOURCE_BY_KEY[s.key] = s end

function ns.RankLabel(rec)
    return rec.label or (ns.RANKS[rec.rank] and ns.RANKS[rec.rank].label) or "?"
end

function ns.RankOrder(rank)
    return ns.RANKS[rank] and ns.RANKS[rank].order or 99
end

function ns.RankColor(rank)
    local r = ns.RANKS[rank]
    if r then return r.color[1], r.color[2], r.color[3] end
    return 0.8, 0.8, 0.8
end

local floor = math.floor
local function Hex(r, g, b) return format("ff%02x%02x%02x", floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5)) end
ns.Hex = Hex

-- Activity groups shown in the "By Activity" view.
ns.CATEGORIES = {
    { key = "raid",    label = "Raids" },
    { key = "dungeon", label = "Dungeons" },
    { key = "quest",   label = "Questlines & Open World" },
    { key = "vendor",  label = "Vendors & Currency" },
    { key = "pvp",     label = "Battlegrounds" },
    { key = "craft",   label = "Crafting & Auction House" },
}

-- instance = names GetInstanceInfo() may return inside that dungeon (for the "you just entered" hint).
ns.ACTIVITIES = {
    ["Onyxia's Lair"]         = { cat = "raid", order = 1, where = "40-player raid - Dustwallow Marsh", instance = { "Onyxia's Lair" } },
    ["Hyjal Summit"]          = { cat = "raid", order = 2, where = "20-player raid - Mount Hyjal", instance = { "Hyjal Summit" } },
    ["Barrow Deeps"]          = { cat = "raid", order = 3, where = "10-player raid - Mount Hyjal", instance = { "Barrow Deeps" } },
    ["Raids: source unknown"] = { cat = "raid", order = 9, where = "New raid items whose drop location is not known yet" },

    ["Maraudon"]              = { cat = "dungeon", order = 1,  level = "46-55", where = "Desolace", instance = { "Maraudon" } },
    ["Alcaz Prison"]          = { cat = "dungeon", order = 2,  level = "50-53", where = "Alcaz Island, Dustwallow Marsh", instance = { "Alcaz Prison" } },
    ["Sunken Temple"]         = { cat = "dungeon", order = 3,  level = "50-60", where = "Swamp of Sorrows", instance = { "Sunken Temple", "The Temple of Atal'Hakkar", "Temple of Atal'Hakkar" } },
    ["Blackrock Depths"]      = { cat = "dungeon", order = 4,  level = "52-60", where = "Blackrock Mountain", instance = { "Blackrock Depths" } },
    ["Lower Blackrock Spire"] = { cat = "dungeon", order = 5,  level = "55-60", where = "Blackrock Mountain", instance = { "Blackrock Spire", "Lower Blackrock Spire" } },
    ["Upper Blackrock Spire"] = { cat = "dungeon", order = 6,  level = "59-60", where = "Blackrock Mountain", instance = { "Blackrock Spire", "Upper Blackrock Spire" } },
    ["Dire Maul: East"]       = { cat = "dungeon", order = 7,  level = "54-60", where = "Feralas", instance = { "Dire Maul" } },
    ["Dire Maul: West"]       = { cat = "dungeon", order = 7.5, level = "56-60", where = "Feralas", instance = { "Dire Maul" } },
    ["Dire Maul: North"]      = { cat = "dungeon", order = 8,  level = "56-60", where = "Feralas", instance = { "Dire Maul" } },
    ["Blackmaw Hold"]         = { cat = "dungeon", order = 9,  level = "55-60", where = "Azshara", instance = { "Blackmaw Hold" } },
    ["Stratholme: Living"]    = { cat = "dungeon", order = 10, level = "58-60", where = "Eastern Plaguelands", instance = { "Stratholme" } },
    ["Stratholme: Undead"]    = { cat = "dungeon", order = 11, level = "58-60", where = "Eastern Plaguelands", instance = { "Stratholme" } },
    ["Scholomance"]           = { cat = "dungeon", order = 12, level = "58-60", where = "Western Plaguelands", instance = { "Scholomance" } },
    ["Shaper's Terrace"]      = { cat = "dungeon", order = 13, level = "60",    where = "Un'Goro Crater", instance = { "Shaper's Terrace" } },

    ["Tier 0.5 Questline"]    = { cat = "quest",  order = 1, where = "Dungeon Set 2 chain - starts with your Tier 0 bracers (Deliana, Ironforge / Mokvar, Orgrimmar)" },
    ["Open World"]            = { cat = "quest",  order = 2, where = "Quest chains and summoned elites outside dungeons" },
    ["Undermine Reals"]       = { cat = "vendor", order = 1, where = "Pix Xizzix, Booty Bay - Tarnished Undermine Real vendor" },
    ["Darkmoon Faire"]        = { cat = "vendor", order = 2, where = "Ticket rewards and Darkmoon decks" },
    ["Alterac Valley"]        = { cat = "pvp",    order = 1, where = "Stormpike Guard / Frostwolf Clan reputation and quests" },
    ["Arathi Basin"]          = { cat = "pvp",    order = 2, where = "League of Arathor / Defilers reputation, marks and honor" },
    ["Warsong Gulch"]         = { cat = "pvp",    order = 3, where = "Silverwing Sentinels / Warsong Outriders reputation" },
    ["Darkspear Islands"]     = { cat = "pvp",    order = 4, where = "Theramore Expeditionary Force / Darkspear Raiders reputation, marks and honor (vendors in The Barrens)" },
    ["PvP Honor Ranks"]       = { cat = "pvp",    order = 5, where = "Honor rank rewards" },
    ["Crafting"]              = { cat = "craft",  order = 1, where = "Craft it yourself or buy it from a crafter" },
    ["World BoE & Drops"]     = { cat = "craft",  order = 2, where = "Random world drops - watch the Auction House" },
}

---------------------------------------------------------------------------
-- Source constructors used by data files. act = the activity the item belongs to.
---------------------------------------------------------------------------
local S = {}
ns.S = S
function S.Drop(act, boss, note) return { t = "drop", act = act, boss = boss, note = note } end
function S.Trash(act, note) return { t = "trash", act = act, note = note } end
function S.Quest(quest, act, note) return { t = "quest", act = act or "Open World", quest = quest, note = note } end
function S.T05(note) return { t = "t05", act = "Tier 0.5 Questline", note = note } end
function S.Craft(prof, note) return { t = "craft", act = "Crafting", prof = prof, note = note } end
function S.Reals(cost) return { t = "reals", act = "Undermine Reals", cost = cost } end
function S.Rep(faction, standing, act, note) return { t = "rep", act = act, faction = faction, standing = standing, note = note } end
function S.PvP(text, act) return { t = "pvp", act = act, text = text } end
function S.BoE(text) return { t = "boe", act = "World BoE & Drops", text = text } end
function S.World(text, act) return { t = "world", act = act or "Open World", text = text } end
function S.Darkmoon(text) return { t = "dmf", act = "Darkmoon Faire", text = text } end
-- Tier set piece bought with a raid token; act/boss = where the token drops (nil = not known yet).
function S.Tier(token, tokenId, act, boss, note)
    return { t = "tier", act = act or "Raids: source unknown", boss = boss, token = token, tokenId = tokenId, note = note }
end
function S.Unknown(note) return { t = "unknown", act = "Raids: source unknown", note = note } end

-- Short description of a source, used where the activity is already known (activity view).
function ns.SourceShort(src)
    if not src then return "" end
    local t = src.t
    if t == "drop" then return src.boss or src.note or "Boss not known yet"
    elseif t == "trash" then return "Trash drop" .. (src.note and (" - " .. src.note) or "")
    elseif t == "quest" then return "Quest: " .. src.quest .. (src.note and (" - " .. src.note) or "")
    elseif t == "t05" then return src.note or "Questline reward"
    elseif t == "craft" then return src.prof
    elseif t == "reals" then return src.cost .. "x Tarnished Undermine Real"
    elseif t == "rep" then return src.faction .. " - " .. src.standing
    elseif t == "tier" then return (src.boss and (src.boss .. " - ") or "") .. "token: " .. src.token
    elseif t == "unknown" then return src.note or "Source not known yet"
    else return src.text or "" end
end

-- Full description of a source (slot view), includes where the activity is.
function ns.SourceText(src)
    if not src then return "Unknown source" end
    local t, gold = src.t, "|cffffd76b"
    if t == "drop" then return gold .. src.act .. "|r - " .. (src.boss or src.note or "boss not known yet")
    elseif t == "trash" then return gold .. src.act .. "|r - trash drop" .. (src.note and (" (" .. src.note .. ")") or "")
    elseif t == "quest" then
        local where = src.act ~= "Open World" and (gold .. src.act .. "|r - ") or ""
        return where .. "Quest: " .. src.quest .. (src.note and (" (" .. src.note .. ")") or "")
    elseif t == "t05" then return gold .. "Tier 0.5 questline|r" .. (src.note and (" - " .. src.note) or "")
    elseif t == "craft" then return gold .. src.prof .. "|r" .. (src.note and (" - " .. src.note) or "")
    elseif t == "reals" then return gold .. src.cost .. "x Tarnished Undermine Real|r - Pix Xizzix, Booty Bay"
    elseif t == "rep" then return gold .. src.faction .. "|r - " .. src.standing .. " (" .. src.act .. ")"
    elseif t == "pvp" then return gold .. src.act .. "|r - " .. src.text
    elseif t == "dmf" then return gold .. "Darkmoon Faire|r - " .. src.text
    elseif t == "tier" then
        local where = src.boss and (gold .. src.act .. "|r - " .. src.boss .. ": ") or (gold .. "Raid token|r: ")
        return where .. src.token .. (src.note and (" (" .. src.note .. ")") or "")
    elseif t == "unknown" then return gold .. "Raid|r - " .. (src.note or "source not known yet")
    else return gold .. (src.text or "") .. "|r" end
end

---------------------------------------------------------------------------
-- Spec registry and per-phase indexes
---------------------------------------------------------------------------
ns.specs = {}

ns.ITEMS = {} -- shared item catalog, filled by Data/Items.lua

-- Spec metadata (name, icon, slot labels) lives in Data/Specs.lua; guides are attached per source.
function ns:RegisterSpec(spec)
    spec.guides = spec.guides or {}
    tinsert(self.specs, spec)
    if not self.spec then self.spec = spec end
end

function ns:GetSpec(key)
    for _, spec in ipairs(self.specs) do
        if spec.key == key then return spec end
    end
end

-- guide = { phases = { ... }, author = "...", url = "..." }; one per (spec, source).
function ns:AddGuide(specKey, sourceKey, guide)
    local spec = self:GetSpec(specKey)
    if not spec or not ns.SOURCE_BY_KEY[sourceKey] then return end
    guide.spec, guide.source = spec, sourceKey
    for _, phase in ipairs(guide.phases) do
        phase.spec, phase.guide = spec, guide
    end
    spec.guides[sourceKey] = guide
end

-- Selected spec is remembered in the saved variables.
function ns:SetSpec(key)
    local spec = self:GetSpec(key)
    if not spec then return end
    self.spec = spec
    self.db.spec = key
end

-- Selected source key (saved); falls back to the first source.
function ns:GetSourceKey()
    local key = self.db and self.db.source
    if key and ns.SOURCE_BY_KEY[key] then return key end
    return ns.SOURCES[1].key
end

function ns:SetSource(key)
    if ns.SOURCE_BY_KEY[key] then self.db.source = key end
end

-- Guide shown for a spec: the selected source's, or the first source that has one.
function ns:GetGuide(spec)
    spec = spec or self.spec
    if not spec then return nil end
    local g = spec.guides[self:GetSourceKey()]
    if g then return g end
    for _, s in ipairs(ns.SOURCES) do
        if spec.guides[s.key] then return spec.guides[s.key] end
    end
end

-- Source actually shown for a spec (differs from the selection when that source has no guide).
function ns:GetSource(spec)
    local g = self:GetGuide(spec)
    return g and ns.SOURCE_BY_KEY[g.source] or ns.SOURCE_BY_KEY[self:GetSourceKey()]
end

function ns:GetPhases(spec)
    local g = self:GetGuide(spec)
    return g and g.phases or {}
end

-- Each spec remembers its own phase; default is the newest one.
function ns:GetPhase(spec)
    spec = spec or self.spec
    local phases = self:GetPhases(spec)
    local want = self.db and type(self.db.phase) == "table" and spec and self.db.phase[spec.key]
    for _, p in ipairs(phases) do
        if p.key == want then return p end
    end
    return phases[#phases]
end

-- Gear phases, in order; each guide's phases use these keys (a guide may lack one). UI: one header button each.
ns.PHASES = {
    { key = "p1", label = "Phase 0 - Pre-BiS",      desc = "Pre-raid gear: dungeons, crafting, reputation, PvP." },
    { key = "t1", label = "Phase 1 - Hyjal Summit", desc = "Phase 1 raids: Hyjal Summit, Onyxia's Lair and Barrow Deeps." },
}

-- The phase with this key in the shown guide, or nil when that guide has none.
function ns:FindPhase(key, spec)
    for _, p in ipairs(self:GetPhases(spec)) do
        if p.key == key then return p end
    end
end

function ns:SetPhase(key)
    if type(self.db.phase) ~= "table" then self.db.phase = {} end
    self.db.phase[self.spec.key] = key
end

---------------------------------------------------------------------------
-- Consumables: one list per (spec, source), Data/<Source>/Warrior<Spec>Consumables.lua.
-- Not tied to gear phases. Tiers follow the guide's own importance wording.
---------------------------------------------------------------------------
ns.CONS_TIERS = {
    high  = { label = "Highly important",   color = { 0.35, 0.95, 0.35 }, order = 1 },
    mid   = { label = "Mildly important",   color = { 1.00, 0.82, 0.25 }, order = 2 },
    minor = { label = "Minor optimization", color = { 1.00, 0.52, 0.32 }, order = 3 },
    alt   = { label = "Alternative",        color = { 0.55, 0.70, 0.85 }, order = 4 },
    situ  = { label = "Situational",        color = { 0.45, 0.85, 0.95 }, order = 5 },
    pick  = { label = "Recommended",        color = { 1.00, 0.50, 0.00 }, order = 6 },
    level = { label = "Leveling",           color = { 0.70, 0.66, 0.58 }, order = 7 },
    later = { label = "Not yet available",  color = { 0.55, 0.55, 0.55 }, order = 8 },
}

function ns.ConsTierLabel(rec)
    if rec.label then return rec.label end
    if rec.tier == "level" and rec.level then return "Level " .. rec.level end
    local t = ns.CONS_TIERS[rec.tier]
    return t and t.label or "?"
end

function ns.ConsTierColor(tier)
    local t = ns.CONS_TIERS[tier]
    if t then return t.color[1], t.color[2], t.color[3] end
    return 0.8, 0.8, 0.8
end

-- Guide lists other than gear: kind = "consumables" | "enchants" (the same tiers serve both).
-- list = { url, author, updated, credit, groups = { { key, label, note, checklist, cats = { { key, label, limit,
--   info, gear = SLOT, items = { { id, "Name", tier, spell = true, type = "...", note = "...", effect = "...",
--   level = n, label = "badge text" }, ... } } } } } }
function ns:AddList(kind, specKey, sourceKey, list)
    local spec = self:GetSpec(specKey)
    if not spec or not ns.SOURCE_BY_KEY[sourceKey] then return end
    list.spec, list.source, list.kind = spec, sourceKey, kind
    spec.lists = spec.lists or {}
    spec.lists[kind] = spec.lists[kind] or {}
    spec.lists[kind][sourceKey] = list
end
function ns:AddConsumables(specKey, sourceKey, list) self:AddList("consumables", specKey, sourceKey, list) end
function ns:AddEnchants(specKey, sourceKey, list) self:AddList("enchants", specKey, sourceKey, list) end

---------------------------------------------------------------------------
-- Talent builds: Data/<Source>/Warrior<Spec>Talents.lua (format in the Wowhead Protection file),
-- talents from the shared tree catalog in Data/Talents.lua (ns.TALENTS, keyed by spell id).
---------------------------------------------------------------------------
function ns:AddTalents(specKey, sourceKey, list)
    for _, g in ipairs(list.groups) do
        for _, b in ipairs(g.builds) do
            b.group, b.ranks, b.split, b.total, b.levels = g, {}, { 0, 0, 0 }, 0, {}
            for i = 1, #b.points, 2 do
                local id, r = b.points[i], b.points[i + 1]
                b.ranks[id] = r
                b.total = b.total + r
                local t = ns.TALENTS[id]
                if t then b.split[t.tree] = b.split[t.tree] + r end
            end
            for i, id in ipairs(b.order or {}) do
                b.levels[id] = b.levels[id] or {}
                tinsert(b.levels[id], i + 9) -- first talent point at level 10
            end
        end
    end
    self:AddList("talents", specKey, sourceKey, list)
end

local talentAt -- "tree:row:col" -> spell id of our catalog
-- The player's talents in catalog terms, matched by talent tab, tier and column.
-- Returns ranks (id -> rank), split { arms, fury, prot }, where (id -> { tab, index }), known (API available).
function ns.PlayerTalents()
    local ranks, split, where = {}, { 0, 0, 0 }, {}
    local numTabs, numTalents, info = _G.GetNumTalentTabs, _G.GetNumTalents, _G.GetTalentInfo
    if not (numTabs and numTalents and info) or (numTabs() or 0) == 0 then return ranks, split, where, false end
    if not talentAt then
        talentAt = {}
        for id, t in pairs(ns.TALENTS) do talentAt[t.tree .. ":" .. t.row .. ":" .. t.col] = id end
    end
    for tab = 1, math.min(numTabs(), 3) do
        for i = 1, numTalents(tab) or 0 do
            local name, _, tier, column, rank = info(tab, i)
            if name then
                rank = rank or 0
                split[tab] = split[tab] + rank
                local id = talentAt[tab .. ":" .. (tier or 0) .. ":" .. (column or 0)]
                if id then
                    ranks[id] = rank
                    where[id] = { tab = tab, index = i }
                end
            end
        end
    end
    return ranks, split, where, true
end

-- have = the build's points you already have, off = your points the build does not use.
function ns.TalentMatch(build, ranks)
    local have, off = 0, 0
    for id in pairs(ns.TALENTS) do
        local want, got = build.ranks[id] or 0, ranks[id] or 0
        have = have + math.min(want, got)
        if got > want then off = off + got - want end
    end
    return have, off
end

-- The guide's next talent point you have not taken yet: id, rank it brings, level in the guide's order.
function ns.NextTalent(build, ranks)
    local need = {}
    for i, id in ipairs(build.order or {}) do
        need[id] = (need[id] or 0) + 1
        if (ranks[id] or 0) < need[id] then return id, need[id], i + 9 end
    end
end

---------------------------------------------------------------------------
-- Stat priorities: Data/<Source>/Warrior<Spec>Stats.lua (format in the Wowhead Protection file).
-- ns.STATS = every stat the guides name: label, icon, percent or not, and how to read the character's own value.
-- Every read is guarded: a value the client cannot give is nil and the UI leaves it out.
---------------------------------------------------------------------------
local function Pack(ok, ...)
    if ok then return ... end
end
local function Call(name, ...)
    local f = _G[name]
    if type(f) == "function" then return Pack(pcall(f, ...)) end
end
local function RatingBonus(crName)
    local cr = _G[crName]
    if cr then return Call("GetCombatRatingBonus", cr) end
end
local function AddUp(a, b)
    if a or b then return (tonumber(a) or 0) + (tonumber(b) or 0) end
end
local function UnitStatValue(i) return select(2, Call("UnitStat", "player", i)) end

ns.STATS = {
    stamina     = { name = "Stamina", icon = "Spell_Holy_WordFortitude", read = function() return UnitStatValue(3) end },
    strength    = { name = "Strength", icon = "Spell_Nature_Strength", read = function() return UnitStatValue(1) end },
    agility     = { name = "Agility", icon = "Spell_Holy_BlessingOfAgility", read = function() return UnitStatValue(2) end },
    ap          = { name = "Attack Power", icon = "Ability_Warrior_BattleShout", read = function()
        local base, pos, neg = Call("UnitAttackPower", "player")
        if base then return base + (pos or 0) + (neg or 0) end
    end },
    hit         = { name = "Hit Chance", icon = "Ability_Marksmanship", pct = true, read = function()
        return AddUp(Call("GetHitModifier"), RatingBonus("CR_HIT_MELEE"))
    end },
    spellhit    = { name = "Spell Hit", icon = "Spell_Nature_Reincarnation", pct = true, read = function()
        return AddUp(Call("GetSpellHitModifier"), RatingBonus("CR_HIT_SPELL"))
    end },
    expertise   = { name = "Expertise", icon = "Ability_Warrior_WeaponMastery", pct = true, read = function()
        return Call("GetExpertisePercent") or Call("GetExpertise")
    end },
    crit        = { name = "Critical Strike", icon = "Ability_CriticalStrike", pct = true, read = function()
        return Call("GetCritChance")
    end },
    haste       = { name = "Haste", icon = "Spell_Nature_Bloodlust", pct = true, read = function()
        return Call("GetMeleeHaste") or Call("GetHaste")
    end },
    weaponskill = { name = "Weapon Skill", icon = "INV_Sword_27", read = function()
        local base, mod = Call("UnitAttackBothHands", "player")
        if base then return base + (mod or 0) end
    end },
    weapondps   = { name = "Weapon DPS", icon = "INV_Axe_09" },
    defense     = { name = "Defense", icon = "Ability_Warrior_DefensiveStance", read = function()
        local base, mod = Call("UnitDefense", "player")
        if not base then base, mod = Call("UnitDefenseSkill", "player") end
        if base then return base + (mod or 0) end
    end },
    armor       = { name = "Armor", icon = "Spell_Holy_DevotionAura", read = function()
        return select(2, Call("UnitArmor", "player"))
    end },
    dodge       = { name = "Dodge", icon = "Spell_Nature_Invisibilty", pct = true, read = function()
        return Call("GetDodgeChance")
    end },
    parry       = { name = "Parry", icon = "Ability_Parry", pct = true, read = function()
        return Call("GetParryChance")
    end },
    avoidance   = { name = "Dodge + Parry", icon = "Ability_Rogue_Feint", pct = true, read = function()
        local d, p = Call("GetDodgeChance"), Call("GetParryChance")
        if d and p then return d + p end
    end },
    blockchance = { name = "Block Chance", icon = "Ability_Defend", pct = true, read = function()
        return Call("GetBlockChance")
    end },
    blockvalue  = { name = "Block Value", icon = "INV_Shield_05", read = function()
        return Call("GetShieldBlock")
    end },
}

function ns:AddStats(specKey, sourceKey, list)
    for _, p in ipairs(list.priorities) do
        for i, e in ipairs(p.stats) do e.key, e.label, e.pos = e[1], e[2], i end
    end
    for _, c in ipairs(list.caps or {}) do c.key, c.value, c.label = c[1], c[2], c[3] end
    self:AddList("stats", specKey, sourceKey, list)
end

-- The character's own value of a stat (buffs included), or nil when the client cannot give it.
function ns.PlayerStat(key)
    local s = ns.STATS[key]
    if not (s and s.read) then return nil end
    local ok, v = pcall(s.read)
    if ok and type(v) == "number" then return v end
end

-- 6.5 -> "6.5%", 8 -> "8%", 7.254 -> "7.25%", 440 -> "440"
function ns.FormatStat(key, v)
    local s = ns.STATS[key]
    local txt = format("%.2f", v):gsub("0+$", ""):gsub("%.$", "")
    return txt .. ((s and s.pct) and "%" or "")
end

-- Whether a value reaches a cap (small slack for rounding in the client's numbers).
function ns.StatReached(v, cap) return type(v) == "number" and v >= cap - 0.005 end

-- List shown for a spec: the selected source's, or the first source that has one.
function ns:GetList(kind, spec)
    spec = spec or self.spec
    local all = spec and spec.lists and spec.lists[kind]
    if not all then return nil end
    if all[self:GetSourceKey()] then return all[self:GetSourceKey()] end
    for _, s in ipairs(ns.SOURCES) do
        if all[s.key] then return all[s.key] end
    end
end

-- Raid checklist (consumables): per spec, item id -> true / false chosen by the player (stars in the list).
-- Unset = the guide's default: in a group marked `checklist = true` its "high" items,
-- or with `checklist = "<tier>"` the items of that tier (for guides without importance ratings).
local function ChecklistDefaults(list)
    if list._defaults then return list._defaults end
    local d = {}
    for _, g in ipairs(list.groups) do
        if g.checklist then
            local want = g.checklist == true and "high" or g.checklist
            for _, cat in ipairs(g.cats) do
                for _, e in ipairs(cat.items) do
                    if e[3] == want then d[e[1]] = true end
                end
            end
        end
    end
    list._defaults = d
    return d
end

local function ChecklistStore(spec, create)
    if type(ns.db.checklist) ~= "table" then ns.db.checklist = {} end
    local t = ns.db.checklist[spec.key]
    if not t and create then
        t = {}
        ns.db.checklist[spec.key] = t
    end
    return t
end

function ns:IsChecklisted(list, id)
    local t = ChecklistStore(list.spec)
    local v = t and t[id]
    if v ~= nil then return v end
    return ChecklistDefaults(list)[id] == true
end

function ns:SetChecklisted(list, id, on)
    local t = ChecklistStore(list.spec, true)
    if on == (ChecklistDefaults(list)[id] == true) then t[id] = nil else t[id] = on end
end

function ns:ResetChecklist(spec)
    if type(ns.db.checklist) == "table" then ns.db.checklist[spec.key] = nil end
end

-- Bag and bank counts (bank count excludes what is in the bags).
function ns.ItemCounts(id)
    if not ns.GetItemCount then return 0, 0 end
    local bags = ns.GetItemCount(id) or 0
    local total = ns.GetItemCount(id, true) or bags
    return bags, max(total - bags, 0)
end

local function IsTop(rec)
    local r = ns.RANKS[rec.rank]
    return (r and r.top) or rec.sets ~= nil
end
ns.IsTop = IsTop

local function PlayerFaction()
    local f = _G.UnitFactionGroup and _G.UnitFactionGroup("player")
    return f == "Horde" and "Horde" or "Alliance"
end

-- Builds (once per phase and faction) lookups by item and by activity.
-- Slot entries with `horde = <id>` / `alliance = <id>` are swapped to the twin for that faction;
-- faction-only items with no twin are left out for the other faction.
function ns:GetIndex(phase)
    phase = phase or self:GetPhase()
    if not phase then return nil end
    local faction = PlayerFaction()
    phase._index = phase._index or {}
    if phase._index[faction] then return phase._index[faction] end

    local twinKey = faction == "Horde" and "horde" or "alliance"
    local swap = {}
    for _, list in pairs(phase.slots) do
        for _, e in ipairs(list) do
            if e[twinKey] then swap[e[1]] = e[twinKey] end
        end
    end

    local items = ns.ITEMS
    local setsOf = {}
    for _, set in ipairs(phase.sets or {}) do
        for _, v in pairs(set.items) do
            local list = type(v) == "table" and v or { v }
            for _, rawId in ipairs(list) do
                local id = swap[rawId] or rawId
                setsOf[id] = setsOf[id] or {}
                local seen = false
                for _, s in ipairs(setsOf[id]) do if s == set then seen = true end end
                if not seen then tinsert(setsOf[id], set) end
            end
        end
    end

    local idx = { byItem = {}, byAct = {}, bySlot = {}, byToken = {}, swap = swap }
    for slotIndex, slot in ipairs(ns.SLOT_ORDER) do
        local list = {}
        idx.bySlot[slot] = list
        for pos, e in ipairs(phase.slots[slot] or {}) do
            local id = swap[e[1]] or e[1]
            local it = items[id] or {}
            if it.side and it.side ~= faction then
                -- other faction's item without a twin: skip it
            else
            local rec = {
                id = id, rank = e[2], label = e.label, tags = e.tags, note = e.note or it.note, side = it.side,
                slot = slot, slotIndex = slotIndex, pos = pos,
                name = it.name or ("item:" .. id), src = it.src, sets = setsOf[id],
            }
            tinsert(list, rec)
            idx.byItem[id] = idx.byItem[id] or {}
            tinsert(idx.byItem[id], rec)
            local tokenId = rec.src and rec.src.tokenId
            if tokenId then
                idx.byToken[tokenId] = idx.byToken[tokenId] or {}
                tinsert(idx.byToken[tokenId], rec)
            end
            local act = rec.src and rec.src.act or "Other"
            idx.byAct[act] = idx.byAct[act] or {}
            tinsert(idx.byAct[act], rec)
            end
        end
    end

    for _, list in pairs(idx.byAct) do
        tsort(list, function(a, b)
            local ta, tb = IsTop(a), IsTop(b)
            if ta ~= tb then return ta end
            local ra, rb = ns.RankOrder(a.rank), ns.RankOrder(b.rank)
            if ra ~= rb then return ra < rb end
            if a.slotIndex ~= b.slotIndex then return a.slotIndex < b.slotIndex end
            return a.pos < b.pos
        end)
    end

    phase._index[faction] = idx
    return idx
end

-- Ordered activity list per category: { {cat=, label=, acts={name,...}}, ... }
function ns:GetActivityGroups()
    local idx = self:GetIndex()
    local groups = {}
    for _, cat in ipairs(ns.CATEGORIES) do
        local acts = {}
        for name in pairs(idx.byAct) do
            local meta = ns.ACTIVITIES[name]
            if (meta and meta.cat or "craft") == cat.key then tinsert(acts, name) end
        end
        tsort(acts, function(a, b)
            local oa = ns.ACTIVITIES[a] and ns.ACTIVITIES[a].order or 99
            local ob = ns.ACTIVITIES[b] and ns.ACTIVITIES[b].order or 99
            if oa ~= ob then return oa < ob end
            return a < b
        end)
        if #acts > 0 then tinsert(groups, { cat = cat.key, label = cat.label, acts = acts }) end
    end
    return groups
end

-- Activities that belong to the instance the player is in.
function ns:ActivitiesForInstance(instanceName)
    if not instanceName then return {} end
    local want = lower(instanceName)
    local idx = self:GetIndex()
    local out = {}
    for name, meta in pairs(ns.ACTIVITIES) do
        if idx.byAct[name] then
            local hit = lower(name) == want
            for _, n in ipairs(meta.instance or {}) do
                if lower(n) == want then hit = true end
            end
            if hit then tinsert(out, name) end
        end
    end
    tsort(out, function(a, b) return (ns.ACTIVITIES[a].order or 0) < (ns.ACTIVITIES[b].order or 0) end)
    return out
end

-- What the player currently wears for a slot key: list of item ids.
function ns.EquippedIn(slot)
    local out = {}
    for _, inv in ipairs(ns.SLOTS[slot].inv) do
        local id = _G.GetInventoryItemID("player", inv)
        if id then tinsert(out, id) end
    end
    return out
end

-- Short phase name for badges: "Phase 1" -> "P1".
function ns.PhaseShort(phase)
    local s = (phase.name or phase.key):gsub("^Phase ", "P")
    return s
end

-- An item that is not on the selected phase's list may be on a later one (gear the player has outgrown
-- the list with). Returns its best record in the nearest later phase that lists it (optionally only for
-- one slot), and that phase; nil when no later phase lists it.
function ns:LaterPhaseRec(id, slot, spec)
    spec = spec or self.spec
    local current, after = self:GetPhase(spec), false
    for _, p in ipairs(self:GetPhases(spec)) do
        if after then
            local idx, best = self:GetIndex(p), nil
            for _, rec in ipairs(idx and idx.byItem[id] or {}) do
                if (not slot or rec.slot == slot) and (not best or ns.RankOrder(rec.rank) < ns.RankOrder(best.rank)) then
                    best = rec
                end
            end
            if best then return best, p end
        elseif p == current then
            after = true
        end
    end
end

-- True when every item worn in the slot is off the selected phase's list but a top pick of a later phase,
-- so suggesting this phase's items for the slot makes no sense.
function ns:SlotOutgrown(slot)
    local idx, worn = self:GetIndex(), ns.EquippedIn(slot)
    if #worn < #ns.SLOTS[slot].inv then return false end
    for _, id in ipairs(worn) do
        if idx.byItem[id] then return false end
        local rec = self:LaterPhaseRec(id, slot)
        if not (rec and IsTop(rec)) then return false end
    end
    return true
end

-- "equipped" | "bags" | "bank" | nil
function ns.OwnedState(id)
    if ns.IsEquippedItem and ns.IsEquippedItem(id) then return "equipped" end
    if ns.GetItemCount then
        if (ns.GetItemCount(id) or 0) > 0 then return "bags" end
        if (ns.GetItemCount(id, true) or 0) > 0 then return "bank" end
    end
end

function ns.SetNames(rec, short)
    if not rec.sets then return nil end
    local parts = {}
    for _, set in ipairs(rec.sets) do
        local c = set.color or { 1, 1, 1 }
        tinsert(parts, "|c" .. Hex(c[1], c[2], c[3]) .. (short and set.short or set.name) .. "|r")
    end
    return table.concat(parts, short and " " or ", ")
end

---------------------------------------------------------------------------
-- Item tooltip lines (any item tooltip in the game: bags, loot, AH, Dungeon Journal...)
---------------------------------------------------------------------------
local function AddTooltipLines(tooltip, id)
    if not (ns.db and ns.db.tooltip) or not id or not ns.spec then return end
    local owner = tooltip.GetOwner and tooltip:GetOwner()
    if owner and owner.fbisRow then return end -- our own window adds a richer block itself
    -- one line per spec that lists the item; the selected spec first, others dimmed
    local added = false
    local function AddFor(spec, dim)
        -- the selected phase first; an item missing there is looked up in the later phases ("P1 BiS")
        local current, after, hits, viaToken, later = ns:GetPhase(spec), false, nil, false, nil
        for _, p in ipairs(ns:GetPhases(spec)) do
            if p == current then after = true end
            if after then
                local idx = ns:GetIndex(p)
                if idx then
                    -- a tier token (e.g. Corrupted Helm of the Harbinger) shows the pieces it turns into
                    hits, viaToken = idx.byItem[id], false
                    if not hits and idx.byToken then hits, viaToken = idx.byToken[id], true end
                end
                if hits then
                    if p ~= current then later = p end
                    break
                end
            end
        end
        if not hits then return end
        for _, rec in ipairs(hits) do
            local r, g, b = ns.RankColor(rec.rank)
            local right = "|c" .. Hex(r, g, b) .. ns.RankLabel(rec) .. "|r"
            if later then right = "|cff999999" .. ns.PhaseShort(later) .. "|r " .. right end
            local sets = ns.SetNames(rec, true)
            if sets then right = right .. "  " .. sets end
            local left = spec.short .. " BiS: " .. ns.SlotLabel(rec.slot, spec)
            if viaToken then left = left .. " (" .. rec.name .. ")" end
            if dim then
                tooltip:AddDoubleLine(left, right, 0.75, 0.65, 0.45)
            else
                tooltip:AddDoubleLine(left, right, 1, 0.8, 0.33)
            end
            added = true
        end
    end
    AddFor(ns.spec, false)
    for _, spec in ipairs(ns.specs) do
        if spec ~= ns.spec and spec.class == ns.spec.class then AddFor(spec, true) end
    end
    if added then tooltip:Show() end
end

local function HookTooltips()
    local TDP = _G.TooltipDataProcessor
    if TDP and TDP.AddTooltipPostCall and _G.Enum and _G.Enum.TooltipDataType then
        TDP.AddTooltipPostCall(_G.Enum.TooltipDataType.Item, function(tooltip, data)
            local id = data and data.id
            if type(id) ~= "number" then return end
            if type(_G.issecretvalue) == "function" and _G.issecretvalue(id) then return end
            if tooltip == _G.GameTooltip or tooltip == _G.ItemRefTooltip then
                AddTooltipLines(tooltip, id)
            end
        end)
        return
    end
    local function OnSetItem(tooltip)
        local _, link = tooltip:GetItem()
        local id = link and tonumber(link:match("item:(%d+)"))
        AddTooltipLines(tooltip, id)
    end
    for _, tt in ipairs({ _G.GameTooltip, _G.ItemRefTooltip }) do
        if tt and tt.HookScript then pcall(tt.HookScript, tt, "OnTooltipSetItem", OnSetItem) end
    end
end

---------------------------------------------------------------------------
-- "You entered a dungeon" hint
---------------------------------------------------------------------------
local lastInstance

local function InstanceHint()
    local name, itype = _G.GetInstanceInfo()
    if itype ~= "party" and itype ~= "raid" then lastInstance = nil return end
    if name == lastInstance then return end
    lastInstance = name
    ns.currentActivities = ns:ActivitiesForInstance(name)
    if not ns.db.notify or #ns.currentActivities == 0 then return end
    local idx = ns:GetIndex()
    for _, act in ipairs(ns.currentActivities) do
        local list = idx.byAct[act]
        local tops = {}
        for _, rec in ipairs(list) do
            if IsTop(rec) and ns.OwnedState(rec.id) ~= "equipped" and not ns:SlotOutgrown(rec.slot) then
                tinsert(tops, rec.name .. " (" .. ns.SlotLabel(rec.slot) .. ")")
            end
        end
        local msg = format("%s |cffffd76b%s|r: %d item(s) on your %s list.", ns.PREFIX, act, #list, ns.spec.short)
        if #tops > 0 then msg = msg .. " |cffff8000Top picks:|r " .. table.concat(tops, ", ") .. "." end
        print(msg .. " |cff999999/codex here|r")
    end
end

function ns:CurrentInstanceActivities()
    local name, itype = _G.GetInstanceInfo()
    if itype ~= "party" and itype ~= "raid" then return {} end
    return self:ActivitiesForInstance(name)
end

---------------------------------------------------------------------------
-- Boot
---------------------------------------------------------------------------
local DEFAULTS = { section = "gear", tab = "slot", slot = "HEAD", set = "balanced", notify = true, tooltip = true, topOnly = false,
    source = "wowhead" }

local ev = CreateFrame("Frame")
ev:RegisterEvent("ADDON_LOADED")
ev:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 ~= ADDON_NAME then return end
        self:UnregisterEvent("ADDON_LOADED")
        _G.CodexOfBattleDB = _G.CodexOfBattleDB or {}
        ns.db = _G.CodexOfBattleDB
        for k, v in pairs(DEFAULTS) do
            if ns.db[k] == nil then ns.db[k] = v end
        end
        if type(ns.db.phase) ~= "table" then ns.db.phase = {} end
        if ns.db.spec and ns:GetSpec(ns.db.spec) then ns.spec = ns:GetSpec(ns.db.spec) end
        HookTooltips()
        self:RegisterEvent("PLAYER_ENTERING_WORLD")
        self:RegisterEvent("ZONE_CHANGED_NEW_AREA")
    else
        -- give the client a moment to settle the instance info after a loading screen
        if C_Timer and C_Timer.After then C_Timer.After(3, InstanceHint) else InstanceHint() end
    end
end)

---------------------------------------------------------------------------
-- Slash commands, key binding, addon compartment
---------------------------------------------------------------------------
_G.BINDING_HEADER_CODEXOFBATTLE = "Codex of Battle"
_G.BINDING_NAME_CODEXOFBATTLE_TOGGLE = "Toggle Codex of Battle"

function _G.CodexOfBattle_Toggle()
    if ns.UI then ns.UI:Toggle() end
end

function _G.CodexOfBattle_OnAddonCompartmentClick()
    _G.CodexOfBattle_Toggle()
end

function _G.CodexOfBattle_OnAddonCompartmentEnter(_, button)
    local tt = _G.GameTooltip
    tt:SetOwner(button or UIParent, "ANCHOR_LEFT")
    tt:SetText("Codex of Battle")
    tt:AddLine("Click to open the warrior's codex.", 1, 1, 1)
    tt:Show()
end

function _G.CodexOfBattle_OnAddonCompartmentLeave()
    _G.GameTooltip:Hide()
end

local function OnOff(v) return v and "|cff33ff33on|r" or "|cffff5555off|r" end

SLASH_CODEXOFBATTLE1 = "/codex"
SLASH_CODEXOFBATTLE2 = "/cob"
SlashCmdList.CODEXOFBATTLE = function(msg)
    msg = lower(msg or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if msg == "" then
        ns.UI:Toggle()
    elseif msg == "here" then
        ns.UI:OpenHere()
    elseif msg == "gear" then
        ns.UI:SetSection("gear")
    elseif msg == "consumables" or msg == "cons" then
        ns.UI:SetSection("consumables")
    elseif msg == "enchants" or msg == "ench" then
        ns.UI:SetSection("enchants")
    elseif msg == "talents" or msg == "tal" then
        ns.UI:SetSection("talents")
    elseif msg == "stats" or msg == "stat" then
        ns.UI:SetSection("stats")
    elseif msg == "notify" then
        ns.db.notify = not ns.db.notify
        print(ns.PREFIX .. " dungeon hints: " .. OnOff(ns.db.notify))
    elseif msg == "tooltip" then
        ns.db.tooltip = not ns.db.tooltip
        print(ns.PREFIX .. " item tooltip lines: " .. OnOff(ns.db.tooltip))
    elseif msg == "prot" or msg == "arms" or msg == "fury" then
        for _, spec in ipairs(ns.specs) do
            if lower(spec.short) == msg then ns:SetSpec(spec.key) end
        end
        print(ns.PREFIX .. " spec: " .. ns.spec.name)
        if ns.UI.frame and ns.UI.frame:IsShown() then ns.UI:Refresh(true) end
    elseif msg == "source" or msg == "wowhead" or msg == "wh" or msg == "icyveins" or msg == "iv" or msg == "icy" then
        local want = (msg == "wowhead" or msg == "wh") and "wowhead" or (msg ~= "source" and "icyveins") or nil
        if not want then -- cycle
            local cur = ns:GetSourceKey()
            for i, s in ipairs(ns.SOURCES) do
                if s.key == cur then want = ns.SOURCES[i % #ns.SOURCES + 1].key break end
            end
        end
        ns:SetSource(want)
        local shown = ns:GetSource()
        local msgOut = ns.PREFIX .. " source: " .. ns.SOURCE_BY_KEY[want].name
        if shown.key ~= want then msgOut = msgOut .. " (no " .. ns.spec.name .. " guide - showing " .. shown.name .. ")" end
        print(msgOut)
        if ns.UI.frame and ns.UI.frame:IsShown() then ns.UI:Refresh(true) end
    elseif msg == "reset" then
        ns.db.pos = nil
        if ns.UI.frame then ns.UI:RestorePosition() end
        print(ns.PREFIX .. " window position reset.")
    else
        print(ns.PREFIX .. " commands:")
        print("  /codex (or /cob) - open or close the window")
        print("  /codex gear | consumables | enchants | talents | stats - open a section (or click its tab on the left)")
        print("  /codex here - show what drops for you in the current dungeon")
        print("  /codex prot | arms | fury - switch spec (or click the spec icon in the window)")
        print("  /codex wowhead | icyveins - switch the guide source (or click the source logo; /codex source cycles)")
        print("  /codex notify - dungeon entry hint in chat (" .. OnOff(ns.db.notify) .. ")")
        print("  /codex tooltip - BiS lines on item tooltips (" .. OnOff(ns.db.tooltip) .. ")")
        print("  /codex reset - reset the window position")
    end
end
