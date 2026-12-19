-- Runs the installed SGModLoader in a mock game, from that game's Binaries/Win64 folder.
-- Usage: lua <repo>/tests/end_to_end.lua <repo>/tests

local tests_directory = assert(arg[1], "pass the tests folder")
package.path = table.concat({
    "ue4ss/Mods/SGModLoader/scripts/?.lua",
    "ue4ss/Mods/shared/?.lua",
    "ue4ss/Mods/shared/?/?.lua",
    tests_directory .. "/?.lua",
}, ";")

local stub = require("ue4ss_stub")
stub.install()
local fixtures = require("game_fixtures")

-- UE4SS's listing of the game folder, read from the mock folder on disk.
local function listing(directory)
    local root = {}
    local pipe = assert(io.popen("find '" .. directory .. "' -mindepth 1 -maxdepth 3 -printf '%y %P\\n'"))
    for line in pipe:lines() do
        local kind, relative = line:match("^(%a) (.+)$")
        local node = root
        local parts = {}
        for part in relative:gmatch("[^/]+") do
            parts[#parts + 1] = part
        end
        for i = 1, #parts - 1 do
            node[parts[i]] = node[parts[i]] or { __files = {} }
            node = node[parts[i]]
        end
        local name = parts[#parts]
        if kind == "d" then
            node[name] = node[name] or { __files = {} }
        else
            node.__files = node.__files or {}
            table.insert(node.__files, { __name = name })
        end
    end
    pipe:close()
    return root
end

IterateGameDirectories = function()
    return { NinjaGarden = { Binaries = { Win64 = { ue4ss = { Mods = listing("ue4ss/Mods") } } } } }
end

-- The tags the game would have read from Config/Tags at startup.
local known_tags = {}
local tag_files = assert(io.popen("cat ../../Config/Tags/*.ini 2>/dev/null"))
for line in tag_files:lines() do
    local tag = line:match('Tag="([^"]+)"')
    if tag then
        known_tags[tag] = true
    end
end
tag_files:close()

fixtures.allow_construction(stub)
local _, entries, added = fixtures.asset_manager(stub)
fixtures.tag_library(stub, known_tags)
local source = fixtures.with_container(fixtures.seed(stub), { "Item.Seed.TemporaryHeals" }, { "Item.Seed" })
local effect = fixtures.attribute(stub)
fixtures.catalog_with(stub, { source.object, effect.object })

dofile("ue4ss/Mods/SGModLoader/scripts/main.lua")

local sg = require("sgmod")
local failures = {}
local function expect(ok, message)
    if not ok then
        failures[#failures + 1] = message
    end
end

local steady = sg.content.items.get("seed", "Base_Steady")
local swift = sg.content.items.get("seed", "Addon_Swift")
expect(steady and entries["Item.Seed.Base_Steady"] == steady.object, "Base's item is not in the item pool")
expect(swift and entries["Item.Seed.Addon_Swift"] == swift.object, "Addon's item is not in the item pool")
expect(
    table.concat(added, " ") == "Item.Seed.Base_Steady Item.Seed.Addon_Swift",
    "items added in the wrong order: " .. table.concat(added, " ")
)
expect(swift and swift.name == "Swift Relief" and swift.rarity == "legendary", "Addon's item lost its name or rarity")
expect(swift and swift.object.GameplayEffect == "GE_Weed_StatSwiftness_C", "Addon's item did not borrow its effect")
expect(
    known_tags["Item.Seed.Base_Steady"] and known_tags["Item.Seed.Addon_Swift"],
    "sgmod install did not write both tags"
)
for _, line in ipairs(stub.printed) do
    expect(not line:find("restart the game", 1, true), "the runtime wanted a restart: " .. line)
    expect(not line:find("[error]", 1, true) and not line:find("ERROR", 1, true), "logged an error: " .. line)
end

if #failures > 0 then
    io.stderr:write("end to end failed:\n  " .. table.concat(failures, "\n  ") .. "\n")
    for _, line in ipairs(stub.printed) do
        io.stderr:write("  log: " .. line .. "\n")
    end
    os.exit(1)
end
io.write("loader: both items registered in dependency order with the tags sgmod install wrote\n")
