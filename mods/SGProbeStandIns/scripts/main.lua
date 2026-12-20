-- Checks an item, an effect and a Blueprint subclass that were built against stand-ins of the game's classes.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

local ITEM = "/Game/Mods/SGProbeStandIns/Item_ProbeFused.Item_ProbeFused"
local NPC_CLASS = "/Game/Mods/SGProbeStandIns/BP_ProbeNpc.BP_ProbeNpc_C"
local INTERACT_ACTION = "/Game/Input/Actions/IA_Interact.IA_Interact"
local SETTLE_FRAMES = 60
local PROMPT_FRAMES = 90
local INTERACT_HOLD_FRAMES = 10
local SPAWN_DISTANCE_CM = 150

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

local function attributes()
    ---@type any
    local state = sg.player.state()
    local set = state.PlayerAttributeSet
    return string.format("Swiftness %s, Strength %s", set.Swiftness.CurrentValue, set.Strength.CurrentValue)
end

local function popup_text()
    local found = {}
    for _, popup in ipairs(FindAllOf("W_InteractPopup_C") or {}) do
        ---@type any
        local widget = popup
        local text = util.safe(function()
            return widget.CommonInteractionText:GetText():ToString()
        end)
        if text then
            found[#found + 1] = string.format("visible %s, text %q", tostring(widget:IsVisible()), text)
        end
    end
    return #found > 0 and table.concat(found, "; ") or "none live"
end

local function press_interact(done)
    local input = FindFirstOf("EnhancedInputLocalPlayerSubsystem")
    local interact = sg.assets.load(INTERACT_ACTION)
    local held = 0
    local function hold()
        held = held + 1
        ---@diagnostic disable-next-line: undefined-field
        input:InjectInputVectorForAction(interact, { X = 1, Y = 0, Z = 0 }, {}, {})
        if held < INTERACT_HOLD_FRAMES then
            sg.timer.after_frames(1, hold)
        else
            sg.timer.after_frames(PROMPT_FRAMES, done)
        end
    end
    hold()
end

-- Places the mod's Blueprint subclass of the game's interactable in front of the player and interacts with it.
local function test_blueprint()
    local interactions = 0
    ---@type any
    local npc = attempt("place blueprint", function()
        ---@type any
        local pawn = sg.player.controller().Pawn
        local location = pawn:K2_GetActorLocation()
        local forward = pawn:GetActorForwardVector()
        local placed = sg.interactable.spawn({
            map = sg.player.map() or "L_Hub",
            location = {
                X = location.X + forward.X * SPAWN_DISTANCE_CM,
                Y = location.Y + forward.Y * SPAWN_DISTANCE_CM,
                Z = location.Z,
            },
            class = NPC_CLASS,
            on_interact = function(interacting_pawn)
                interactions = interactions + 1
                mod.log:info("on_interact with %s", tostring(util.name(interacting_pawn)))
            end,
        })
        return placed.actor
    end)
    if not util.valid(npc) then
        return finish()
    end
    attempt("blueprint class", function()
        return npc:GetClass():GetFullName()
    end)
    attempt("blueprint parent", function()
        return npc:GetClass():GetSuperStruct():GetFullName()
    end)
    attempt("is the game's interactable", function()
        return npc:IsA(sg.assets.load(sg.game.paths.classes.interactable))
    end)
    attempt("collider", function()
        return util.name(npc.InteractableCollider:GetClass())
    end)
    sg.timer.after_frames(PROMPT_FRAMES, function()
        attempt("popup", popup_text)
        press_interact(function()
            step("interactions", interactions)
            finish()
        end)
    end)
end

local started = false
sg.events.on("map_loaded", function()
    if started then
        return
    end
    started = true
    sg.timer.after_frames(SETTLE_FRAMES, function()
        ---@type any
        local item = attempt("load item", function()
            return sg.assets.load(ITEM)
        end)
        if not util.valid(item) then
            return finish()
        end
        attempt("item class", function()
            return item:GetClass():GetFullName()
        end)
        attempt("item tag", function()
            return item.ItemTag.TagName:ToString()
        end)
        attempt("item name", function()
            return item.ItemName:ToString()
        end)
        attempt("price", function()
            return item.Price
        end)
        attempt("prayer tag", function()
            return item.PrayerTag.TagName:ToString()
        end)
        attempt("can drop", function()
            return item.bCanDrop
        end)
        attempt("effect class", function()
            return item.GameplayEffect:GetFullName()
        end)
        attempt("effect parent", function()
            return item.GameplayEffect:GetSuperStruct():GetFullName()
        end)
        attempt("effect modifiers", function()
            local defaults = item.GameplayEffect:GetCDO()
            local parts = {}
            for _, modifier in ipairs(util.list(defaults.Modifiers)) do
                parts[#parts + 1] = string.format(
                    "%s op %s by %s",
                    tostring(modifier.Attribute.AttributeName:ToString()),
                    tostring(modifier.ModifierOp),
                    tostring(modifier.ModifierMagnitude.ScalableFloatMagnitude.Value)
                )
            end
            return #parts
                .. ": "
                .. table.concat(parts, "; ")
                .. "; duration policy "
                .. tostring(defaults.DurationPolicy)
        end)
        attempt("registered from content.json", function()
            local registered = sg.content.items.get("seed", "SGProbeStandIns_Fused")
            if not registered then
                return "not in the catalog"
            end
            ---@type any
            local manager = sg.find.first(sg.game.paths.short_name(sg.game.paths.classes.asset_manager))
            local pooled = util.unwrap(manager.ItemMap:Find({ TagName = FName(registered.tag) }))
            return string.format(
                "%s, tag %s, same object %s, in the item map %s",
                registered.name,
                registered.tag,
                tostring(util.address(registered.object) == util.address(item)),
                tostring(util.address(pooled) == util.address(item))
            )
        end)
        attempt("attributes before", attributes)
        attempt("equip", function()
            ---@type any
            local state = sg.player.state()
            state:EquipItem(item, 1, false)
        end)
        sg.timer.after_frames(SETTLE_FRAMES, function()
            attempt("attributes with the item", attributes)
            attempt("unequip", function()
                ---@type any
                local state = sg.player.state()
                state:UnEquipItem(item, 1)
            end)
            sg.timer.after_frames(SETTLE_FRAMES, function()
                attempt("attributes after", attributes)
                test_blueprint()
            end)
        end)
    end)
end)
