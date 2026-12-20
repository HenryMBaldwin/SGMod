-- Grants SGHeadwear's unlocks, reloads the hub and checks SGCosmeticsFramework puts the equipped hat on.
-- Expects SGCosmeticsFramework's cloud state to equip SGHeadwear.Vali, and deletes that state when done.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 120
local UNLOCKS = { "Progression.Item.Mod.SGHeadwear.Vali", "Progression.Item.Mod.SGHeadwear.Batoush" }
local HAT_MESHES = { "SK_Vali_Hat", "SM_Batoush_Hat" }
local report = { steps = {}, status = "partial" }
local loads = 0

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function system_library()
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function mesh_name(component)
    return util.safe(function()
        return component:GetSkeletalMeshAsset():GetFName():ToString()
    end) or util.safe(function()
        return component.StaticMesh:GetFName():ToString()
    end)
end

local function hats_on_player()
    local found = {}
    ---@type any
    local pawn = sg.player.controller().Pawn
    for _, child in ipairs(util.list(pawn.Mesh.AttachChildren)) do
        local name = mesh_name(util.unwrap(child))
        for _, hat in ipairs(HAT_MESHES) do
            if name == hat then
                found[#found + 1] = hat
            end
        end
    end
    table.sort(found)
    return #found > 0 and table.concat(found, ", ") or "none"
end

local function finish()
    os.remove(require("sgmod.core.paths").cloud_saves_directory() .. "/sgmod_SGCosmeticsFramework.sav")
    report.status = "complete"
    util.save_table(capture_directory .. "/report.lua", report)
    util.write_file(capture_directory .. "/complete", report.status .. "\n")
    if mod.config.quit_when_complete then
        sg.timer.after_frames(30, function()
            local controller = sg.player.controller()
            pcall(function()
                system_library():QuitGame(controller, controller, 0, true)
            end)
        end)
    end
end

sg.events.on("map_loaded", function()
    loads = loads + 1
    sg.timer.after_frames(SETTLE_FRAMES, function()
        step("hats on load " .. loads, hats_on_player())
        if loads == 1 then
            for _, unlock in ipairs(UNLOCKS) do
                local granted, err = sg.unlocks.grant(unlock)
                step("grant " .. unlock, granted and "granted" or err)
            end
            sg.timer.after_frames(30, function()
                local map = sg.player.map()
                step("reloading", map)
                sg.assets
                    .find("/Script/Engine.Default__GameplayStatics")
                    :OpenLevel(sg.player.controller(), FName(map), true, "")
            end)
        else
            local controller = sg.player.controller()
            system_library():ExecuteConsoleCommand(controller, "HighResShot 1280x720", controller)
            sg.timer.after_frames(60, finish)
        end
    end)
end)
