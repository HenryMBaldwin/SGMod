-- Checks which unlocks the game's unlock screen shows, and how hidden items whose unlock tag is a mod's unlock look there.
-- Needs the Progression.Item, .Utility and .Mushroom SGProbe_Batoush tags in a tag file, and a windowed game for the screenshot.

local sg = require("sgmod")
local util = require("sgmod.core.util")
local tags = require("sgmod.core.tags")

local mod = sg.mod({ config = { quit_when_complete = true } })

local capture_directory = mod.paths.root .. "/capture"
local SETTLE_FRAMES = 180
local WAIT_FRAMES = 60
local mod_config = { unlock = "Progression.Item.SGProbe_Batoush" }
local UNLOCK = mod_config.unlock
local UNLOCK_VIEW = "/Game/UI/Unlocks/W_UnlockView.W_UnlockView_C"
local REWARD_CLASS = "/Game/Progression/Rewards/R_AddProgressionTags.R_AddProgressionTags_C"
local report = { steps = {}, status = "partial", unlock_items = {} }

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

local function pending()
    ---@type any
    local state = sg.player.state()
    local names = {}
    for _, tag in ipairs(util.list(state:GetPendingUnlocks())) do
        names[#names + 1] = util.unwrap(tag).TagName:ToString()
    end
    return #names > 0 and table.concat(names, ", ") or "none"
end

local function item_for(tag)
    ---@diagnostic disable-next-line: undefined-field
    local item = sg.assets.find(sg.game.paths.objects.item_library):GetItemAssetFromProgressionTag(tags.struct(tag), {})
    return util.valid(item) and (util.name(item) .. " / " .. item.ItemName:ToString()) or "none"
end

local function hidden_item(kind, source_id, id, name, unlock)
    local source = sg.content.items.get(kind, source_id)
    if not source then
        return "no " .. kind .. " named " .. source_id
    end
    local copy, err = sg.register.clone(source, { id = id, name = name, description = "A cosmetic from SGHeadwear." })
    if not copy then
        return err
    end
    copy.object.bCanDrop = false
    copy.object.UnlockedTag = tags.struct(unlock)
    local ok, register_err = sg.register.item(copy)
    return ok and copy.tag or register_err
end

local function register_hidden_item()
    return hidden_item("seed", "Wildfire", "BatoushHelm", "Gatekeeper Batoush's Helm", UNLOCK)
        .. ", "
        .. hidden_item("relic", "Taunt", "ValiVeil", "Great Sister Vali's Veil", "Progression.Utility.SGProbe_Batoush")
        .. ", "
        .. hidden_item("calling", "SturdyDwarfleaf", "Crown", "A Calling Crown", "Progression.Mushroom.SGProbe_Batoush")
end

local function hooks()
    report.lookups = {}
    for _, name in ipairs({
        "NG_ItemBlueprintFunctionLibrary:GetItemAssetFromProgressionTag",
        "NG_ItemBlueprintFunctionLibrary:GetInventoryItemAssetFromTag",
        "NG_ItemBlueprintFunctionLibrary:GetItemFromName",
    }) do
        sg.hooks.native(name, {
            after = function(_, result, first)
                local lookups = report.lookups
                if #lookups < 40 then
                    local argument = util.safe(function()
                        return first:get().TagName:ToString()
                    end) or util.safe(function()
                        return first:get():ToString()
                    end) or "?"
                    local returned = util.safe(function()
                        return util.name(result:get())
                    end) or "?"
                    lookups[#lookups + 1] = name:match(":(.*)") .. "(" .. argument .. ") = " .. returned
                end
            end,
        })
    end
    sg.hooks.blueprint("/Game/UI/Unlocks/W_UnlockItem.W_UnlockItem_C:Init", {
        after = function(_, _, tag)
            local items = report.unlock_items
            items[#items + 1] = util.safe(function()
                return tag:get().TagName:ToString()
            end) or "?"
        end,
    })
end

local function give_reward(tag)
    local class = sg.assets.load(REWARD_CLASS)
    ---@type any
    local state = sg.player.state()
    local reward = StaticConstructObject(class, state, FName("SGProbeReward"))
    reward.Tag = tags.struct(tag)
    reward.Count = 1
    reward.Limit = 1
    state:ServerGiveReward({
        {
            Reward = reward,
            Conditions = {},
            Tags = { GameplayTags = { tags.struct(tag) } },
            Text = FText("Gatekeeper Batoush's Helm"),
            OrderedTextFormatArguments = {},
        },
    }, true)
end

local function open_unlock_view(unlocks)
    ---@type any
    local controller = sg.player.controller()
    local container = {}
    for i, name in ipairs(unlocks) do
        container[i] = tags.struct(name)
    end
    ---@diagnostic disable-next-line: undefined-field
    local view = sg.assets.find("/Script/NinjaGarden.Default__NG_UIBlueprintLibrary"):PushContentToLayer_ForPlayer(
        controller.Player,
        tags.struct("UI.Layer.GameMenu"),
        sg.assets.load(UNLOCK_VIEW)
    )
    view:OnNativeInitWithTags({ GameplayTags = container })
end

sg.events.on("catalog_ready", function()
    attempt("register the hidden item", register_hidden_item)
end)

sg.events.on("map_loaded", function()
    sg.timer.after_frames(SETTLE_FRAMES, function()
        attempt("hooks", hooks)
        attempt("item for Progression.Item.Wildfire", function()
            return item_for("Progression.Item.Wildfire")
        end)
        attempt("item for " .. UNLOCK, function()
            return item_for(UNLOCK)
        end)
        step("held at start", sg.unlocks.has(UNLOCK))
        step("pending at start", pending())
        attempt("give the reward", function()
            give_reward(UNLOCK)
        end)
        sg.timer.after_frames(WAIT_FRAMES, function()
            step("held after reward", sg.unlocks.has(UNLOCK))
            step("pending after reward", pending())
            attempt("open the unlock screen", function()
                open_unlock_view({
                    "Progression.Item.Wildfire",
                    UNLOCK,
                    "Progression.Utility.SGProbe_Batoush",
                    "Progression.Mushroom.SGProbe_Batoush",
                })
            end)
            sg.timer.after(2500, function()
                attempt("screenshot", function()
                    local controller = sg.player.controller()
                    ---@diagnostic disable-next-line: undefined-field
                    sg.assets
                        .find("/Script/Engine.Default__KismetSystemLibrary")
                        :ExecuteConsoleCommand(controller, "shot showui", controller)
                end)
                sg.timer.after(3000, finish)
            end)
        end)
    end)
end)
