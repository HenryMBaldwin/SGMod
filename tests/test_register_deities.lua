---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field
-- Tests for sg.register.deity and the deities mods add.
local paths = require("sgmod.game.paths")
local util = require("sgmod.core.util")

local TAG = "Gameplay.Prayer.Storms_Storm"
local STATUE_TABLE = "/Game/Mods/SGMod/DeityStatues.DeityStatues"
local ICON_TABLE = "/Game/Mods/SGMod/DeityIcons.DeityIcons"
local SET_DEITY = paths.assets.blessing_choice_set_deity

local function list(values)
    local array = values
    function array:Empty()
        for index = #self, 1, -1 do
            self[index] = nil
        end
    end
    return array
end

-- The game's settings with one deity, as a map that copies a value when it is added.
local function settings(stub)
    local entries = {
        ["Gameplay.Prayer.Heretic"] = {
            Blessings = list({ "a", "b" }),
            StrongerCursesBlessings = list({ "c" }),
            Enabled = false,
        },
    }
    local map = {}
    function map:ForEach(fn)
        for tag, entry in pairs(entries) do
            fn(stub.param({ TagName = FName(tag) }), stub.param(entry))
        end
    end
    function map:Add(key, value)
        entries[key.TagName:ToString()] = {
            Blessings = list({ table.unpack(value.Blessings) }),
            StrongerCursesBlessings = list({ table.unpack(value.StrongerCursesBlessings) }),
            Enabled = value.Enabled,
        }
    end
    function map:Remove(key)
        entries[key.TagName:ToString()] = nil
    end
    stub.objects[paths.objects.gameplay_settings] =
        stub.object("Default__NG_GameplaySettings", "NG_GameplaySettings", { AvailableBlessings = map })
    return entries
end

local function tag_library(stub, registered)
    local library = stub.object("Default__BlueprintGameplayTagLibrary", "BlueprintGameplayTagLibrary")
    function library:MatchesTag(tag)
        return registered[tag.TagName:ToString()] == true
    end
    stub.objects[paths.objects.tag_library] = library
end

local function install_copy(pak)
    local folder = require("sgmod.core.paths").library_paks_directory
    os.execute("mkdir -p '" .. folder .. "'")
    util.write_file(folder .. "/" .. pak .. ".utoc", "copy")
end

local function install_statue_copy()
    install_copy("SGModPrayerStatue_P")
end

local function enable_blueprint_hooks(stub, path)
    local core_paths = require("sgmod.core.paths")
    os.execute("mkdir -p '" .. core_paths.ue4ss_directory .. "/UE4SS_Signatures'")
    util.write_file(
        core_paths.ue4ss_directory .. "/UE4SS-settings.ini",
        "[Hooks]\nHookProcessLocalScriptFunction = 1\n"
    )
    util.write_file(core_paths.ue4ss_directory .. "/UE4SS_Signatures/ProcessLocalScriptFunction.lua", "-- signature")
    stub.loaded_functions[path] = true
end

local OPTIONS = { id = "Storm", name = "the Storm", statue = "heretic", blessings = { "Gale", "blessing:Burning" } }

return {
    {
        "a deity's options are checked",
        function()
            local deities = require("sgmod.register.deities")
            assert(#deities.problems(OPTIONS) == 0)
            local problems =
                table.concat(deities.problems({ id = "9", statue = "sael", blessings = {}, look = 1 }), "; ")
            for _, expected in ipairs({
                'unknown field "look"',
                "id must be",
                "name must be",
                "statue must be one of",
                "blessings must be a list",
            }) do
                assert(problems:find(expected, 1, true), problems)
            end
            ---@diagnostic disable-next-line: missing-fields
            local ok, err = pcall(require("sgmod").register.deity, { id = "Storm" })
            assert(not ok and tostring(err):find("sg.register.deity: name must be text", 1, true), err)
        end,
    },

    {
        "a deity needs SGMod's statue copy and a registered tag",
        function(stub)
            settings(stub)
            tag_library(stub, {})
            local deities = require("sgmod.register.deities")
            local deity, err = deities.add("Storms", OPTIONS)
            assert(deity == nil and err:find("edited prayer statue is not installed", 1, true), err)
            install_statue_copy()
            deity, err = deities.add("Storms", OPTIONS)
            assert(deity == nil and err:find("the game registers it when it next starts", 1, true), err)
            local written = util.read_file(require("sgmod.core.paths").tags_directory .. "/SGMod_Storms.ini")
            assert(written:find('Tag="' .. TAG .. '"', 1, true), written)
        end,
    },

    {
        "an added deity is in the game's settings with no blessings, and in every mod's catalog with its own",
        function(stub)
            local entries = settings(stub)
            tag_library(stub, { [TAG] = true })
            install_statue_copy()
            local deity = assert(require("sgmod.register.deities").add("Storms", OPTIONS))
            assert(deity.tag == TAG and deity.id == "Storms_Storm")
            local entry = entries[TAG]
            assert(#entry.Blessings == 0 and #entry.StrongerCursesBlessings == 0 and entry.Enabled == true)
            assert(#entries["Gameplay.Prayer.Heretic"].Blessings == 2)

            local catalog = require("sgmod").content.deities
            local listed = catalog.by_tag(TAG)
            assert(listed.id == "Storms_Storm" and listed.name == "the Storm" and listed.mod == "Storms")
            assert(listed.symbol == catalog.by_id("heretic").symbol)
            assert(catalog.by_id("Storms_Storm").tag == TAG)
            local all = catalog.all()
            assert(all[#all].tag == TAG)
            assert(stub.shared_variables["sgmod.deity." .. TAG]:find("blessing:Storms_Gale\nblessing:Burning", 1, true))

            local again, err = require("sgmod.register.deities").add("Storms", OPTIONS)
            assert(again == nil and err:find("already added", 1, true))
            deity:remove()
            assert(entries[TAG] == nil and catalog.by_tag(TAG) == nil and #catalog.all() == #all - 1)
        end,
    },

    {
        "a new statue gets the deity's statue name and prompt",
        function(stub)
            settings(stub)
            tag_library(stub, { [TAG] = true })
            install_statue_copy()
            local rows
            local library = stub.object("Default__KismetStringTableLibrary", "KismetStringTableLibrary")
            function library:GetTableId()
                return "table"
            end
            function library:GetKeysFromStringTable()
                return {}
            end
            function library:ImportTableFromCSVString(_, csv)
                rows = csv
                return true
            end
            stub.objects[paths.objects.string_table_library] = library
            stub.objects[STATUE_TABLE] = stub.object("DeityStatues", "StringTable")
            assert(require("sgmod.register.deities").add("Storms", OPTIONS))

            local prompts = {}
            local statue = stub.object("BP_Prayer_Statue_C_0", "BP_Prayer_Statue_C", {
                PrayerTagToText = {
                    Add = function(_, key, text)
                        prompts[key.TagName:ToString()] = text:ToString()
                    end,
                },
            })
            stub.construct(paths.classes.prayer_statue, statue)
            assert(rows == 'Key,SourceString\n"' .. TAG .. '","Heretic"\n', rows)
            stub.advance_frames(1)
            assert(
                prompts[TAG] == 'Press <input name="IA_Interact"/> to profess your devotion to the Storm',
                prompts[TAG]
            )
        end,
    },

    {
        "a new statue gets the mesh of a deity that has a model",
        function(stub)
            settings(stub)
            tag_library(stub, { [TAG] = true })
            install_statue_copy()
            local written = {}
            local library = stub.object("Default__KismetStringTableLibrary", "KismetStringTableLibrary")
            function library:GetTableId(asset)
                return asset
            end
            function library:GetKeysFromStringTable()
                return {}
            end
            function library:ImportTableFromCSVString(id, csv)
                written[id] = csv
                return true
            end
            stub.objects[paths.objects.string_table_library] = library
            local models = stub.object("DeityModels", "StringTable")
            stub.objects[STATUE_TABLE] = stub.object("DeityStatues", "StringTable")
            stub.objects["/Game/Mods/SGMod/DeityModels.DeityModels"] = models
            local options = {
                id = OPTIONS.id,
                name = OPTIONS.name,
                statue = OPTIONS.statue,
                blessings = OPTIONS.blessings,
                model = "/Game/Mods/Storms/SM_Storm.SM_Storm",
            }
            assert(require("sgmod.register.deities").add("Storms", options))
            local statue = stub.object("BP_Prayer_Statue_C_0", "BP_Prayer_Statue_C", { PrayerTagToText = {} })
            stub.construct(paths.classes.prayer_statue, statue)
            assert(written[models] == 'Key,SourceString\n"' .. TAG .. '","' .. options.model .. '"\n', written[models])
        end,
    },

    {
        "the choice screen is given a deity's icon when it is told its deity",
        function(stub)
            settings(stub)
            tag_library(stub, { [TAG] = true })
            install_statue_copy()
            install_copy("SGModBlessingChoice_P")
            enable_blueprint_hooks(stub, SET_DEITY)
            local deities = require("sgmod.register.deities")
            assert(table.concat(deities.problems({ icon = "T_Storm" }), "; "):find("icon must be a texture", 1, true))
            assert(table.concat(deities.problems({ symbol = 1 }), "; "):find("symbol must be a texture", 1, true))
            assert(table.concat(deities.problems({ model = "SM" }), "; "):find("model must be a static mesh", 1, true))
            local rows
            local library = stub.object("Default__KismetStringTableLibrary", "KismetStringTableLibrary")
            function library:GetTableId()
                return "table"
            end
            function library:GetKeysFromStringTable()
                return {}
            end
            function library:ImportTableFromCSVString(_, csv)
                rows = csv
                return true
            end
            stub.objects[paths.objects.string_table_library] = library
            stub.objects[ICON_TABLE] = stub.object("DeityIcons", "StringTable")

            local catalog = require("sgmod").content.deities
            local options = {
                id = OPTIONS.id,
                name = OPTIONS.name,
                statue = OPTIONS.statue,
                blessings = OPTIONS.blessings,
                icon = "/Game/Mods/Storms/T_Storm.T_Storm",
                symbol = "/Game/Mods/Storms/T_Symbol.T_Symbol",
            }
            local deity = assert(deities.add("Storms", options))
            assert(catalog.by_tag(TAG).blessing_icon == options.icon)
            assert(catalog.by_tag(TAG).symbol == options.symbol)
            stub.call_hook(SET_DEITY)
            assert(rows == 'Key,SourceString\n"' .. TAG .. '","' .. options.icon .. '"\n', rows)

            deity:remove()
            assert(deities.add("Storms", OPTIONS))
            assert(catalog.by_tag(TAG).blessing_icon == catalog.by_id("heretic").blessing_icon)
            assert(catalog.by_tag(TAG).symbol == catalog.by_id("heretic").symbol)
        end,
    },

    {
        "a copied blessing takes the deity it names, the mod's own or the game's",
        function(stub)
            local fixtures = require("game_fixtures")
            fixtures.allow_construction(stub)
            require("sgmod")
            tag_library(stub, { [TAG] = true, ["Gameplay.Prayer.Heretic"] = true })
            local clone = require("sgmod.register.clone")
            local source = fixtures.seed(stub)
            local own = assert(clone.make("Storms", source, { id = "Gale", deity = "Storm" }))
            assert(own.object.PrayerTag.TagName:ToString() == TAG)
            local game = assert(clone.make("Storms", source, { id = "Ash", deity = "heretic" }))
            assert(game.object.PrayerTag.TagName:ToString() == "Gameplay.Prayer.Heretic")
            local none, err = clone.make("Storms", source, { id = "Lost", deity = "Tide" })
            assert(none == nil and err:find("the game does not know the deity Tide", 1, true), err)
        end,
    },
}
