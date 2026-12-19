-- Finds which ways of granting an unlock reach the pending unlocks, the reward toast and the unlock screen.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 180
local WAIT_FRAMES = 60
local MOD_UNLOCK = "Progression.Mod.SGHeadwear.Vali"
local UNLOCK_VIEW = "/Game/UI/Unlocks/W_UnlockView.W_UnlockView_C"
local REWARD_CLASS = "/Game/Progression/Rewards/R_AddProgressionTags.R_AddProgressionTags_C"
local report = { steps = {}, status = "partial", calls = {} }
local loads = 0

local function step(name, value)
    report.steps[#report.steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
    util.save_table(capture_directory .. "/report.lua", report)
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
    return ok and result or nil
end

local function finish()
    report.status = "complete"
    util.save_table(capture_directory .. "/report.lua", report)
    util.write_file(capture_directory .. "/complete", report.status .. "\n")
    if mod.config.quit_when_complete then
        sg.timer.after_frames(30, function()
            local controller = sg.player.controller()
            pcall(function()
                ---@diagnostic disable-next-line: undefined-field
                sg.assets.find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
            end)
        end)
    end
end

local function count_call(name)
    report.calls[name] = (report.calls[name] or 0) + 1
end

local function pending()
    ---@type any
    local state = sg.player.state()
    local names = {}
    for _, tag in ipairs(util.list(state:GetPendingUnlocks())) do
        names[#names + 1] = util.unwrap(tag).TagName:ToString()
    end
    return #names > 0 and table.concat(names, ", ") or "none"
end

local function held_count(name)
    local count
    ---@type any
    local state = sg.player.state()
    state.ProgressionTagMap:ForEach(function(key, value)
        if key:get().TagName:ToString() == name then
            count = value:get()
        end
    end)
    return count
end

-- A seed whose unlock tag this profile doesn't hold.
local function locked_game_unlock()
    for _, item in ipairs(sg.content.items.of_kind("seed")) do
        local name = util.safe(function()
            return item.object.UnlockedTag.TagName:ToString()
        end)
        if name and name ~= "None" and name ~= "" and not held_count(name) then
            return name
        end
    end
end

local function hooks()
    sg.hooks.blueprint("W_RewardList_C:AddReward", {
        after = function()
            count_call("W_RewardList AddReward")
        end,
    })
    sg.hooks.native("NG_PlayerState:ClientReceiveReward", {
        after = function()
            count_call("ClientReceiveReward")
        end,
    })
    report.unlock_items = {}
    sg.hooks.blueprint("/Game/UI/Unlocks/W_UnlockItem.W_UnlockItem_C:Init", {
        after = function(_, ...)
            count_call("W_UnlockItem Init")
            local values = {}
            for index, param in ipairs({ ... }) do
                local value = util.safe(function()
                    return param:get()
                end)
                values[index] = util.safe(function()
                    return value.TagName:ToString()
                end) or util.safe(function()
                    return value:GetFName():ToString()
                end) or tostring(value)
            end
            local items = report.unlock_items
            items[#items + 1] = table.concat(values, " | ")
        end,
    })
    for _, name in ipairs({ "GetSortedAndFilteredUnlocks", "OnNativeInitWithTags", "BP_OnActivated" }) do
        sg.hooks.blueprint("/Game/UI/Unlocks/W_UnlockView.W_UnlockView_C:" .. name, {
            after = function()
                count_call("W_UnlockView " .. name)
            end,
        })
    end
end

local function reward_properties()
    local class = sg.assets.load(REWARD_CLASS)
    local names = {}
    ---@diagnostic disable-next-line: undefined-field
    class:ForEachProperty(function(property)
        names[#names + 1] = property:GetFName():ToString() .. ":" .. property:GetClass():GetFName():ToString()
    end)
    return table.concat(names, ", ")
end

local function give_reward(name)
    local class = sg.assets.load(REWARD_CLASS)
    ---@type any
    local state = sg.player.state()
    local reward = StaticConstructObject(class, state, FName("SGProbeReward"))
    reward.Tag = tags.struct(name)
    reward.Count = 1
    reward.Limit = 1
    state:ServerGiveReward({
        {
            Reward = reward,
            Conditions = {},
            Tags = { GameplayTags = { tags.struct(name) } },
            Text = FText("SGProbe reward"),
            OrderedTextFormatArguments = {},
        },
    }, true)
end

local function test_grants()
    attempt("reward class properties", reward_properties)
    step("pending at start", pending())
    local game_unlock = locked_game_unlock()
    step("locked game unlock", tostring(game_unlock))

    attempt("ServerAddProgressionTags with the mod unlock", function()
        ---@type any
        local state = sg.player.state()
        state:ServerAddProgressionTags({ { Tag = tags.struct(MOD_UNLOCK), Count = 1, Limit = 1, WriteSave = true } })
    end)
    sg.timer.after_frames(WAIT_FRAMES, function()
        step("mod unlock held", tostring(held_count(MOD_UNLOCK)))
        step("pending after ServerAddProgressionTags", pending())
        if game_unlock then
            attempt("ServerGiveReward with a game unlock", function()
                give_reward(game_unlock)
            end)
        end
        sg.timer.after_frames(WAIT_FRAMES, function()
            step("game unlock held", tostring(game_unlock and held_count(game_unlock)))
            step("pending after the game reward", pending())
            attempt("ServerGiveReward with the mod unlock", function()
                give_reward("Progression.Mod.SGHeadwear.Batoush")
            end)
            sg.timer.after_frames(WAIT_FRAMES, function()
                step("Batoush held", tostring(held_count("Progression.Mod.SGHeadwear.Batoush")))
                step("pending after the mod reward", pending())
                attempt("open the unlock screen", function()
                    ---@type any
                    local controller = sg.player.controller()
                    ---@diagnostic disable-next-line: undefined-field
                    local view = sg.assets
                        .find("/Script/NinjaGarden.Default__NG_UIBlueprintLibrary")
                        :PushContentToLayer_ForPlayer(
                            controller.Player,
                            tags.struct("UI.Layer.GameMenu"),
                            sg.assets.load(UNLOCK_VIEW)
                        )
                    view:OnNativeInitWithTags({
                        GameplayTags = {
                            tags.struct("Progression.Item.Wildfire"),
                            tags.struct("Progression.Mod.SGHeadwear.Batoush"),
                        },
                    })
                    return util.name(view:GetClass())
                end)
                sg.timer.after(3000, function()
                    local map = sg.player.map()
                    step("reloading", map)
                    ---@diagnostic disable-next-line: undefined-field
                    sg.assets
                        .find("/Script/Engine.Default__GameplayStatics")
                        :OpenLevel(sg.player.controller(), FName(map), true, "")
                end)
            end)
        end)
    end)
end

sg.events.on("map_loaded", function()
    loads = loads + 1
    sg.timer.after_frames(SETTLE_FRAMES, function()
        if loads == 1 then
            attempt("hooks", hooks)
            test_grants()
        else
            step("pending after reload", pending())
            finish()
        end
    end)
end)
