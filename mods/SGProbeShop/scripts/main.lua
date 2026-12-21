-- Changes a shop's stock with an offer rule, spawns a shop, rerolls it and opens it. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local SHOP = "/Game/Blueprints/Shop/BP_Shop.BP_Shop_C"
local CONFIRM = "/Game/Input/Actions/UI/IA_UI_Confirm.IA_UI_Confirm"
local HOLD_FRAMES = 10
local ADDED_COST = 7

local report = { steps = {}, status = "partial" }

local function step(name, value)
    local steps = report.steps
    steps[#steps + 1] = { name = name, value = value }
    mod.log:info("%s: %s", name, tostring(value))
end

local function attempt(name, fn)
    local ok, result = pcall(fn)
    step(name, ok and (result == nil and "done" or tostring(result)) or ("error: " .. tostring(result)))
    return ok and result or nil
end

---@return any
local function find(path)
    return sg.assets.find(path)
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        find("/Script/Engine.Default__KismetSystemLibrary"):QuitGame(controller, controller, 0, true)
    end)
end

ModRef:SetSharedVariable("SGTestRoom.Guest", true)

---@return any
local function pawn()
    return sg.player.controller().Pawn
end

local rule_runs = {}
sg.offers.rule("shop", function(offer)
    local seen = {}
    for index, entry in ipairs(offer.items) do
        seen[index] = string.format("%s:%s level %d cost %d", entry.item.kind, entry.item.id, entry.level, entry.cost)
    end
    rule_runs[#rule_runs + 1] = table.concat(seen, ", ")
    offer.items[1].cost = offer.items[1].cost // 2
    table.remove(offer.items)
    offer.items[#offer.items + 1] = { item = assert(sg.content.items.get("relic", "Warcry")), cost = ADDED_COST }
end)

local function stock(shop)
    local lines = {}
    for index, sold in ipairs(util.list(shop.Items)) do
        lines[index] = string.format("%s level %d cost %d", tostring(util.name(sold.Item)), sold.Level, sold.Cost)
    end
    return #lines .. ": " .. table.concat(lines, ", ")
end

-- The screen the game's menu layer shows.
local function menu_screen()
    for _, object in ipairs(FindAllOf("CommonActivatableWidgetContainerBase") or {}) do
        ---@type any
        local stack = object
        local shown = util.safe(function()
            return stack:GetFName():ToString() == "GameMenu_Stack" and stack:GetActiveWidget()
        end)
        if util.valid(shown) then
            return util.name(shown:GetClass())
        end
    end
    return "none"
end

local function press_confirm(done)
    ---@type any
    local input = FindFirstOf("EnhancedInputLocalPlayerSubsystem")
    local action = sg.assets.load(CONFIRM)
    local held = 0
    local function hold()
        held = held + 1
        input:InjectInputVectorForAction(action, { X = 1, Y = 0, Z = 0 }, {}, {})
        sg.timer.after_frames(1, held < HOLD_FRAMES and hold or done)
    end
    hold()
end

local function screenshot()
    local controller = sg.player.controller()
    find("/Script/Engine.Default__KismetSystemLibrary"):ExecuteConsoleCommand(controller, "Shot showui", controller)
end

local function open(shop)
    attempt("talk to the shopkeeper", function()
        shop:PostInteract(pawn(), shop.InteractableCollider)
    end)
    sg.timer.after(2500, function()
        step("screen after talking", menu_screen())
        press_confirm(function()
            sg.timer.after(3000, function()
                step("screen after confirm", menu_screen())
                attempt("screenshot", screenshot)
                sg.timer.after(1500, finish)
            end)
        end)
    end)
end

local function probe()
    ---@type any
    local shop = attempt("spawn a shop", function()
        local at = pawn():K2_GetActorLocation()
        return pawn():GetWorld():SpawnActor(
            sg.assets.load(SHOP),
            { X = at.X + 500, Y = at.Y, Z = at.Z - 90 },
            { Pitch = 0, Yaw = 180, Roll = 0 }
        )
    end)
    if not util.valid(shop) then
        return finish()
    end
    sg.timer.after(3000, function()
        step("rule runs", #rule_runs .. ": " .. table.concat(rule_runs, " | "))
        attempt("stock", function()
            return stock(shop)
        end)
        attempt("reroll", function()
            ---@type any
            local state = sg.player.state()
            shop:MulticastRerolled(state)
        end)
        sg.timer.after(2000, function()
            step("rule runs", #rule_runs .. ": " .. tostring(rule_runs[#rule_runs]))
            attempt("stock after the reroll", function()
                return stock(shop)
            end)
            open(shop)
        end)
    end)
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 2 then
        sg.timer.after(ROOM_READY_MS, probe)
    end
end)
