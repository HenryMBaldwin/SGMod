-- Reads the game's data tables and the asset manager's content lists, and adds and removes a table row.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

local TABLES = { "LevelData", "EventData", "LootData", "EnemyData" }
local LISTS = { "Items", "Curses", "Classes", "Weapons", "Mushrooms", "AwarenessAssets", "Quests", "NPCLoot" }
local SETTLE_FRAMES = 120

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or result) or ("error: " .. tostring(result)))
    return ok and result or nil
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        ---@diagnostic disable-next-line: undefined-field
        sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

local function row_count(table_asset)
    local count = 0
    for _ in pairs(table_asset:GetRowMap()) do
        count = count + 1
    end
    return count
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        ---@type table<string, any>
        local tables = {}
        for _, name in ipairs(TABLES) do
            attempt("table " .. name, function()
                local path = string.format("/Game/Data/%s.%s", name, name)
                local table_asset = sg.assets.load(path)
                tables[name] = table_asset
                return string.format(
                    "%s, %d rows of %s",
                    util.class_name(table_asset),
                    row_count(table_asset),
                    util.name(table_asset:GetRowStruct())
                )
            end)
        end
        attempt("level row", function()
            local row = tables.LevelData:FindRow("Majin_Eventroom")
            return string.format(
                "type %s, domain %s, weight %s, title %s",
                tostring(row.Type),
                tostring(row.Domain),
                tostring(row.Weight),
                row.Title:ToString()
            )
        end)
        attempt("event row", function()
            local row = tables.EventData:FindRow("Brawl")
            return string.format("weight %s", tostring(row.Weight))
        end)
        attempt("add a row", function()
            local events = tables.EventData
            local before = row_count(events)
            local brawl = events:FindRow("Brawl")
            events:AddRow("SGProbeTables_Event", { SoftClassRef = brawl.SoftClassRef, Weight = 0.0 })
            local added = events:FindRow("SGProbeTables_Event")
            local text = string.format(
                "%d rows before, %d after, the new row's weight %s",
                before,
                row_count(events),
                tostring(added and added.Weight)
            )
            events:RemoveRow("SGProbeTables_Event")
            return text .. string.format(", %d after removing it", row_count(events))
        end)
        attempt("asset manager lists", function()
            ---@type any
            local manager = sg.find.first(sg.game.paths.short_name(sg.game.paths.classes.asset_manager))
            local parts = {}
            for _, name in ipairs(LISTS) do
                parts[#parts + 1] = name
                    .. " "
                    .. tostring(util.safe(function()
                        return manager[name]:GetArrayNum()
                    end))
            end
            return table.concat(parts, ", ")
        end)
        attempt("first curse", function()
            ---@type any
            local manager = sg.find.first(sg.game.paths.short_name(sg.game.paths.classes.asset_manager))
            local curse = util.unwrap(manager.Curses[1])
            return string.format("%s: %s, weight %s", util.name(curse), curse.Name:ToString(), tostring(curse.Weight))
        end)
        attempt("append to the curse list", function()
            ---@type any
            local manager = sg.find.first(sg.game.paths.short_name(sg.game.paths.classes.asset_manager))
            local curses = util.list(manager.Curses)
            local before = #curses
            local longer = { table.unpack(curses) }
            longer[#longer + 1] = curses[1]
            manager.Curses = longer
            local after = #manager.Curses
            local last = util.name(util.unwrap(manager.Curses[after]))
            manager.Curses = curses
            return string.format(
                "%d before, %d after, last %s, %d restored, first still %s",
                before,
                after,
                last,
                #manager.Curses,
                util.name(util.unwrap(manager.Curses[1]))
            )
        end)
        local function say(text)
            mod.log:info("about to %s", text)
        end
        say("find the commoner's row")
        local row = tables.EnemyData:FindRow("Attaresh_Commoner")
        say("read its max health")
        local before = row.MaxHealth
        step("commoner row max health", before)
        say("read its movement speed")
        step("commoner row movement speed", row.MovementSpeed)
        say("write its max health")
        row.MaxHealth = 777.0
        say("read it back")
        step("commoner row max health after the write", tables.EnemyData:FindRow("Attaresh_Commoner").MaxHealth)
        say("restore it")
        tables.EnemyData:FindRow("Attaresh_Commoner").MaxHealth = before
        step("commoner row max health restored", tables.EnemyData:FindRow("Attaresh_Commoner").MaxHealth)
        finish()
    end)
end)
