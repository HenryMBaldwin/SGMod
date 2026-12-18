-- SGProbeRoot: checks which construction flags keep an unreferenced item clone alive through garbage collection.

---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod()

local capture_directory = mod.paths.root .. "/capture"
local report_path = capture_directory .. "/report.lua"
local complete_path = capture_directory .. "/complete"

local RF_MARK_AS_ROOT_SET = 0x80
local INTERNAL_ROOT_SET = 0x40000000
-- Frames given to the engine to run the requested collection.
local COLLECT_FRAMES = 30

local VARIANTS = {
    { name = "plain", flags = 0, internal = 0 },
    { name = "mark_as_root_set", flags = RF_MARK_AS_ROOT_SET, internal = 0 },
    { name = "internal_root_set", flags = 0, internal = INTERNAL_ROOT_SET },
}

---@type table<string, any>
local report = { variants = {} }
local finished = false

local function finish(status)
    report.status = status
    util.save_table(report_path, report)
    util.write_file(complete_path, status .. "\n")
    sg.timer.after_frames(1, function()
        local controller = sg.player.controller()
        pcall(function()
            StaticFindObject("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
        end)
    end)
end

local function collect_garbage()
    return select(
        2,
        pcall(function()
            StaticFindObject("/Script/Engine.Default__KismetSystemLibrary"):CollectGarbage()
        end)
    ) or true
end

local function run()
    if finished or sg.player.map() ~= sg.game.paths.maps.hub or not sg.ui.root() or not sg.content.items.ready() then
        return
    end
    finished = true
    local source = sg.content.items.of_kind("seed")[1].object
    local clones = {}
    for index, variant in ipairs(VARIANTS) do
        local entry = { name = variant.name }
        local ok, made = pcall(function()
            return StaticConstructObject(
                source:GetClass(),
                StaticFindObject("/Engine/Transient"),
                FName("SGModProbeRoot" .. index),
                variant.flags,
                variant.internal,
                false,
                false,
                source
            )
        end)
        entry.created = ok and util.valid(made) or tostring(made)
        if ok and util.valid(made) then
            clones[variant.name] = made
            entry.address = util.address(made)
            entry.has_mark_flag = util.safe(function()
                return made:HasAnyFlags(RF_MARK_AS_ROOT_SET)
            end)
            entry.has_internal_root = util.safe(function()
                return made:HasAnyInternalFlags(INTERNAL_ROOT_SET)
            end)
        end
        report.variants[variant.name] = entry
    end
    report.first_collect = collect_garbage()
    sg.timer.after_frames(COLLECT_FRAMES, function()
        report.second_collect = collect_garbage()
        sg.timer.after_frames(COLLECT_FRAMES, function()
            for name, clone in pairs(clones) do
                local entry = report.variants[name]
                entry.valid_after = util.valid(clone)
                entry.name_after = util.safe(function()
                    return clone.ItemName:ToString()
                end)
            end
            finish("complete")
        end)
    end)
end

sg.events.on("hud_ready", run)
sg.events.on("catalog_ready", run)
