-- Equips two relics in turn, with and without taking the first off, and records the pickups and the cooldown. Run with SGTestRoom.

local sg = require("sgmod")
local tags = require("sgmod.core.tags")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000
local COOLDOWN = "Ability.Cooldown.Utility"
local FIRST, SECOND = "Warcry", "Unstoppable"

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

---@return any
local function abilities()
    return find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary"):GetAbilitySystemComponent(pawn())
end

local function relic(id)
    return assert(sg.content.items.get("relic", id), "no relic " .. id)
end

local function ability_class(id)
    local path = string.format("/Game/GameplayAbilitySystem/Utility/%s/GA_Utility_%s.GA_Utility_%s_C", id, id, id)
    return assert(sg.assets.load(path), "no ability " .. path)
end

local function pickups()
    local names = {}
    for index, pickup in ipairs(FindAllOf("BP_LootItem_C") or {}) do
        ---@cast pickup any
        names[index] = tostring(util.safe(function()
            return util.name(pickup.ItemAsset)
        end))
    end
    return names
end

-- What the player has for a relic, the cooldowns under the shared tag and the pickups lying in the room.
local function state()
    ---@type any
    local player_state = sg.player.state()
    local equipped = player_state:GetEquippedUtility()
    local owned = {}
    local found = player_state:GetEquippedItems({ GameplayTags = { tags.struct("Item.Utility") } }, {})
    for index, item in ipairs(util.list(found)) do
        owned[index] = tostring(util.name(item))
    end
    local library = find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary")
    local remaining = {}
    local handles = abilities():GetActiveEffectsWithAllTags({ GameplayTags = { tags.struct(COOLDOWN) } })
    for index, handle in ipairs(util.list(handles)) do
        remaining[index] = string.format("%.1f s", library:GetActiveGameplayEffectRemainingDuration(pawn(), handle))
    end
    return string.format(
        "relic %s; relics owned [%s]; cooldown tag count %d, effects [%s]; pickups %d",
        tostring(util.valid(equipped) and util.name(equipped)),
        table.concat(owned, ", "),
        abilities():GetGameplayTagCount(tags.struct(COOLDOWN)),
        table.concat(remaining, ", "),
        #pickups()
    ) .. " [" .. table.concat(pickups(), ", ") .. "]"
end

local function describe(id)
    ---@type any
    local default = ability_class(id):GetCDO()
    return string.format(
        "%d charges, cooldown %.0f s, cooldown tag %s, input %s",
        default.Charges,
        default.Cooldown,
        default.CooldownTag.TagName:ToString(),
        default.InputTag.TagName:ToString()
    )
end

local function cooldown_effect()
    local library = find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary")
    local handles = abilities():GetActiveEffectsWithAllTags({ GameplayTags = { tags.struct(COOLDOWN) } })
    local lines = {}
    for index, handle in ipairs(util.list(handles)) do
        lines[index] = library:GetActiveGameplayEffectDebugString(handle):ToString()
    end
    return table.concat(lines, " | ")
end

local function unequip(id)
    attempt("unequip " .. id, function()
        ---@type any
        local player_state = sg.player.state()
        player_state:UnEquipItem(relic(id).object, 1)
    end)
end

local function equip(id)
    attempt("equip " .. id, function()
        ---@type any
        local player_state = sg.player.state()
        player_state:EquipItem(relic(id).object, 1, false)
    end)
end

local function use(id)
    attempt("use " .. id, function()
        return abilities():TryActivateAbilityByClass(ability_class(id), true)
    end)
end

-- Each entry runs, and the next follows after its wait in milliseconds.
local function run(sequence, index)
    local entry = sequence[index or 1]
    if not entry then
        return finish()
    end
    entry[2]()
    sg.timer.after(entry[1], function()
        run(sequence, (index or 1) + 1)
    end)
end

local function record(name)
    return function()
        attempt(name, state)
    end
end

local function probe()
    local function wait(ms, fn)
        return { ms, fn }
    end
    run({
        wait(0, record("at the start")),
        wait(1500, function()
            equip(FIRST)
        end),
        wait(0, record("with the first relic")),
        wait(0, function()
            attempt("the first relic's ability", function()
                return describe(FIRST)
            end)
        end),
        wait(4000, function()
            use(FIRST)
        end),
        wait(0, record("after using the first")),
        wait(0, function()
            attempt("the cooldown effect", cooldown_effect)
        end),
        wait(1500, function()
            unequip(FIRST)
        end),
        wait(0, record("with the first relic taken off")),
        wait(1500, function()
            equip(SECOND)
        end),
        wait(0, record("with the second relic")),
        wait(4000, function()
            use(SECOND)
        end),
        wait(0, record("after using the second")),
        wait(1500, function()
            unequip(SECOND)
        end),
        wait(1500, function()
            equip(FIRST)
        end),
        wait(0, record("with the first relic again")),
    })
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 2 then
        sg.timer.after(ROOM_READY_MS, probe)
    end
end)
