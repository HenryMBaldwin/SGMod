---@diagnostic disable: need-check-nil, param-type-mismatch, undefined-field, assign-type-mismatch
-- Tests for sg.enemies and the enemies section of content.json.

-- An asset manager whose cached enemy stats hold a Commoner and a Brute.
local function enemy_stats(stub)
    local stats = {
        ["/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"] = {
            MaxHealth = 20.0,
            MovementSpeed = 450.0,
            SoftClassRef = {},
        },
        ["/Game/Characters/Enemies/Majin/Brute/BP_Brute.BP_Brute_C"] = { MaxHealth = 90.0, MovementSpeed = 300.0 },
    }
    local map = {}
    function map:ForEach(fn)
        for path, entry in pairs(stats) do
            local stop = fn(stub.param(path), stub.param(entry))
            if stop then
                return
            end
        end
    end
    stub.instances.NG_AssetManager = { stub.object("NG_AssetManager_0", "NG_AssetManager", { NPCStatsMap = map }) }
    local kismet = stub.object("Default__KismetSystemLibrary", "KismetSystemLibrary")
    function kismet:Conv_SoftClassReferenceToString(reference)
        return {
            ToString = function()
                return reference
            end,
        }
    end
    stub.objects["/Script/Engine.Default__KismetSystemLibrary"] = kismet
    return stats["/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"]
end

local function logged(stub, text)
    for _, line in ipairs(stub.printed) do
        if line:find(text, 1, true) then
            return true
        end
    end
    return false
end

return {
    {
        "edit changes an enemy's stats, reads them back and restores them when removed",
        function(stub)
            local commoner = enemy_stats(stub)
            local sg = require("sgmod")
            local edit, err = sg.enemies.edit("BP_Commoner_C", { MaxHealth = 40, MovementSpeed = 500 })
            assert(edit, err)
            assert(commoner.MaxHealth == 40 and commoner.MovementSpeed == 500)
            local stats = sg.enemies.stats("BP_Commoner", { "MaxHealth", "MovementSpeed" })
            assert(stats.MaxHealth == 40 and stats.MovementSpeed == 500)
            edit:remove()
            edit:remove()
            assert(commoner.MaxHealth == 20.0 and commoner.MovementSpeed == 450.0 and not edit.active)
        end,
    },

    {
        "the later of two edits wins, removing it brings the earlier back, and unloading restores the game's",
        function(stub)
            local commoner = enemy_stats(stub)
            local enemies = require("sgmod.enemies")
            local first = enemies.add("ModA", "BP_Commoner", { MaxHealth = 40 })
            local second = enemies.add("ModB", "BP_Commoner", { MaxHealth = 60 })
            assert(commoner.MaxHealth == 60)
            assert(logged(stub, "ModA and ModB both change MaxHealth of BP_Commoner; ModB wins"))
            second:remove()
            assert(commoner.MaxHealth == 40 and first.active)
            enemies.add("ModB", "BP_Commoner", { MovementSpeed = 10 })
            stub.unload()
            assert(commoner.MaxHealth == 20.0 and commoner.MovementSpeed == 450.0)
        end,
    },

    {
        "edit reports an unknown enemy or stat and changes nothing",
        function(stub)
            local commoner = enemy_stats(stub)
            local sg = require("sgmod")
            local edit, err = sg.enemies.edit("BP_Dragon", { MaxHealth = 1 })
            assert(edit == nil and err == "the game has no stats for an enemy class named BP_Dragon", err)
            local _, stat_err = sg.enemies.edit("BP_Commoner", { MaxHealth = 1, Wingspan = 3 })
            assert(stat_err == "BP_Commoner has no numeric stat named Wingspan", stat_err)
            local _, struct_err = sg.enemies.edit("BP_Commoner", { SoftClassRef = 3 })
            assert(struct_err == "BP_Commoner has no numeric stat named SoftClassRef", struct_err)
            assert(commoner.MaxHealth == 20.0)
            local ok, call_err = pcall(sg.enemies.edit, "BP_Commoner", { MaxHealth = "lots" })
            assert(not ok and tostring(call_err):find("fields must map stat names to numbers", 1, true), call_err)
            stub.instances.NG_AssetManager = nil
            local _, manager_err = sg.enemies.edit("BP_Commoner", { MaxHealth = 1 })
            assert(manager_err == "NG_AssetManager not found", manager_err)
        end,
    },

    {
        "content.json's enemies section is checked and applied",
        function(stub)
            local commoner = enemy_stats(stub)
            local from_file = require("sgmod.register.from_file")
            local path = SGMOD_ROOT .. "/content_enemies.json"
            local function read(text)
                local file = assert(io.open(path, "w"))
                file:write(text)
                file:close()
                return from_file.read(path)
            end
            local content, err = read([[{ "enemies": [ { "enemy": "BP_Commoner", "set": { "MaxHealth": 35 } } ] }]])
            assert(content and #content.enemies == 1, err)
            local applied = from_file.edit_enemies("BalanceMod", "content.json", {
                content.enemies[1],
                { enemy = "BP_Dragon", set = { MaxHealth = 1 } },
            })
            assert(applied == 1 and commoner.MaxHealth == 35)
            assert(
                logged(stub, "content.json: enemy BP_Dragon: the game has no stats for an enemy class named BP_Dragon")
            )
            local _, problems = read([[
{ "enemies": [ { "enemy": 3, "set": { "MaxHealth": "lots" }, "extra": 1 }, { "enemy": "BP_Brute" } ] }]])
            for _, expected in ipairs({
                'enemies[1]: unknown field "extra"',
                'enemies[1]: enemy must be an enemy class, such as "BP_Commoner"',
                "enemies[1]: set.MaxHealth must be a number",
                "enemies[2]: set must be an object of stats",
            }) do
                assert(problems:find(expected, 1, true), expected .. "\n" .. problems)
            end
            os.remove(path)
        end,
    },
}
