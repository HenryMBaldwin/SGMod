-- Lists the hub's actors and NPCs, then adds a locked item's unlock tag and records what the game shows.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SCREENSHOT_WAIT_FRAMES = 120
local NPC_PATTERN = "[Nn][Pp][Cc]"
local INTERESTING = { "npc", "vendor", "merchant", "shop", "smith", "arsenal", "statue", "quest", "interact", "dialog" }
local report = { steps = {}, status = "partial" }
local loads = 0

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    if ok then
        step(name, result == nil and "done" or result)
        return result
    end
    step(name, "error: " .. tostring(result))
end

local function system_library()
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function gameplay_statics()
    return sg.assets.find("/Script/Engine.Default__GameplayStatics")
end

local function screenshot(name)
    local controller = sg.player.controller()
    system_library():ExecuteConsoleCommand(controller, "HighResShot 1280x720", controller)
    step("screenshot", name)
end

local function finish()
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

local function is_interesting(class_path)
    local lower = class_path:lower()
    for _, word in ipairs(INTERESTING) do
        if lower:find(word, 1, true) then
            return true
        end
    end
    return false
end

local function component_classes(actor)
    local names = {}
    local components = actor:K2_GetComponentsByClass(sg.assets.find("/Script/Engine.ActorComponent"))
    for index = 1, #components do
        local component = components[index]:get()
        names[#names + 1] = component:GetFName():ToString() .. "=" .. component:GetClass():GetFName():ToString()
    end
    table.sort(names)
    return table.concat(names, ", ")
end

local function list_actors()
    local counts = {}
    local interesting = {}
    for _, actor in ipairs(FindAllOf("Actor") or {}) do
        local class_path = actor:GetClass():GetFullName()
        if class_path:find("/Game/", 1, true) then
            counts[class_path] = (counts[class_path] or 0) + 1
            if is_interesting(class_path) or class_path:find(NPC_PATTERN) then
                ---@diagnostic disable-next-line: undefined-field
                local location = actor:K2_GetActorLocation()
                interesting[#interesting + 1] = string.format(
                    "%s at (%.0f, %.0f, %.0f): %s",
                    actor:GetFName():ToString(),
                    location.X,
                    location.Y,
                    location.Z,
                    component_classes(actor)
                )
            end
        end
    end
    local classes = {}
    for class_path, count in pairs(counts) do
        classes[#classes + 1] = string.format("%3d %s", count, class_path)
    end
    table.sort(classes)
    report.hub_classes = classes
    report.hub_npcs = interesting
    step("hub classes", #classes)
    step("interesting actors", #interesting)
end

local NPC_CLASSES = { "BP_Vagabond_C", "BP_Blacksmith_Hub_C", "BP_TheWitness_Run_C", "BP_Mujica_C" }

local function describe_npc_classes()
    local classes = {}
    for _, class_name in ipairs(NPC_CLASSES) do
        local actor = FindFirstOf(class_name)
        if actor and actor:IsValid() then
            local chain = {}
            local class = actor:GetClass()
            while class and class:IsValid() do
                chain[#chain + 1] = class:GetFullName()
                class = class:GetSuperStruct()
            end
            local functions = {}
            actor:GetClass():ForEachFunction(function(fn)
                functions[#functions + 1] = fn:GetFName():ToString()
            end)
            table.sort(functions)
            local properties = {}
            actor:GetClass():ForEachProperty(function(property)
                properties[#properties + 1] = property:GetFName():ToString()
                    .. ":"
                    ---@diagnostic disable-next-line: undefined-field
                    .. property:GetClass():GetFName():ToString()
            end)
            classes[class_name] = {
                chain = table.concat(chain, " < "),
                functions = table.concat(functions, ", "),
                properties = table.concat(properties, ", "),
            }
        end
    end
    report.npc_classes = classes
end

local function tag_name(tag)
    return tag.TagName:ToString()
end

local function pending_unlocks(state)
    local names = {}
    local pending = state:GetPendingUnlocks()
    for index = 1, #pending do
        local entry = pending[index]
        local ok, text = pcall(function()
            return tag_name(entry:get())
        end)
        names[#names + 1] = ok and text or tostring(entry)
    end
    return table.concat(names, ", ")
end

local function locked_item(state)
    for _, item in ipairs(sg.content.items.all()) do
        local object = item.object
        local tag = object.UnlockedTag and tag_name(object.UnlockedTag)
        if tag and tag ~= "None" and tag ~= "" and not state:HasMatchingProgressionTag(object.UnlockedTag, 1) then
            return item, object.UnlockedTag, tag
        end
    end
end

local function watch_rewards()
    sg.hooks.blueprint("/Game/UI/Reward/W_RewardList.W_RewardList_C:AddReward", {
        after = function()
            step("reward toast", "W_RewardList:AddReward called")
        end,
    })
    sg.hooks.native("/Script/NinjaGarden.NG_Reward:ClientOnRewarded", {
        after = function()
            step("reward", "NG_Reward:ClientOnRewarded called")
        end,
    })
    sg.hooks.native("/Script/NinjaGarden.NG_PlayerState:GetPendingUnlocks", {
        after = function()
            report.pending_reads = (report.pending_reads or 0) + 1
        end,
    })
end

local function add_unlock()
    local state = sg.player.state()
    attempt("progression initialized", function()
        return state.ProgressionInitialized
    end)
    attempt("pending unlocks before", function()
        return pending_unlocks(state)
    end)
    local item, tag, name = locked_item(state)
    if not item then
        step("locked item", "none found")
        return false
    end
    step("locked item", string.format("%s %s (%s)", item.kind, item.id, name))
    report.unlock_tag = name
    attempt("ServerAddProgressionTag", function()
        state:ServerAddProgressionTag(tag, 1, 1, false)
        return "called"
    end)
    sg.timer.after_frames(10, function()
        attempt("has tag after", function()
            return state:HasMatchingProgressionTag(tag, 1)
        end)
        attempt("pending unlocks after", function()
            return pending_unlocks(state)
        end)
    end)
    return true
end

local function reload_hub()
    local map = sg.player.map()
    step("reloading", map)
    gameplay_statics():OpenLevel(sg.player.controller(), FName(map), true, "")
end

watch_rewards()
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 1 then
        attempt("list actors", list_actors)
        attempt("describe npc classes", describe_npc_classes)
        sg.events.on("catalog_ready", function()
            local added = add_unlock()
            sg.timer.after_frames(SCREENSHOT_WAIT_FRAMES, function()
                screenshot("after adding the tag")
                if not added then
                    finish()
                    return
                end
                sg.timer.after_frames(30, reload_hub)
            end)
        end)
    elseif loads == 2 then
        sg.timer.after_frames(SCREENSHOT_WAIT_FRAMES, function()
            attempt("pending unlocks after reload", function()
                return pending_unlocks(sg.player.state())
            end)
            attempt("has tag after reload", function()
                local item = sg.content.items.by_tag(report.unlock_tag)
                return item and sg.player.state():HasMatchingProgressionTag(item.object.UnlockedTag, 1)
            end)
            screenshot("after reloading the hub")
            sg.timer.after_frames(60, finish)
        end)
    end
end)
