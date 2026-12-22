---@diagnostic disable: need-check-nil, param-type-mismatch, missing-fields

local fixtures = require("game_fixtures")
local seed, attribute = fixtures.seed, fixtures.attribute
local allow_construction, asset_manager = fixtures.allow_construction, fixtures.asset_manager
local tag_library, with_container, catalog_with = fixtures.tag_library, fixtures.with_container, fixtures.catalog_with

local function tag_file()
    local paths = require("sgmod.core.paths")
    os.execute("mkdir -p '" .. paths.tags_directory .. "'")
    return paths.tags_directory .. "/SGMod_" .. (require("sgmod.mod").find_name() or "unknown") .. ".ini"
end

local function container_names(object)
    local names = {}
    for i, tag in ipairs(object.ItemTagContainer.GameplayTags) do
        names[i] = tag.TagName:ToString()
    end
    return table.concat(names, ",")
end

return {
    {
        "clone copies the source, applies the options and roots the object",
        function(stub)
            local constructed = allow_construction(stub)
            require("sgmod")
            local source, donor = seed(stub), attribute(stub)
            local item, err = require("sgmod.register.clone").item(source, {
                id = "SwiftRelief",
                name = "Swift Relief",
                description = "Gain <Math>1</> Dexterity.",
                rarity = "legendary",
                price = 250,
                effect_from = donor,
            })
            assert(item, err)
            assert(#constructed == 1 and constructed[1].flags == 0x80)
            assert(item.object == constructed[1] and item.id == "SwiftRelief" and item.kind == "seed")
            assert(item.name == "Swift Relief" and item.description == "Gain <Math>1</> Dexterity.")
            assert(item.rarity == "legendary" and item.price == 250 and item.source == source)
            assert(item.object.GameplayEffect == "GE_Weed_StatSwiftness_C")
            assert(source.object.ItemRarity == 1 and source.object.GameplayEffect == "GE_Seed_TemporaryHeals_C")
            assert(item.object:GetFName():ToString():match("^SGMod_.+_SwiftRelief$"))
        end,
    },

    {
        "cloning the same id again reuses the object and reapplies the options",
        function(stub)
            local constructed = allow_construction(stub)
            require("sgmod")
            local source = seed(stub)
            local first = require("sgmod.register.clone").item(source, { id = "Relief", price = 10 })
            local second = require("sgmod.register.clone").item(source, { id = "Relief", price = 20 })
            assert(#constructed == 1 and first.object == second.object and second.price == 20)
        end,
    },

    {
        "bad options are errors at the call and a failed construction returns the reason",
        function(stub)
            allow_construction(stub)
            require("sgmod")
            local source = seed(stub)
            local cases = {
                { 4, { id = "A" }, "source must be an item" },
                { nil, { id = "A" }, "an item with no source needs options.kind" },
                { source, { id = "A", flavor = 3 }, "options.flavor must be a string" },
                { source, { id = "A", passive = 3 }, "options.passive must be a string" },
                { source, { id = "A", relic = "relic:Windform" }, "options.relic must be an item" },
                {
                    source,
                    { id = "A", weapon = { handle = "weapon:Warhammer" } },
                    'weapon has the unknown field "handle"',
                },
                { source, { id = "A", weapon = { model = 4 } }, "weapon model must be a weapon" },
                { source, { id = "A", weapon = { upgrades = "weapon:Warhammer" } }, "weapon upgrades must be a list" },
                { source, { id = "bad id" }, "options.id must be" },
                { source, { id = "A", rarity = "epic" }, "options.rarity must be" },
                { source, { id = "A", price = 1.5 }, "options.price must be an integer" },
                { source, { id = "A", name = 3 }, "options.name must be a string" },
                { source, { id = "A", effect_from = {} }, "options.effect_from must be an item" },
            }
            for _, case in ipairs(cases) do
                local ok, err = pcall(require("sgmod.register.clone").item, case[1], case[2])
                assert(not ok and tostring(err):match(case[3]), tostring(err))
            end
            local plain, plain_err =
                require("sgmod.register.clone").item(nil, { id = "Hat", kind = "hat", set = { Strength = 1 } })
            assert(plain == nil and plain_err:match("the item has no number named Strength"), plain_err)
            StaticConstructObject = function()
                error("no memory")
            end
            local item, err = require("sgmod.register.clone").item(source, { id = "Broken" })
            assert(item == nil and err:match("could not clone TemporaryHeals as Broken: .*no memory"), err)
        end,
    },

    {
        "a plain item holds its own tag and the tag's parents, which the game's rolls match",
        function(stub)
            allow_construction(stub)
            asset_manager(stub)
            tag_library(stub, {})
            stub.objects["/Script/NinjaGarden.NG_ItemAsset"] = stub.object("NG_ItemAsset", "Class")
            require("sgmod")
            local item = assert(require("sgmod.register.clone").item(nil, { id = "Gale", kind = "seed" }))
            assert(require("sgmod.register.items").add(item))
            assert(container_names(item.object) == item.tag, container_names(item.object))
            local parents = {}
            for index, tag in ipairs(item.object.ItemTagContainer.ParentTags) do
                parents[index] = tag.TagName:ToString()
            end
            assert(table.concat(parents, ",") == "Item.Seed,Item", table.concat(parents, ","))
        end,
    },

    {
        "a plain weapon adds no stats but the ones it sets",
        function(stub)
            allow_construction(stub)
            stub.objects["/Script/NinjaGarden.NG_TreeItemAsset"] = stub.object("NG_TreeItemAsset", "Class")
            require("sgmod")
            local clone = require("sgmod.register.clone")
            local item = assert(clone.item(nil, { id = "Blade", kind = "weapon", set = { Strength = 3 } }))
            assert(item.object.Strength == 3 and item.object.Faith == 0 and item.object.Swiftness == 0)
            assert(item.object.Finesse == nil)
        end,
    },

    {
        "a class takes its relic, passive and flavor",
        function(stub)
            allow_construction(stub)
            require("sgmod")
            local relic = attribute(stub)
            local item = assert(require("sgmod.register.clone").item(seed(stub), {
                id = "Vanguard",
                relic = relic,
                passive = "Gain 20 maximum health.",
                flavor = "First through the gate.",
            }))
            assert(item.object.UtilityItem == relic.object)
            assert(item.object.PassiveText:ToString() == "Gain 20 maximum health.")
            assert(item.object.ItemFlavor:ToString() == "First through the gate.")
        end,
    },

    {
        "register adds the clone to the item map under its own tag and lists a new tag in the tag file",
        function(stub)
            allow_construction(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            local file = tag_file()
            os.remove(file)
            require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals", "Gameplay.Prayer.Tree" }, {
                "Item.Seed",
                "Item",
            })
            local item = require("sgmod.register.clone").item(source, { id = "SwiftRelief" })
            local ok, err = require("sgmod.register.items").add(item)
            assert(ok, err)
            local prefix = item.id:match("^(.+)_SwiftRelief$")
            assert(prefix and item.tag == "Item.Seed." .. item.id, item.tag)
            assert(entries[item.tag] == item.object)
            assert(item.object.ItemTag.TagName:ToString() == item.tag)
            assert(container_names(item.object) == item.tag .. ",Gameplay.Prayer.Tree")
            assert(container_names(source.object) == "Item.Seed.TemporaryHeals,Gameplay.Prayer.Tree")
            local contents = require("sgmod.core.util").read_file(file)
            assert(contents and contents:find('GameplayTagList=(Tag="' .. item.tag .. '"', 1, true), contents)
            assert(require("sgmod.register.items").add(item))
            local _, count = require("sgmod.core.util").read_file(file):gsub("GameplayTagList", "")
            assert(count == 1)
            stub.unload()
            assert(entries[item.tag] == nil)
        end,
    },

    {
        "sg.register.item copies an item named by a string or given as an item and adds it to the pool",
        function(stub)
            allow_construction(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            local sg = require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, {})
            local donor = attribute(stub)
            catalog_with(stub, { source.object, donor.object })
            local item, err = sg.register.item({
                id = "SwiftRelief",
                from = "seed:TemporaryHeals",
                name = "Swift Relief",
                price = 250,
                effect_from = "attribute:Swiftness",
            })
            assert(item, err)
            assert(item.name == "Swift Relief" and item.price == 250 and item.kind == "seed")
            assert(item.object.GameplayEffect == "GE_Weed_StatSwiftness_C")
            assert(item.tag:match("^Item%.Seed%..+_SwiftRelief$") and entries[item.tag] == item.object)
            assert(sg.content.items.get("seed", item.id) == item)

            local second, second_err = sg.register.item({ id = "Other", from = source, effect_from = donor })
            assert(second and entries[second.tag] == second.object, second_err)

            local missing, missing_err = sg.register.item({ id = "Lost", from = "seed:NoSuchSeed" })
            assert(missing == nil and missing_err == "from: no seed named NoSuchSeed", missing_err)
            local _, effect_err = sg.register.item({ id = "Lost", from = source, effect_from = "relic:Gone" })
            assert(effect_err == "effect_from: no relic named Gone", effect_err)
        end,
    },

    {
        "sg.register.item gives an item the gameplay effect class at a path",
        function(stub)
            allow_construction(stub)
            asset_manager(stub)
            tag_library(stub, {})
            local sg = require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, {})
            catalog_with(stub, { source.object })
            local path = "/Game/Mods/SomeMod/GE_Gale.GE_Gale_C"
            stub.loadable[path] = stub.object("GE_Gale_C", "BlueprintGeneratedClass")
            local item, err = sg.register.item({ id = "Gale", from = source, effect = path })
            assert(item, err)
            assert(item.object.GameplayEffect == stub.loadable[path])
            local _, missing_err = sg.register.item({ id = "Lost", from = source, effect = "/Game/Gone.Gone_C" })
            assert(tostring(missing_err):find("no gameplay effect class at /Game/Gone.Gone_C", 1, true), missing_err)
            local ok, both_err =
                pcall(sg.register.item, { id = "Both", from = source, effect = path, effect_from = source })
            assert(not ok and tostring(both_err):find("pass effect or effect_from, not both", 1, true), both_err)
        end,
    },

    {
        "an item's unlock option sets the unlock it needs, on a copy and on an asset item",
        function(stub)
            allow_construction(stub)
            asset_manager(stub)
            tag_library(stub, {})
            local sg = require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, {})
            source.object.UnlockedTag = { TagName = FName("Progression.Item.TemporaryHeals") }
            local function unlock_of(item)
                return item.object.UnlockedTag.TagName:ToString()
            end
            local kept = assert(sg.register.item({ id = "Kept", from = source }))
            assert(unlock_of(kept) == "Progression.Item.TemporaryHeals")
            local open = assert(sg.register.item({ id = "Open", from = source, unlock = false }))
            assert(unlock_of(open) == "None")
            local own = assert(sg.register.item({ id = "Own", from = source, unlock = "Crown" }))
            assert(unlock_of(own):match("^Progression%.Mod%..+%.Crown$"), unlock_of(own))
            local tagged =
                assert(sg.register.item({ id = "Tagged", from = source, unlock = "Progression.Weapon.Mace" }))
            assert(unlock_of(tagged) == "Progression.Weapon.Mace")
            assert(unlock_of(source) == "Progression.Item.TemporaryHeals")
            local path = "/Game/Mods/SomeMod/Item_Ember.Item_Ember"
            stub.loadable[path] = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, {}).object
            local asset = assert(sg.register.item({ id = "Ember", kind = "seed", asset = path, unlock = false }))
            assert(unlock_of(asset) == "None")
            source.object.Strength = 8
            local strong = assert(sg.register.item({ id = "Strong", from = source, set = { Strength = 14 } }))
            assert(strong.object.Strength == 14 and source.object.Strength == 8)
            local set_ok, set_err = pcall(sg.register.item, { id = "Odd", from = source, set = { Wingspan = 2 } })
            assert(
                not set_ok and tostring(set_err):find("TemporaryHeals has no number named Wingspan", 1, true),
                set_err
            )
            ---@diagnostic disable-next-line: assign-type-mismatch
            local ok, err = pcall(sg.register.item, { id = "Bad", from = source, unlock = true })
            assert(not ok and tostring(err):find("options.unlock must be an unlock's id or tag", 1, true), err)
        end,
    },

    {
        "sg.register.item adds an item asset and rejects options that do not fit",
        function(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            local sg = require("sgmod")
            local path = "/Game/Mods/SomeMod/Item_Ember.Item_Ember"
            stub.loadable[path] = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, {}).object
            local item, err = sg.register.item({ id = "Ember", kind = "seed", asset = path })
            assert(item and entries[item.tag] == stub.loadable[path], err)
            local gone, gone_err =
                sg.register.item({ id = "Gone", kind = "seed", asset = "/Game/Mods/SomeMod/Gone.Gone" })
            assert(gone == nil and gone_err == "no item asset at /Game/Mods/SomeMod/Gone.Gone", gone_err)
            for _, case in ipairs({
                { nil, "options must be a table" },
                { { id = "A" }, 'options.from must be an item or "<kind>:<id>"' },
                { { id = "A", from = "spell:Fire" }, 'options.from must be an item or "<kind>:<id>"' },
                { { id = "A", from = seed(stub), effect_from = 3 }, "options.effect_from must be an item" },
                { { id = "A", from = seed(stub), asset = path }, "pass from or asset, not both" },
                { { id = "A", kind = "seed", asset = path, price = 3 }, "options.price belongs in the asset" },
                { { id = "A", asset = path }, "options.kind must be an item kind" },
                { { id = "bad id", from = seed(stub) }, "options.id must be" },
            }) do
                local ok, call_err = pcall(sg.register.item, case[1])
                assert(not ok and tostring(call_err):find(case[2], 1, true), tostring(call_err))
            end
        end,
    },

    {
        "asset loads an item asset as a new item that register adds under the mod's tag",
        function(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            require("sgmod")
            local path = "/Game/Mods/SomeMod/Item_Ember.Item_Ember"
            stub.loadable[path] =
                with_container(seed(stub), { "Item.Seed.TemporaryHeals", "Gameplay.Prayer.Tree" }, {}).object
            local item, err = require("sgmod.register.asset").item(path, { id = "Ember", kind = "relic" })
            assert(item, err)
            assert(item.object == stub.loadable[path] and item.id == "Ember" and item.kind == "relic")
            assert(item.name == "Temporary Relief" and rawget(item, "source") == nil)
            local ok, register_err = require("sgmod.register.items").add(item)
            assert(ok, register_err)
            assert(item.tag:match("^Item%.Utility%..+_Ember$"), item.tag)
            assert(entries[item.tag] == item.object)
            assert(container_names(item.object) == item.tag .. ",Gameplay.Prayer.Tree")
            stub.unload()
            assert(entries[item.tag] == nil)
        end,
    },

    {
        "asset reports a missing asset, one that is not an item, and bad options",
        function(stub)
            require("sgmod")
            local item, err = require("sgmod.register.asset").item(
                "/Game/Mods/SomeMod/Item_Gone.Item_Gone",
                { id = "Gone", kind = "seed" }
            )
            assert(item == nil and err == "no item asset at /Game/Mods/SomeMod/Item_Gone.Item_Gone", err)
            local texture = "/Game/Mods/SomeMod/T_Icon.T_Icon"
            stub.loadable[texture] = stub.object("T_Icon", "Texture2D")
            local _, texture_err = require("sgmod.register.asset").item(texture, { id = "Icon", kind = "seed" })
            assert(texture_err == texture .. " is a Texture2D, not an item asset", texture_err)
            for _, case in ipairs({
                { 4, { id = "A", kind = "seed" }, "path must be a string" },
                { texture, { id = "bad id", kind = "seed" }, "options.id must be" },
                { texture, { id = "A", kind = 4 }, "options.kind must be an item kind" },
            }) do
                local ok, call_err = pcall(require("sgmod.register.asset").item, case[1], case[2])
                assert(not ok and tostring(call_err):match(case[3]), tostring(call_err))
            end
        end,
    },

    {
        "a registered tag writes no tag file and a tag taken by another item is refused",
        function(stub)
            allow_construction(stub)
            local _, entries = asset_manager(stub)
            require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, { "Item.Seed" })
            local item = require("sgmod.register.clone").item(source, { id = "Known" })
            local file = tag_file()
            os.remove(file)
            local mod_prefix = (require("sgmod.mod").find_name() or "unknown"):gsub("[^%w_]", "_")
            tag_library(stub, { ["Item.Seed." .. mod_prefix .. "_Known"] = true })
            assert(require("sgmod.register.items").add(item))
            assert(require("sgmod.core.util").read_file(file) == nil)

            local other = require("sgmod.register.clone").item(source, { id = "Taken" })
            entries["Item.Seed." .. mod_prefix .. "_Taken"] = stub.object("Seed_Other", "NG_ItemAsset")
            local ok, err = require("sgmod.register.items").add(other)
            assert(not ok and err:match("another item already uses the tag"), err)
            local ok2, err2 = pcall(require("sgmod.register.items").add, source)
            assert(not ok2 and tostring(err2):match("item must come from Clone.item"), err2)
        end,
    },

    {
        "the loader registers a mod's content.json items under the manifest's name",
        function(stub)
            allow_construction(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, { "Item.Seed" })
            local effect = attribute(stub)
            catalog_with(stub, { source.object, effect.object })
            local folder = SGMOD_ROOT .. "/RegisterFolder"
            os.execute('mkdir -p "' .. folder .. '"')
            local function write(name, contents)
                local file = assert(io.open(folder .. "/" .. name, "w"))
                file:write(contents)
                file:close()
            end
            write("manifest.json", '{ "name": "DataSeeds" }')
            write(
                "content.json",
                [[{ "items": [ { "id": "Swift", "from": "seed:TemporaryHeals",
                "name": "Swift Relief", "rarity": "legendary", "effect_from": "attribute:Swiftness" } ] }]]
            )
            local sg = require("sgmod")
            local loaded = require("sgmod.loader").run({
                RegisterFolder = {
                    __files = { { __name = "manifest.json" }, { __name = "content.json" }, { __name = "enabled.txt" } },
                },
            })
            assert(#loaded == 1 and loaded[1].name == "DataSeeds" and loaded[1].data_only)
            local registered = sg.content.items.get("seed", "DataSeeds_Swift")
            assert(registered, "the item was not registered")
            assert(registered.tag == "Item.Seed.DataSeeds_Swift")
            assert(registered.name == "Swift Relief" and registered.rarity == "legendary")
            assert(entries[registered.tag] == registered.object)
            assert(registered.object.GameplayEffect == "GE_Weed_StatSwiftness_C")
            assert(registered.object:GetFName():ToString() == "SGMod_DataSeeds_Swift")
        end,
    },

    {
        "a reloaded mod reuses its clone and registers it again after unload removed it",
        function(stub)
            local constructed = allow_construction(stub)
            local _, entries = asset_manager(stub)
            tag_library(stub, {})
            require("sgmod")
            local source = with_container(seed(stub), { "Item.Seed.TemporaryHeals" }, { "Item.Seed" })
            local item = require("sgmod.register.clone").item(source, { id = "Reloaded" })
            assert(require("sgmod.register.items").add(item))
            local tag = item.tag
            local object = item.object
            stub.unload()
            assert(entries[tag] == nil)

            for module_name in pairs(package.loaded) do
                if module_name:match("^sgmod") then
                    package.loaded[module_name] = nil
                end
            end
            ModRef = stub.new_mod_ref()
            require("sgmod")
            local again = require("sgmod.register.clone").item(source, { id = "Reloaded" })
            local ok, err = require("sgmod.register.items").add(again)
            assert(ok, err)
            assert(again.object == object and #constructed == 1)
            assert(again.tag == tag and entries[tag] == object)
            assert(container_names(object) == tag)
        end,
    },
}
