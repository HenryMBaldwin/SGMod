---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field
-- Tests for sg.register.deity and the deities mods add.
local paths = require("sgmod.game.paths")
local util = require("sgmod.core.util")

local TAG = "Gameplay.Prayer.Storms_Storm"
local STATUE_TABLE = "/Game/Mods/SGMod/DeityStatues.DeityStatues"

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

local function install_statue_copy()
    local folder = require("sgmod.core.paths").library_paks_directory
    os.execute("mkdir -p '" .. folder .. "'")
    util.write_file(folder .. "/SGModPrayerStatue_P.utoc", "copy")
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
}
