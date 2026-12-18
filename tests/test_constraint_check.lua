local repo = debug.getinfo(1, "S").source:sub(2):match("^(.*)/tests/[^/]+$")
local MAIN = repo .. "/mods/SGConstraintCheck/scripts/main.lua"

local paths = require("sgmod.game.paths")

local function status_line(stub, check_name)
    local last
    for _, line in ipairs(stub.printed) do
        if line:match("^%[SGConstraintCheck%]%s+%u+%s+" .. check_name .. " ") then
            last = line
        end
    end
    return last
end

local function load_mod(stub)
    for _, path in ipairs({ paths.functions.get_random_item, paths.functions.equip_item }) do
        stub.loaded_functions[path] = true
    end
    os.execute("mkdir -p '" .. SGMOD_ROOT .. "/SGConstraintCheck/scripts'")
    os.execute("cp '" .. MAIN .. "' '" .. SGMOD_ROOT .. "/SGConstraintCheck/scripts/'")
    dofile(SGMOD_ROOT .. "/SGConstraintCheck/scripts/main.lua")
end

-- Puts the local controller, its pawn and optionally a player state into a world named map_name.
local function enter_map(stub, map_name, with_state)
    local world = stub.object(map_name, "World")
    local function in_world(object)
        function object:GetWorld()
            return world
        end
        return object
    end
    local state = with_state and in_world(stub.object("NG_PlayerState_0", "NG_PlayerState")) or nil
    if state then
        function state:GetEquippedItems()
            return {}
        end
    end
    local controllers = stub.instances.PlayerController
    local controller = controllers and controllers[1]
    if not controller then
        controller = stub.object("BP_PlayerController_C_0", "BP_PlayerController_C")
        function controller:IsLocalPlayerController()
            return true
        end
        stub.instances.PlayerController = { controller }
    end
    in_world(controller)
    controller.PlayerState = state or stub.invalid_object()
    controller.Pawn = in_world(stub.object("BP_Player_C_" .. map_name, "BP_Player_C"))
    stub.construct(paths.classes.game_state, in_world(stub.object("BP_GameState_C_" .. map_name, "BP_GameState_C")))
    stub.advance_frames(1)
end

return {
    {
        "the report key checks both key bind threads and lists every check",
        function(stub)
            load_mod(stub)
            stub.press(Key.F8)
            stub.advance_frames(1)
            assert(status_line(stub, "input_bind_thread"):match("PASS"))
            assert(status_line(stub, "raw_key_bind_thread"):match("INFO"))
            local listed = 0
            for _, line in ipairs(stub.printed) do
                if line:match("^%[SGConstraintCheck%]%s+%u+%s+[a-z_]+%s") then
                    listed = listed + 1
                end
            end
            assert(listed >= 6)
        end,
    },

    {
        "the first GetRandomItem call prints the marker once and asks for a manual comparison",
        function(stub)
            load_mod(stub)
            stub.call_hook(paths.functions.get_random_item, nil, stub.param({}))
            stub.call_hook(paths.functions.get_random_item, nil, stub.param({}))
            local markers = 0
            for _, line in ipairs(stub.printed) do
                if
                    line:find("print() from inside the GetRandomItem hook", 1, true)
                    and not line:find("look for", 1, true)
                then
                    markers = markers + 1
                end
            end
            assert(markers == 1)
            assert(status_line(stub, "print_in_hook"):match("MANUAL"))
        end,
    },

    {
        "local_player passes once the hub and a run map both had a player state",
        function(stub)
            load_mod(stub)
            enter_map(stub, "L_Hub", true)
            assert(status_line(stub, "local_player"):match("WAITING"))
            enter_map(stub, "L_Transition", false)
            assert(status_line(stub, "local_player"):match("WAITING"))
            enter_map(stub, "L_MasterLevel", true)
            local line = status_line(stub, "local_player")
            assert(line:match("PASS") and line:match("L_Transition %(no player state%)"), line)
        end,
    },
}
