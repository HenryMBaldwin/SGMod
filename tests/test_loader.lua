local function listing(folders)
    local result = {}
    for name, files in pairs(folders) do
        local directory = { __files = {} }
        for _, file in ipairs(files) do
            if file == "scripts/main.lua" then
                directory.scripts = { __files = { { __name = "main.lua" } } }
            else
                table.insert(directory.__files, { __name = file })
            end
        end
        result[name] = directory
    end
    return result
end

local function write(path, text)
    os.execute('mkdir -p "' .. path:match("^(.*)/[^/]+$") .. '"')
    local file = assert(io.open(path, "w"))
    file:write(text)
    file:close()
end

local function mod(name, dependencies)
    return { folder = name, name = name, dependencies = dependencies or {}, data_only = true }
end

local function names(mods)
    local result = {}
    for i, entry in ipairs(mods) do
        result[i] = entry.name
    end
    return table.concat(result, " ")
end

return {
    {
        "lists folders with their files and whether they have Lua",
        function()
            local loader = require("sgmod.loader")
            local folders = loader.mod_folders(listing({
                Data = { "content.json", "Enabled.txt" },
                Code = { "enabled.txt", "scripts/main.lua" },
                shared = { "x.lua" },
            }))
            assert(#folders == 2 and folders[1].folder == "Code" and folders[2].folder == "Data")
            assert(folders[1].has_scripts and not folders[2].has_scripts)
            assert(folders[2].files["enabled.txt"] and folders[2].files["content.json"])
        end,
    },

    {
        "reads mods.txt the way UE4SS does",
        function()
            write(SGMOD_ROOT .. "/mods.txt", "; comment : 1\nOn : 1\nOff : 0\n  Spaced  :  1  \nx:1\n")
            local switched = require("sgmod.loader").mods_txt()
            assert(switched.On.enabled and not switched.Off.enabled and switched.Spaced.enabled)
            assert(switched.On.position == 1 and switched.Off.position == 2 and switched.Spaced.position == 3)
            assert(switched.x == nil and switched[";comment"] == nil)
        end,
    },

    {
        "takes enabled folders with content.json and names them from their manifests",
        function()
            write(SGMOD_ROOT .. "/FolderA/manifest.json", '{ "name": "Alpha", "dependencies": ["Someone-Beta-1.0.0"] }')
            write(SGMOD_ROOT .. "/Listed/manifest.json", '{ "name": "Listed" }')
            write(SGMOD_ROOT .. "/Broken/manifest.json", "{ nope")
            local loader = require("sgmod.loader")
            local mods, problems = loader.content_mods(
                loader.mod_folders(listing({
                    FolderA = { "content.json", "enabled.txt", "scripts/main.lua" },
                    Listed = { "content.json" },
                    Off = { "content.json" },
                    NoContent = { "enabled.txt" },
                    Broken = { "content.json", "enabled.txt" },
                })),
                { Listed = { enabled = true, position = 1 }, Off = { enabled = false, position = 2 } }
            )
            assert(names(mods) == "Alpha Listed", names(mods))
            assert(mods[1].folder == "FolderA" and mods[1].dependencies[1] == "Beta" and not mods[1].data_only)
            assert(mods[2].data_only and mods[2].position == 1 and mods[1].position == nil)
            assert(#problems == 1 and problems[1]:find("Broken/manifest.json", 1, true), problems[1])
        end,
    },

    {
        "skips a second folder with the same mod name",
        function()
            write(SGMOD_ROOT .. "/One/manifest.json", '{ "name": "Same" }')
            write(SGMOD_ROOT .. "/Two/manifest.json", '{ "name": "Same" }')
            local loader = require("sgmod.loader")
            local mods, problems = loader.content_mods(
                loader.mod_folders(listing({
                    One = { "content.json", "enabled.txt" },
                    Two = { "content.json", "enabled.txt" },
                })),
                {}
            )
            assert(#mods == 1 and mods[1].folder == "One")
            assert(problems[1]:find("skipping Two", 1, true), problems[1])
        end,
    },

    {
        "orders mods after their dependencies, then by name",
        function()
            local ordered, cycle = require("sgmod.loader").order({
                mod("Zeta"),
                mod("Alpha", { "Zeta" }),
                mod("Beta"),
                mod("Gamma", { "Alpha", "Missing" }),
            })
            assert(names(ordered) == "Beta Zeta Alpha Gamma", names(ordered))
            assert(cycle == nil)
        end,
    },

    {
        "orders mods that don't depend on each other by mods.txt position, unlisted ones last",
        function()
            local function listed(name, position, dependencies)
                local entry = mod(name, dependencies)
                entry.position = position
                return entry
            end
            local ordered = require("sgmod.loader").order({
                listed("Alpha", 3),
                listed("Zeta", 1),
                mod("Beta"),
                listed("Gamma", 2, { "Alpha" }),
            })
            assert(names(ordered) == "Zeta Alpha Gamma Beta", names(ordered))
        end,
    },

    {
        "puts mods in a dependency cycle last, by name",
        function()
            local ordered, cycle = require("sgmod.loader").order({
                mod("B", { "A" }),
                mod("A", { "B" }),
                mod("C"),
                mod("D", { "A" }),
            })
            assert(names(ordered) == "C A B D", names(ordered))
            assert(cycle == "A, B, D", cycle)
        end,
    },

    {
        "logs a mod whose content.json fails its checks and loads the rest",
        function(stub)
            write(SGMOD_ROOT .. "/Good/content.json", '{ "items": [] }')
            write(SGMOD_ROOT .. "/Bad/content.json", '{ "items": [ { "id": "x" } ] }')
            local loaded = require("sgmod.loader").run(listing({
                Good = { "content.json", "enabled.txt" },
                Bad = { "content.json", "enabled.txt" },
            }))
            assert(names(loaded) == "Good", names(loaded))
            local logged = false
            for _, line in ipairs(stub.printed) do
                logged = logged or line:find("Bad/content.json", 1, true) ~= nil
            end
            assert(logged)
        end,
    },
    {
        "sg.content.section reads one mod's section from every enabled mod, in load order",
        function()
            write(SGMOD_ROOT .. "/Framework/content.json", "{}")
            write(
                SGMOD_ROOT .. "/HatA/manifest.json",
                '{ "name": "HatA", "dependencies": ["someone-Framework-0.1.0", "someone-HatB-0.1.0"] }'
            )
            write(SGMOD_ROOT .. "/HatA/content.json", '{ "Framework": { "hats": ["a"] } }')
            write(SGMOD_ROOT .. "/HatB/content.json", '{ "Framework": { "hats": ["b"] } }')
            write(SGMOD_ROOT .. "/Other/content.json", '{ "items": [] }')
            local sections = require("sgmod").content.section(
                "Framework",
                listing({
                    Framework = { "content.json", "enabled.txt" },
                    HatA = { "content.json", "manifest.json", "enabled.txt" },
                    HatB = { "content.json", "enabled.txt" },
                    Other = { "content.json", "enabled.txt" },
                })
            )
            assert(#sections == 2, #sections)
            assert(sections[1].mod == "HatB" and sections[1].value.hats[1] == "b")
            assert(sections[2].mod == "HatA" and sections[2].folder == "HatA")
        end,
    },

    {
        "declares a data-only mod's unlocks and accepts sections for the mods it depends on",
        function()
            write(
                SGMOD_ROOT .. "/Hats/manifest.json",
                '{ "name": "Hats", "dependencies": ["someone-Framework-0.1.0"] }'
            )
            write(
                SGMOD_ROOT .. "/Hats/content.json",
                [[{ "unlocks": ["Crown"],
                    "drops": [{ "enemy": "BP_BerserkerBoss", "chance": 0.1, "unlock": "Crown" }],
                    "Framework": {} }]]
            )
            local loaded =
                require("sgmod.loader").run(listing({ Hats = { "content.json", "manifest.json", "enabled.txt" } }))
            assert(names(loaded) == "Hats", names(loaded))
            local core_paths = require("sgmod.core.paths")
            local tags = require("sgmod.core.util").read_file(core_paths.tags_directory .. "/SGMod_Hats.ini")
            assert(tags and tags:find("Progression.Mod.Hats.Crown", 1, true), tags)
        end,
    },
}
