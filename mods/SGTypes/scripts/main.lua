-- SGTypes: generates UE4SS Lua types for the game in the hub, then quits.

---@diagnostic disable: undefined-global

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod()

local complete_path = mod.paths.root .. "/capture/complete"
local finished = false

local function quit_game()
    local controller = sg.player.controller()
    pcall(function()
        sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

local function generate()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true
    for _, path in pairs(sg.game.paths.classes) do
        if path:sub(1, 6) == "/Game/" then
            sg.assets.load(path)
        end
    end
    local ok, err = pcall(GenerateLuaTypes)
    if not ok then
        mod.log:error("GenerateLuaTypes failed: %s", tostring(err))
    end
    util.write_file(complete_path, (ok and "complete" or "failed") .. "\n")
    sg.timer.after_frames(1, quit_game)
end

sg.events.on("hud_ready", generate)
sg.events.on("catalog_ready", generate)
