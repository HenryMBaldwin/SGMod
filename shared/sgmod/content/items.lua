--- The game's items as plain tables, read from the game at runtime and cached.

local arguments = require("sgmod.core.arguments")
local deities = require("sgmod.content.deities")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Items = {}

---@alias SG.ItemKind "seed"|"blessing"|"minor_blessing"|"weapon_mastery"|"relic"|"calling"|"attribute"|"weapon"|"class"|string

---@class SG.Item
---@field id string The tag without its Item.<Kind>. prefix, or the asset name when there is no tag.
---@field kind SG.ItemKind
---@field tag string?
---@field name string?
---@field description string? Raw text, including the game's markup such as <Math>17+3*{l}</>.
---@field deity_tag string? Such as "Gameplay.Prayer.Matriarch".
---@field deity string? The deity's id in sg.content.deities, such as "matriarch".
---@field rarity "common"|"rare"|"legendary"|string|nil Nil for weapons and classes.
---@field price number?
---@field path string Full object path.
---@field object any The game's item asset.

-- Keyed by lowercase family: gameplay tags compare case-insensitively, and some blessings use Item.blessing.
local KIND_BY_TAG_FAMILY = {}
for kind, family in pairs(game_paths.item_families) do
    KIND_BY_TAG_FAMILY[family:lower()] = kind
end

local KIND_BY_CLASS = {
    [game_paths.short_name(game_paths.classes.weapon_asset)] = "weapon",
    [game_paths.short_name(game_paths.classes.class_asset)] = "class",
}

local RARITY_NAMES = { [0] = "common", [1] = "rare", [2] = "legendary" }

local catalog
local reported_failure = false

local function text_of(read)
    local value = util.safe(read)
    if value == nil or value == "" or value == "None" then
        return nil
    end
    return value
end

local function snake_case(name)
    return (name:gsub("(%l)(%u)", "%1_%2"):lower())
end

local function object_path(object)
    local full_name = util.safe(function()
        return object:GetFullName()
    end)
    return full_name and full_name:match("^%S+ (.+)$") or full_name or util.name(object) or "?"
end

local function new_entry(object)
    local tag = text_of(function()
        return object.ItemTag.TagName:ToString()
    end)
    local family, rest, mod_kind = nil, nil, nil
    if tag then
        family, rest = tag:match("^Item%.([^.]+)%.(.+)$")
        local kind, id = require("sgmod.register.kinds").of_tag(tag)
        if kind then
            mod_kind, rest = kind, id
        end
    end
    local rarity_value = util.safe(function()
        return object.ItemRarity
    end)
    local deity_tag = text_of(function()
        return object.PrayerTag.TagName:ToString()
    end)
    return {
        id = rest or tag or util.name(object) or "?",
        kind = mod_kind
            or KIND_BY_CLASS[util.class_name(object) or ""]
            or (family and (KIND_BY_TAG_FAMILY[family:lower()] or snake_case(family)))
            or "unknown",
        tag = tag,
        name = text_of(function()
            return object.ItemName:ToString()
        end),
        description = text_of(function()
            return object.ItemDescription:ToString()
        end),
        deity_tag = deity_tag,
        deity = deity_tag and deities.by_tag(deity_tag) and deities.by_tag(deity_tag).id or nil,
        rarity = rarity_value ~= nil and (RARITY_NAMES[rarity_value] or tostring(rarity_value)) or nil,
        price = util.safe(function()
            return object.Price
        end),
        path = object_path(object),
        object = object,
    }
end

local function game_items(player_state)
    local library = StaticFindObject(game_paths.objects.item_library)
    if not util.valid(library) then
        return nil, "NG_ItemBlueprintFunctionLibrary default object not found"
    end
    local ok, result = pcall(function()
        ---@diagnostic disable-next-line: undefined-field
        return library:GetItems(player_state, {}, {}, false, true)
    end)
    if not ok then
        return nil, "GetItems raised: " .. tostring(result)
    end
    local objects = util.list(result)
    if #objects == 0 then
        return nil, "GetItems returned no items"
    end
    return objects
end

local function index(built, entry)
    built.entries[#built.entries + 1] = entry
    built.by_kind[entry.kind] = built.by_kind[entry.kind] or {}
    table.insert(built.by_kind[entry.kind], entry)
    built.by_kind_id[entry.kind .. ":" .. entry.id] = entry
    if entry.tag then
        built.by_tag[entry.tag] = entry
    end
    built.by_path[entry.path] = entry
    local address = util.address(entry.object)
    if address then
        built.by_address[address] = entry
    end
end

local function remove_from(list, entry)
    for i, existing in ipairs(list or {}) do
        if existing == entry then
            table.remove(list, i)
            return
        end
    end
end

local function unindex(built, entry)
    remove_from(built.entries, entry)
    remove_from(built.by_kind[entry.kind], entry)
    built.by_kind_id[entry.kind .. ":" .. entry.id] = nil
    if entry.tag then
        built.by_tag[entry.tag] = nil
    end
    built.by_path[entry.path] = nil
    local address = util.address(entry.object)
    if address then
        built.by_address[address] = nil
    end
    built.runtime[entry] = nil
end

-- Whether an item registered at runtime is still in the game's item pool under its tag.
local function still_registered(entry)
    local manager = require("sgmod.find").first(game_paths.short_name(game_paths.classes.asset_manager))
    if not manager or not entry.tag then
        return false
    end
    local found = util.safe(function()
        return manager.ItemMap:Find({ TagName = FName(entry.tag) })
    end)
    found = found and util.unwrap(found)
    return util.valid(found) and util.address(found) == util.address(entry.object)
end

local function build(player_state)
    local objects, err = game_items(player_state)
    if not objects then
        return nil, err
    end
    local built =
        { entries = {}, by_kind = {}, by_tag = {}, by_path = {}, by_address = {}, by_kind_id = {}, runtime = {} }
    for _, object in ipairs(objects) do
        index(built, new_entry(object))
    end
    return built
end

local scanned_this_frame = false

-- Whether this frame may call GetItems; the first call each frame claims it.
local function claim_scan()
    if scanned_this_frame then
        return false
    end
    scanned_this_frame = true
    require("sgmod.core.frames").next(function()
        scanned_this_frame = false
    end)
    return true
end

local function ensure_catalog()
    if catalog then
        return catalog
    end
    local player_state = require("sgmod.player").state()
    if not player_state then
        return nil
    end
    local built, err = build(player_state)
    if not built then
        if not reported_failure then
            reported_failure = true
            log.core:warn("item catalog: %s", err)
        end
        return nil
    end
    catalog = built
    claim_scan()
    return catalog
end

-- Adds items other mods registered since the catalog was built. Runs at most once per frame.
local function refresh(built)
    if not claim_scan() then
        return false
    end
    local objects = game_items(require("sgmod.player").state())
    if not objects then
        return false
    end
    local present, added = {}, false
    for _, object in ipairs(objects) do
        local address = util.address(object)
        if address then
            present[address] = true
            if not built.by_address[address] then
                local entry = new_entry(object)
                index(built, entry)
                built.runtime[entry] = true
                added = true
            end
        end
    end
    for entry in pairs(built.runtime) do
        if not present[util.address(entry.object)] then
            unindex(built, entry)
        end
    end
    return added
end

-- Looks a key up in one of the catalog's indexes, rescanning the game's items once on a miss.
-- Items registered at runtime are checked against the game's item pool, since their mod may have removed them.
local function lookup(index_name, key)
    local built = ensure_catalog()
    if not built or key == nil then
        return nil
    end
    local found = built[index_name][key]
    if found ~= nil and built.runtime[found] and not still_registered(found) then
        unindex(built, found)
        found = nil
    end
    if found == nil and refresh(built) then
        found = built[index_name][key]
    end
    return found
end

local function cell(value)
    local text = tostring(value or ""):gsub("[\t\r\n]", " ")
    return text
end

local function copy(list)
    local result = {}
    for i, value in ipairs(list or {}) do
        result[i] = value
    end
    return result
end

--- Whether the catalog has been built. Building needs the local player.
---@return boolean
function Items.ready()
    return ensure_catalog() ~= nil
end

--- Every item, including items other mods registered. Empty before the local player exists.
---@return SG.Item[]
function Items.all()
    local built = ensure_catalog()
    if built then
        refresh(built)
    end
    return copy(built and built.entries)
end

--- Every item of one kind, such as "seed".
---@param kind SG.ItemKind
---@return SG.Item[]
function Items.of_kind(kind)
    arguments.check("sg.content.items.of_kind", "kind", kind, "string")
    local built = ensure_catalog()
    if built then
        refresh(built)
    end
    return copy(built and built.by_kind[kind])
end

--- One item by kind and id, such as get("seed", "KillHeal"), or nil.
---@param kind SG.ItemKind
---@param id string
---@return SG.Item?
---@overload fun(kind: "seed", id: SG.SeedId|string): SG.Item?
---@overload fun(kind: "blessing", id: SG.BlessingId|string): SG.Item?
---@overload fun(kind: "calling", id: SG.CallingId|string): SG.Item?
---@overload fun(kind: "weapon_mastery", id: SG.WeaponMasteryId|string): SG.Item?
---@overload fun(kind: "relic", id: SG.RelicId|string): SG.Item?
---@overload fun(kind: "attribute", id: SG.AttributeId|string): SG.Item?
---@overload fun(kind: "weapon", id: SG.WeaponId|string): SG.Item?
---@overload fun(kind: "class", id: SG.ClassId|string): SG.Item?
function Items.get(kind, id)
    arguments.check("sg.content.items.get", "kind", kind, "string")
    arguments.check("sg.content.items.get", "id", id, "string")
    return lookup("by_kind_id", kind .. ":" .. id)
end

--- One item by its gameplay tag, such as "Item.Seed.KillHeal", or nil.
---@param tag string
---@return SG.Item?
function Items.by_tag(tag)
    arguments.check("sg.content.items.by_tag", "tag", tag, "string")
    return lookup("by_tag", tag)
end

--- One item by its full object path, or nil.
---@param path string
---@return SG.Item?
function Items.by_path(path)
    arguments.check("sg.content.items.by_path", "path", path, "string")
    return lookup("by_path", path)
end

--- An entry read from any item asset, whether or not the catalog lists it.
---@param object any An item asset or a UE4SS parameter wrapper around one.
---@return SG.Item
function Items.describe(object)
    return new_entry(util.unwrap(object))
end

--- The entry for a game item asset, such as one from a hook or sg.player.equipped_objects(), or nil.
---@param object any An item asset or a UE4SS parameter wrapper around one.
---@return SG.Item?
function Items.from_object(object)
    return lookup("by_address", util.address(util.unwrap(object)))
end

--- Adds an item registered at runtime to this mod's catalog, if the catalog is built. Used when a new item is added.
---@param entry SG.Item
function Items.add(entry)
    local built = catalog
    if built and not built.by_kind_id[entry.kind .. ":" .. entry.id] then
        index(built, entry)
        built.runtime[entry] = true
    end
end

--- Removes an item added with Items.add.
---@param entry SG.Item
function Items.remove(entry)
    if catalog then
        unindex(catalog, entry)
    end
end

--- Writes the catalog as TSV and returns the path, or nil and why.
---@param path string? Defaults to item_catalog.tsv in the calling mod's folder.
---@return string? path
---@return string? err
function Items.dump(path)
    arguments.check("sg.content.items.dump", "path", path, "string", true)
    local built = ensure_catalog()
    if not built then
        return nil, "the item catalog is not built yet"
    end
    path = path or (require("sgmod.mod").get().paths.root .. "/item_catalog.tsv")
    local lines = { "kind\tid\ttag\tname\tdeity\tdeity_tag\trarity\tprice\tpath" }
    for _, entry in ipairs(built.entries) do
        lines[#lines + 1] = table.concat({
            cell(entry.kind),
            cell(entry.id),
            cell(entry.tag),
            cell(entry.name),
            cell(entry.deity),
            cell(entry.deity_tag),
            cell(entry.rarity),
            cell(entry.price),
            cell(entry.path),
        }, "\t")
    end
    local ok, err = util.write_file(path, table.concat(lines, "\n") .. "\n")
    if not ok then
        return nil, err
    end
    return path
end

return Items
