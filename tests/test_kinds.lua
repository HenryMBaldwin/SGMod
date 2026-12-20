local util = require("sgmod.core.util")

local function tag_library(stub)
    local library = stub.object("Default__BlueprintGameplayTagLibrary", "BlueprintGameplayTagLibrary")
    function library:MatchesTag()
        return false
    end
    stub.objects[require("sgmod.game.paths").objects.tag_library] = library
end

return {
    {
        "a mod's kind has its own tag family, which other mods name by its full name",
        function(stub)
            tag_library(stub)
            local kinds = require("sgmod.register.kinds")
            local core_paths = require("sgmod.core.paths")
            assert(kinds.declare_for("Hats", "hat") == "Hats.hat")
            local written = util.read_file(core_paths.tags_directory .. "/SGMod_Hats.ini")
            assert(written and written:find('Tag="Item.Mod.Hats.hat"', 1, true), written)

            local family, name = kinds.resolve("Hats", "hat")
            assert(family == "Mod.Hats.hat" and name == "Hats.hat")
            family, name = kinds.resolve("Other", "Hats.hat")
            assert(family == "Mod.Hats.hat" and name == "Hats.hat")
            family, name = kinds.resolve("Other", "hat")
            assert(family == nil and name == 'unknown item kind "hat"', name)
            assert(kinds.resolve("Other", "seed") == "Seed")

            local kind, id = kinds.of_tag("Item.Mod.Hats.hat.Other_Crown")
            assert(kind == "Hats.hat" and id == "Other_Crown")
            assert(kinds.of_tag("Item.Seed.KillHeal") == nil)
        end,
    },

    {
        "a kind another mod lists in its content.json is known without declaring it here",
        function()
            local kinds = require("sgmod.register.kinds")
            local core_paths = require("sgmod.core.paths")
            os.execute("mkdir -p '" .. core_paths.mods_directory .. "/Jewels'")
            util.write_file(core_paths.mods_directory .. "/Jewels/content.json", '{ "kinds": ["ring"] }')
            local family = kinds.resolve("Other", "Jewels.ring")
            assert(family == "Mod.Jewels.ring", family)
        end,
    },

    {
        "sg.register.kind refuses a bad id and one of the game's kinds",
        function()
            local sg = require("sgmod")
            local ok, err = pcall(sg.register.kind, "2hats")
            assert(not ok and tostring(err):find("must be a letter", 1, true), err)
            ok, err = pcall(sg.register.kind, "seed")
            assert(not ok and tostring(err):find("is one of the game's kinds", 1, true), err)
        end,
    },
}
