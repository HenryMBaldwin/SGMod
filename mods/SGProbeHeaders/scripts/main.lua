-- Has UE4SS write C++ headers for the game's classes once the hub has loaded, then quits.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

sg.events.on("map_loaded", function()
    sg.timer.after_frames(120, function()
        local ok, err = pcall(GenerateUHTCompatibleHeaders)
        mod.log:info("headers: %s", ok and "written" or tostring(err))
        util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
        util.save_table(mod.paths.root .. "/capture/report.lua", { status = ok and "complete" or "failed" })
        local controller = sg.player.controller()
        ---@diagnostic disable-next-line: undefined-field
        sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end)
