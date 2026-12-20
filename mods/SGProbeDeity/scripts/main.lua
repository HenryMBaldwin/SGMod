-- Adds a deity, pins a statue to it and prays there. Its pak holds an edited copy of the game's statue Blueprint. Run with SGTestRoom.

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
local SOURCE_DEITY = "Gameplay.Prayer.Heretic"

local function new_tag()
    return { TagName = FName(NEW_DEITY) }
end

-- Gives the new deity the Heretic's blessings in the settings and the Heretic's mesh and its own text on statues.
local function add_deity()
    ---@type any
    local settings = sg.assets.find("/Script/NinjaGarden.Default__NG_GameplaySettings")
    attempt("blessings for the new deity", function()
        local source
        settings.AvailableBlessings:ForEach(function(key, value)
            if key:get().TagName:ToString() == SOURCE_DEITY then
                source = value:get()
            end
        end)
        settings.AvailableBlessings:Add(new_tag(), source)
        local entries, ours = 0, "missing"
        settings.AvailableBlessings:ForEach(function(key, value)
            entries = entries + 1
            if key:get().TagName:ToString() == NEW_DEITY then
                ours = #value:get().Blessings .. " blessings"
            end
        end)
        return string.format("%d entries, the new deity: %s", entries, ours)
    end)
end

-- Gives each statue, as it is created, the Heretic's mesh and a prompt of its own for the new deity.
sg.on_construct("BP_Prayer_Statue_C", function(statue)
    sg.timer.after_frames(1, function()
        attempt("statue maps", function()
            local mesh
            statue.PrayerTagToMesh:ForEach(function(key, value)
                if key:get().TagName:ToString() == SOURCE_DEITY then
                    mesh = value:get()
                end
            end)
            statue.PrayerTagToMesh:Add(new_tag(), mesh)
            local geometry, geometries = nil, 0
            statue.PrayerTagToGeometry:ForEach(function(key, value)
                geometries = geometries + 1
                if key:get().TagName:ToString() == SOURCE_DEITY then
                    geometry = value:get()
                end
            end)
            if geometry then
                statue.PrayerTagToGeometry:Add(new_tag(), geometry)
            end
            step("statue geometry", geometries .. " entries, Heretic's " .. tostring(geometry and util.name(geometry)))
            statue.PrayerTagToText:Add(
                new_tag(),
                FText('Press <input name="IA_Interact"/> to profess your devotion to the Storm')
            )
            return "mesh " .. tostring(util.name(mesh))
        end)
    end)
end)

sg.offers.rule("prayer_statues", function(offer)
    ---@diagnostic disable-next-line: missing-fields
    offer.items = { { tag = NEW_DEITY } }
    offer.count = 1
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
    attempt("stand at the statue", function()
        local location = statue:K2_GetActorLocation()
        pawn:K2_SetActorLocation({ X = location.X + 150, Y = location.Y, Z = location.Z + 100 }, false, {}, true)
    end)
    sg.timer.after(2000, function()
        attempt("prompt", popup_text)
        attempt("pray", function()
            statue:PostInteract(pawn, statue:GetComponentByClass(sg.assets.find("/Script/Engine.PrimitiveComponent")))
        end)
        sg.timer.after(6000, function()
            step("equipped by praying", table.concat(report.equipped or {}, ", "))
            finish()
        end)
    end)
end

local loads = 0
sg.events.on("map_loaded", function()
    loads = loads + 1
    if loads == 2 then
        attempt("settings", describe_settings)
        attempt("the new tag is registered", function()
            local tags = require("sgmod.core.tags")
            return string.format(
                "new %s, Heretic %s, made-up %s",
                tostring(tags.registered(NEW_DEITY, "Gameplay.Prayer")),
                tostring(tags.registered(SOURCE_DEITY, "Gameplay.Prayer")),
                tostring(tags.registered("Gameplay.Prayer.NoSuchDeity", "Gameplay.Prayer"))
            )
        end)
        add_deity()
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
