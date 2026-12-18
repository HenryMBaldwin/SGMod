return {
    {
        "short class and function names resolve to full paths, and full paths pass through",
        function()
            local game_paths = require("sgmod.game.paths")
            assert(game_paths.class_path("NG_PlayerState") == "/Script/NinjaGarden.NG_PlayerState")
            assert(
                game_paths.function_path("NG_PlayerState:EquipItem") == "/Script/NinjaGarden.NG_PlayerState:EquipItem"
            )
            assert(
                game_paths.function_path("BP_SeedChoice_Base_C:GenerateLootList")
                    == game_paths.functions.generate_loot_list
            )
            assert(game_paths.class_path("/Script/Engine.Actor") == "/Script/Engine.Actor")
            assert(
                game_paths.function_path("/Script/Engine.Actor:K2_DestroyActor")
                    == "/Script/Engine.Actor:K2_DestroyActor"
            )
        end,
    },

    {
        "unknown short names explain themselves",
        function()
            local game_paths = require("sgmod.game.paths")
            local path, err = game_paths.class_path("NG_NoSuchClass")
            assert(path == nil and err and err:match("not one of the game's classes"), err)
            local function_path, function_err = game_paths.function_path("NG_PlayerState:NoSuchFunction")
            assert(function_path == nil and function_err and function_err:match('use "Class:Function"'), function_err)
            assert(game_paths.function_path("NG_NoSuchClass:EquipItem") == nil)
        end,
    },

    {
        "hooks and on_construct accept short names",
        function(stub)
            local sg = require("sgmod")
            stub.loaded_functions["/Script/NinjaGarden.NG_PlayerState:EquipItem"] = true
            local hook = sg.hooks.native("NG_PlayerState:EquipItem", { after = function() end })
            assert(hook.path == "/Script/NinjaGarden.NG_PlayerState:EquipItem", hook.path)
            assert(stub.hooks[#stub.hooks].path == hook.path)
            local ok, err = pcall(sg.hooks.native, "NG_PlayerState:Nope", { after = function() end })
            assert(not ok and tostring(err):match("sg.hooks.native: .*not one of the game's functions"), err)
            local blueprint_ok, blueprint_err = pcall(sg.hooks.native, "BP_SeedChoice_Base_C:GenerateLootList", {
                after = function() end,
            })
            assert(not blueprint_ok and tostring(blueprint_err):match("use sg.hooks.blueprint"), blueprint_err)
            local handle = sg.on_construct("NG_PlayerState", function() end)
            assert(handle.class_path == "/Script/NinjaGarden.NG_PlayerState")
        end,
    },

    {
        "short_name returns the part FindAllOf takes",
        function()
            local game_paths = require("sgmod.game.paths")
            assert(game_paths.short_name(game_paths.classes.hud_root) == "W_PrimaryUILayout_C")
            assert(game_paths.short_name(game_paths.classes.player_state) == "NG_PlayerState")
            assert(game_paths.short_name("NoDots") == "NoDots")
        end,
    },

    {
        "sg.game.paths is the game paths module and every entry is a string path",
        function()
            local sg = require("sgmod")
            assert(sg.game.paths == require("sgmod.game.paths"))
            for _, group in ipairs({ "classes", "functions", "objects" }) do
                for key, path in pairs(sg.game.paths[group]) do
                    assert(type(path) == "string" and path:match("^/"), group .. "." .. key)
                end
            end
            for _, path in pairs(sg.game.paths.functions) do
                assert(path:match(":%w+$"), path)
            end
        end,
    },
}
