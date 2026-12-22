-- Leaves the deity from content.json as the game's only choice for a statue, prays there and takes its blessing. Run with SGTestRoom.

local sg = require("sgmod")
local util = require("sgmod.core.util")

local mod = sg.mod({})

-- How long after the run's map loads the room is shown and the player placed.
local ROOM_READY_MS = 15000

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

local function kismet()
    ---@type any
    return sg.assets.find("/Script/Engine.Default__KismetSystemLibrary")
end

local function finish()
    report.status = "complete"
    util.save_table(mod.paths.root .. "/capture/report.lua", report)
    util.write_file(mod.paths.root .. "/capture/complete", "complete\n")
    sg.timer.after_frames(30, function()
        local controller = sg.player.controller()
        kismet():QuitGame(controller, controller, 0, true)
    end)
end

ModRef:SetSharedVariable("SGTestRoom.Guest", true)

local LEVEL_SETTLE_MS = 15000

local function short(tag)
    return (tag.TagName:ToString():gsub("^Gameplay%.Prayer%.", ""))
end

local function describe_statue()
    ---@type any
    local statue = FindFirstOf("BP_Prayer_Statue_C")
    local meshes, texts = {}, {}
    statue.PrayerTagToMesh:ForEach(function(key, value)
        meshes[#meshes + 1] = short(key:get()) .. "=" .. tostring(util.name(value:get()))
    end)
    statue.PrayerTagToText:ForEach(function(key, value)
        texts[#texts + 1] = short(key:get()) .. "=" .. value:get():ToString()
    end)
    table.sort(meshes)
    table.sort(texts)
    return string.format(
        "tag %s; meshes: %s; texts: %s",
        short(statue.PrayerTag),
        table.concat(meshes, ", "),
        table.concat(texts, " | ")
    )
end

local function describe_settings()
    ---@type any
    local settings = sg.assets.find("/Script/NinjaGarden.Default__NG_GameplaySettings")
    local lines = {}
    settings.AvailableBlessings:ForEach(function(key, value)
        local entry = value:get()
        local first = util.safe(function()
            local id = entry.Blessings[1]
            return id.PrimaryAssetType.Name:ToString() .. ":" .. id.PrimaryAssetName:ToString()
        end)
        lines[#lines + 1] = string.format(
            "%s: %d blessings, %d for stronger curses, first %s",
            short(key:get()),
            #entry.Blessings,
            #entry.StrongerCursesBlessings,
            tostring(first)
        )
    end)
    table.sort(lines)
    return #lines .. " deities; " .. table.concat(lines, "; ")
end

local NEW_DEITY = "Gameplay.Prayer.SGProbeDeity_Storm"
local BOSS = "/Game/Characters/Enemies/Attaresh/Commoner/BP_Commoner.BP_Commoner_C"

-- Leaves the new deity as the only one the game can pick, so a statue of it is the game's own choice.
local function disable_game_deities()
    ---@type any
    local settings = sg.assets.find("/Script/NinjaGarden.Default__NG_GameplaySettings")
    local disabled = 0
    settings.AvailableBlessings:ForEach(function(key, value)
        if key:get().TagName:ToString() ~= NEW_DEITY then
            value:get().Enabled = false
            disabled = disabled + 1
        end
    end)
    return disabled .. " disabled"
end

-- Runs after SGMod's own rule, which gives the deity its blessings.
sg.offers.rule("blessing_choices", function(offer)
    local names = {}
    for index, item in ipairs(offer.items) do
        names[index] = tostring(item.id)
    end
    step(
        "blessings offered",
        string.format("deity %s (%s): %s", offer.deity.id, offer.deity.name, table.concat(names, ", "))
    )
end)

sg.events.on("statue_group_constructed", function(event)
    ---@type any
    local group = event.group
    sg.timer.after_frames(2, function()
        attempt("group after its rule", function()
            return string.format(
                "override %s, second disabled %s",
                group.OverrideTag_Statue1.TagName:ToString(),
                tostring(group.DisableSecondStatue)
            )
        end)
        attempt("deities the group picks from", function()
            local names = {}
            for index, tag in ipairs(util.list(group.AvailableTags)) do
                names[index] = tag.TagName:ToString():gsub("^Gameplay%.Prayer%.", "")
            end
            return table.concat(names, ", ")
        end)
    end)
end)

sg.events.on("statue_setup", function(event)
    step("statue set up", tostring(event.deity_tag))
end)

sg.events.on("item_equipped", function(event)
    mod.log:info("item_equipped %s", tostring(event.item and event.item.tag or util.name(event.object)))
    report.equipped = report.equipped or {}
    report.equipped[#report.equipped + 1] = tostring(event.item and event.item.tag)
end)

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

-- Stands at the statue, reads its prompt, prays, and records what the player is given.
local function pray()
    attempt("statue groups and statues", function()
        return string.format(
            "%d groups, %d statues",
            #(FindAllOf("BP_Prayer_Statue_Group_C") or {}),
            #(FindAllOf("BP_Prayer_Statue_C") or {})
        )
    end)
    ---@type any
    local statue = FindFirstOf("BP_Prayer_Statue_C")
    if not util.valid(statue) then
        return finish()
    end
    ---@type any
    local pawn = sg.player.controller().Pawn
    attempt("statue", describe_statue)
    attempt("statue mesh", function()
        local parts = {}
        for _, component in
            ipairs(util.list(statue:K2_GetComponentsByClass(sg.assets.find("/Script/Engine.StaticMeshComponent"))))
        do
            parts[#parts + 1] = tostring(util.name(component.StaticMesh))
        end
        return table.concat(parts, ", ")
    end)
    local kills_tag = "Progression.KillsFor.SGProbeDeity_Storm"
    local function kills()
        ---@type any
        local state = sg.player.state()
        local struct = require("sgmod.core.tags").struct(kills_tag)
        return string.format(
            "at least 1: %s, at least 3: %s",
            tostring(state:HasMatchingProgressionTag(struct, 1)),
            tostring(state:HasMatchingProgressionTag(struct, 3))
        )
    end
    step("boss kills for the deity at the start", kills())
    attempt("take a blessing of the deity and kill a boss", function()
        ---@type any
        local state = sg.player.state()
        local gale = sg.content.items.get("blessing", "SGProbeDeity_Gale") --[[@as any]]
        state:EquipItem(gale.object, 1, false)
        local at = pawn:K2_GetActorLocation()
        local boss = pawn:GetWorld():SpawnActor(sg.assets.load(BOSS), { X = at.X + 400, Y = at.Y, Z = at.Z }, {})
        -- A boss spawned outside its arena can't be killed, so a Commoner stands in with the boss's tag.
        local library = sg.assets.find("/Script/GameplayAbilities.Default__AbilitySystemBlueprintLibrary") --[[@as any]]
        library:AddLooseGameplayTags(
            boss,
            { GameplayTags = { require("sgmod.core.tags").struct("Character.Type.Boss") }, ParentTags = {} },
            false
        )
        sg.timer.after(2500, function()
            attempt("kill", function()
                boss:KillCharacter(true)
            end)
        end)
        return util.name(boss:GetClass())
    end)
    sg.timer.after(13000, function()
        step("boss kills for the deity after one", kills())
        attempt("stand at the statue", function()
            local location = statue:K2_GetActorLocation()
            pawn:K2_SetActorLocation({ X = location.X + 150, Y = location.Y, Z = location.Z + 100 }, false, {}, true)
        end)
    end)
    sg.timer.after(16000, function()
        attempt("prompt", popup_text)
        attempt("pray", function()
            statue:PostInteract(pawn, statue:GetComponentByClass(sg.assets.find("/Script/Engine.PrimitiveComponent")))
        end)
        sg.timer.after(5000, function()
            ---@type any
            local ability
            for _, candidate in ipairs(FindAllOf("GA_Prayer_C") or {}) do
                ---@cast candidate any
                if #util.list(candidate.Array) > 0 then
                    ability = candidate
                end
            end
            if not ability then
                step("prayer ability", #(FindAllOf("GA_Prayer_C") or {}) .. " instances, none holds choices")
                return finish()
            end
            local choices = {}
            for index, choice in ipairs(util.list(ability.Array)) do
                choices[index] = tostring(util.name(choice.Item)) .. " / " .. choice.Item.ItemName:ToString()
            end
            step("the ability's choices", table.concat(choices, ", "))
            attempt("the deities of the choices", function()
                local deities = {}
                for index, choice in ipairs(util.list(ability.Array)) do
                    deities[index] = choice.Item.PrayerTag.TagName:ToString()
                end
                local gale = sg.content.items.get("blessing", "SGProbeDeity_Gale")
                return table.concat(deities, ", ") .. "; Gale in the catalog: " .. tostring(gale and gale.deity)
            end)
            attempt("the six places", function()
                ---@type any
                local screen = FindFirstOf("W_BlessingChoice_C")
                local places = {}
                for index, card in ipairs(util.list(screen.BlessingWidgetArray)) do
                    places[index] = string.format(
                        "%d %s%s",
                        index,
                        tostring(util.safe(function()
                            return card.Item.ItemName:ToString()
                        end)),
                        card.Disabled and " (locked: " .. card.AwarenessLockedText:GetText():ToString() .. ")" or ""
                    )
                end
                return table.concat(places, " | ")
            end)
            attempt("the choice screen", function()
                ---@type any
                local screen = FindFirstOf("W_BlessingChoice_C")
                return string.format(
                    "%d items, deity %s",
                    #util.list(screen.Items),
                    screen.PrayerTag.TagName:ToString()
                )
            end)
            attempt("the screen's icon", function()
                ---@type any
                local screen = FindFirstOf("W_BlessingChoice_C")
                kismet():ExecuteConsoleCommand(sg.player.controller(), "Shot showui", sg.player.controller())
                return tostring(util.name(screen.DietyIcon.Brush.ResourceObject))
            end)
            -- The screenshot lands a few frames after it is asked for.
            sg.timer.after(1500, function()
                local function faith()
                    ---@type any
                    local state = sg.player.state()
                    return state.PlayerAttributeSet.Faith.CurrentValue
                end
                local faith_before = faith()
                attempt("take the last choice", function()
                    ability:OnSelected(#choices - 1, sg.player.controller())
                end)
                sg.timer.after(3000, function()
                    step("equipped by praying", table.concat(report.equipped or {}, ", "))
                    step("Faith", string.format("%s to %s", faith_before, faith()))
                    finish()
                end)
            end)
        end)
    end)
end

sg.events.on("enemy_died", function(event)
    step(
        "enemy died",
        string.format("%s, boss %s", tostring(util.name(event.enemy:GetClass())), tostring(event.is_boss))
    )
end)

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 2 then
        attempt("settings", describe_settings)
        attempt("game deities", disable_game_deities)
        attempt("deities", function()
            local names = {}
            for index, deity in ipairs(sg.content.deities.all()) do
                names[index] = deity.id
            end
            return table.concat(names, ", ")
        end)
        sg.timer.after(ROOM_READY_MS, function()
            attempt("complete the level", function()
                ---@type any
                local game_mode = FindFirstOf("NG_Run_GameMode")
                game_mode:LevelCompleted()
            end)
            sg.timer.after(LEVEL_SETTLE_MS, pray)
        end)
    end
end)
