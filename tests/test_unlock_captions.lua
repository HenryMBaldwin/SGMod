---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field
-- Tests for the captions of unlocks on the game's unlock screen.
local paths = require("sgmod.game.paths")
local util = require("sgmod.core.util")

local TABLE = "/Game/Mods/SGMod/UnlockCaptions.UnlockCaptions"
local VIEW_INIT = paths.assets.unlock_view_init

local function enable_blueprint_hooks(stub)
    local core_paths = require("sgmod.core.paths")
    os.execute("mkdir -p '" .. core_paths.ue4ss_directory .. "/UE4SS_Signatures'")
    util.write_file(
        core_paths.ue4ss_directory .. "/UE4SS-settings.ini",
        "[Hooks]\nHookProcessLocalScriptFunction = 1\n"
    )
    util.write_file(core_paths.ue4ss_directory .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua", "-- signature")
    stub.loaded_functions[VIEW_INIT] = true
end

-- A string table library over one table's rows, which records each import.
local function string_tables(stub, rows)
    local library = stub.object("Default__KismetStringTableLibrary", "KismetStringTableLibrary")
    library.imports = {}
    function library:GetTableId()
        return "table"
    end
    function library:GetKeysFromStringTable()
        local keys = {}
        for key in pairs(rows) do
            keys[#keys + 1] = key
        end
        table.sort(keys)
        return keys
    end
    function library:GetTableEntrySourceString(_, key)
        return rows[key]
    end
    function library:ImportTableFromCSVString(_, csv)
        self.imports[#self.imports + 1] = csv
        for key in pairs(rows) do
            rows[key] = nil
        end
        for key, text in csv:gmatch('\n"([^"]+)","([^\n]*)"') do
            rows[key] = text
        end
        return true
    end
    stub.objects[paths.objects.string_table_library] = library
    return library
end

return {
    {
        "a caption is written as the CSV the engine imports, with its escapes",
        function()
            local captions = require("sgmod.unlock_captions")
            local csv = captions.csv({ ["B.Tag"] = 'Say "hi", then\nleave\\', ["A.Tag"] = "Plain" })
            assert(csv == 'Key,SourceString\n"A.Tag","Plain"\n"B.Tag","Say \\""hi\\"", then\\nleave\\\\"\n', csv)
        end,
    },

    {
        "an unlock's caption reaches the table when the unlock screen opens, beside other rows",
        function(stub)
            enable_blueprint_hooks(stub)
            local rows = { ["Progression.Item.Mod.Other.Ring"] = "From another mod" }
            local library = string_tables(stub, rows)
            local unlocks = require("sgmod.unlocks")
            local tag = unlocks.declare_for("Hats", "Crown", "seed", "Now worn at the mirror")
            assert(tag == "Progression.Item.Mod.Hats.Crown")
            assert(stub.active_hooks(VIEW_INIT) == 1)

            stub.call_hook(VIEW_INIT)
            assert(#library.imports == 0, "nothing is written while the table is not loaded")

            stub.objects[TABLE] = stub.object("UnlockCaptions", "StringTable")
            stub.call_hook(VIEW_INIT)
            assert(#library.imports == 1)
            assert(
                rows[tag] == "Now worn at the mirror" and rows["Progression.Item.Mod.Other.Ring"] == "From another mod"
            )

            stub.call_hook(VIEW_INIT)
            assert(#library.imports == 1, "a table that already holds the captions is left alone")
            unlocks.declare_for("Hats", "Veil", "seed", "Now worn too")
            assert(stub.active_hooks(VIEW_INIT) == 1)
            stub.call_hook(VIEW_INIT)
            assert(#library.imports == 2 and rows["Progression.Item.Mod.Hats.Veil"] == "Now worn too")
        end,
    },

    {
        "a caption needs a card, in Lua and in content.json",
        function()
            local sg = require("sgmod")
            local ok, err = pcall(sg.unlocks.declare, "Crown", { caption = "Now worn" })
            assert(not ok and tostring(err):find("caption must be text, on an unlock with a card", 1, true), err)
            ok, err = pcall(sg.unlocks.declare, "Crown", { card = "seed", caption = "" })
            assert(not ok and tostring(err):find("caption must be text", 1, true), err)

            local core_paths = require("sgmod.core.paths")
            local folder = core_paths.mods_directory .. "/Captioned"
            os.execute("mkdir -p '" .. folder .. "'")
            util.write_file(
                folder .. "/content.json",
                '{ "unlocks": [{ "id": "Crown", "caption": "Now worn" }, { "id": "Veil", "card": "seed", "caption": "Now worn" }] }'
            )
            local content, problems = require("sgmod.register.from_file").read(folder .. "/content.json")
            assert(
                content == nil and problems:find("unlocks[1]: caption must be text, on an unlock with a card", 1, true),
                problems
            )
            assert(not problems:find("unlocks[2]", 1, true), problems)
        end,
    },
}
