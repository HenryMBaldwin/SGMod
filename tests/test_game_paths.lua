return {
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
