---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field
-- Tests for sg.register.encounter and the encounters section of content.json.

local ROOM = "/Game/Mods/SomeMod/L_Shrine.L_Shrine"
local ACTOR = "/Game/Mods/SomeMod/BP_Shrine.BP_Shrine_C"

-- A data table whose AddRow copies the given row, as the game's does.
local function data_table(stub, name, rows)
    local object = stub.object(name, "DataTable")
    function object:FindRow(row)
        return rows[row]
    end
    function object:AddRow(row, source)
        local copy = {}
        for key, value in pairs(source) do
            copy[key] = value
        end
        rows[row] = copy
    end
    function object:RemoveRow(row)
        rows[row] = nil
    end
    stub.objects[string.format("/Game/Data/%s.%s", name, name)] = object
    return rows
end

-- The game's event and level tables, a kismet library that tags the references it makes, and a hosting player.
local function tables(stub)
    local events = data_table(stub, "EventData", {
        Blacksmith = { Weight = 1.0, LevelNameRef = FName("BlacksmithEventRoom"), SoftClassRef = "none" },
    })
    local levels = data_table(stub, "LevelData", {
        BlacksmithEventRoom = { Type = 1, Domain = 2, LevelSoftRef = "soft:/Game/Levels/L_Blacksmith" },
    })
    local kismet = stub.object("Default__KismetSystemLibrary", "KismetSystemLibrary")
    for _, name in ipairs({ "MakeSoftObjectPath", "MakeSoftClassPath" }) do
        kismet[name] = function(_, path)
            return path
        end
    end
    function kismet:Conv_SoftObjPathToSoftObjRef(path)
        return "soft:" .. path
    end
    function kismet:Conv_SoftClassPathToSoftClassRef(path)
        return "class:" .. path
    end
    stub.objects["/Script/Engine.Default__KismetSystemLibrary"] = kismet
    package.loaded["sgmod.player"].is_host = function()
        return true
    end
    return events, levels
end

return {
    {
        "encounter adds an event row and a room row named for the mod, and removing it takes them out",
        function(stub)
            local sg = require("sgmod")
            local events, levels = tables(stub)
            local encounter = sg.register.encounter({ id = "Shrine", room = ROOM, actor = ACTOR, weight = 2 })
            local name = encounter.name
            assert(name:match("^.+_Shrine$"), name)
            local event = events[name]
            assert(event.Weight == 2 and event.LevelNameRef:ToString() == name)
            assert(event.SoftClassRef == "class:" .. ACTOR)
            assert(levels[name].LevelSoftRef == "soft:" .. ROOM and levels[name].Type == 1)
            assert(events.Blacksmith.Weight == 1.0 and levels.BlacksmithEventRoom.LevelSoftRef ~= "soft:" .. ROOM)
            encounter:remove()
            encounter:remove()
            assert(events[name] == nil and levels[name] == nil and not encounter.active)
        end,
    },

    {
        "an encounter with only an actor names no room, and the rows come back after the game reloads its tables",
        function(stub)
            local sg = require("sgmod")
            local events, levels = tables(stub)
            local encounter = sg.register.encounter({ id = "Altar", actor = ACTOR })
            local name = encounter.name
            assert(events[name].Weight == 1.0 and events[name].LevelNameRef:ToString() == "None")
            assert(levels[name] == nil)
            events[name] = nil
            require("sgmod.register.encounters").add("OtherMod", { id = "Room", room = ROOM })
            assert(events[name] ~= nil and levels.OtherMod_Room ~= nil)
            stub.unload()
            assert(events[name] == nil and levels.OtherMod_Room == nil)
        end,
    },

    {
        "encounter checks its options, and content.json's encounters section is checked and added",
        function(stub)
            local sg = require("sgmod")
            local events = tables(stub)
            for _, case in ipairs({
                { { id = "bad id", room = ROOM }, "options.id must be" },
                { { id = "A" }, "pass room, actor or both" },
                { { id = "A", room = 3 }, "options.room must be a string" },
                { { id = "A", room = ROOM, weight = -1 }, "options.weight must not be negative" },
            }) do
                local ok, err = pcall(sg.register.encounter, case[1])
                assert(not ok and tostring(err):find(case[2], 1, true), tostring(err))
            end
            local from_file = require("sgmod.register.from_file")
            local path = SGMOD_ROOT .. "/content_encounters.json"
            local function read(text)
                local file = assert(io.open(path, "w"))
                file:write(text)
                file:close()
                return from_file.read(path)
            end
            local content, err = read('{ "encounters": [ { "id": "Shrine", "room": "' .. ROOM .. '" } ] }')
            assert(content and #content.encounters == 1, err)
            assert(from_file.add_encounters("RoomMod", content.encounters) == 1 and events.RoomMod_Shrine ~= nil)
            local _, problems = read('{ "encounters": [ { "id": "A", "weight": "often", "size": 3 }, 4 ] }')
            for _, expected in ipairs({
                'encounters[1]: unknown field "size"',
                "encounters[1]: needs room, actor or both",
                "encounters[1]: weight must be a number, 0 or more",
                "encounters[2]: must be an object",
            }) do
                assert(problems:find(expected, 1, true), expected .. "\n" .. problems)
            end
            os.remove(path)
        end,
    },
}
