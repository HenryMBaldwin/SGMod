---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field
-- Tests for sg.register.curse and the curses section of content.json.

local PATH = "/Game/Mods/SomeMod/CA_Frost.CA_Frost"

-- An asset manager with two of the game's curses, and a loadable curse asset at PATH.
local function curses(stub)
    local manager = stub.object("NG_AssetManager_0", "NG_AssetManager", {
        Curses = {
            stub.object("CA_Snitches", "NG_CurseAsset", { Conditions = {} }),
            stub.object("CA_Glitchboi", "NG_CurseAsset", { Conditions = {} }),
        },
    })
    stub.instances.NG_AssetManager = { manager }
    stub.loadable[PATH] = stub.object("CA_Frost", "NG_CurseAsset", { Conditions = {} })
    return manager, stub.loadable[PATH]
end

local function logged(stub, text)
    for _, line in ipairs(stub.printed) do
        if line:find(text, 1, true) then
            return true
        end
    end
    return false
end

return {
    {
        "curse adds the asset to the game's list once and removing it takes it out",
        function(stub)
            local manager, frost = curses(stub)
            local sg = require("sgmod")
            local curse, err = sg.register.curse(PATH)
            assert(curse, err)
            assert(#manager.Curses == 3 and manager.Curses[3] == frost and curse.object == frost)
            local again, again_err = sg.register.curse(PATH)
            assert(again == nil and again_err:find("already added " .. PATH, 1, true), again_err)
            assert(#manager.Curses == 3)
            curse:remove()
            curse:remove()
            assert(#manager.Curses == 2 and manager.Curses[1]:GetFName():ToString() == "CA_Snitches")
            assert(sg.register.curse(PATH))
            stub.unload()
            assert(#manager.Curses == 2)
        end,
    },

    {
        "curse reports a missing asset, one that is not a curse, and a missing asset manager",
        function(stub)
            local manager = curses(stub)
            local sg = require("sgmod")
            local _, missing = sg.register.curse("/Game/Mods/SomeMod/CA_Gone.CA_Gone")
            assert(missing == "no curse asset at /Game/Mods/SomeMod/CA_Gone.CA_Gone", missing)
            local texture = "/Game/Mods/SomeMod/T_Icon.T_Icon"
            stub.loadable[texture] = stub.object("T_Icon", "Texture2D")
            local _, wrong = sg.register.curse(texture)
            assert(wrong == texture .. " is a Texture2D, not a curse asset", wrong)
            assert(#manager.Curses == 2)
            local ok, call_err = pcall(sg.register.curse, 4)
            assert(not ok and tostring(call_err):find("asset must be a string", 1, true), call_err)
            stub.instances.NG_AssetManager = nil
            local _, manager_err = sg.register.curse(PATH)
            assert(manager_err == "NG_AssetManager not found", manager_err)
        end,
    },

    {
        "content.json's curses section is checked and added",
        function(stub)
            local manager = curses(stub)
            local from_file = require("sgmod.register.from_file")
            local path = SGMOD_ROOT .. "/content_curses.json"
            local function read(text)
                local file = assert(io.open(path, "w"))
                file:write(text)
                file:close()
                return from_file.read(path)
            end
            local content, err = read('{ "curses": [ { "asset": "' .. PATH .. '" } ] }')
            assert(content and #content.curses == 1, err)
            local added = from_file.add_curses("CurseMod", "content.json", {
                content.curses[1],
                { asset = "/Game/Mods/SomeMod/CA_Gone.CA_Gone" },
            })
            assert(added == 1 and #manager.Curses == 3)
            assert(logged(stub, "content.json: curse: no curse asset at /Game/Mods/SomeMod/CA_Gone.CA_Gone"))
            local _, problems = read('{ "curses": [ { "asset": 3, "weight": 1 }, "CA_Frost" ] }')
            for _, expected in ipairs({
                'curses[1]: unknown field "weight"',
                "curses[1]: asset must be a curse asset's path",
                "curses[2]: must be an object",
            }) do
                assert(problems:find(expected, 1, true), expected .. "\n" .. problems)
            end
            os.remove(path)
        end,
    },
}
