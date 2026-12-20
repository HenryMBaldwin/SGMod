--- Things the player can walk up to and interact with, built on the game's own interactable actor.

local arguments = require("sgmod.core.arguments")
local assets = require("sgmod.assets")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Interactable = {}

local STATIC_MESH_COMPONENT = "/Script/Engine.StaticMeshComponent"
local SKELETAL_MESH_COMPONENT = "/Script/Engine.SkeletalMeshComponent"
local IDENTITY = {
    Rotation = { X = 0, Y = 0, Z = 0, W = 1 },
    Translation = { X = 0, Y = 0, Z = 0 },
    Scale3D = { X = 1, Y = 1, Z = 1 },
}
-- GetInteractionInfo's parameters after the actor: the prompt is the 4th and its description the 5th.
local PROMPT_PARAMETER = 4
local DESCRIPTION_PARAMETER = 5

---@class SG.Vector
---@field X number
---@field Y number
---@field Z number

---@class SG.InteractableOptions
---@field map string The map to place it on, such as "L_Hub".
---@field location SG.Vector Where its feet go, in cm.
---@field yaw number? Which way it faces, in degrees. Default 0.
---@field class string? A Blueprint class from the mod's pak that derives from the game's interactable.
---@field mesh string? A static or skeletal mesh's path. Not with class.
---@field animation string? An animation's path, looped on a skeletal mesh. Not with class.
---@field text string? The prompt the game shows next to the interact key. Required without class.
---@field description string? A second line under the prompt. Not with class.
---@field on_interact fun(pawn: any)? Runs when a player interacts, with that player's pawn. Required without class.

---@class SG.Interactable
---@field active boolean False once removed.
---@field actor any? The spawned actor while it is on the current map.
---@field options SG.InteractableOptions
---@field event_handle { remove: fun(self) }
local InteractableHandle = {}
InteractableHandle.__index = InteractableHandle

local live = {}
local prompt_hook_started = false
local interact_hook_started = false
local unload_registered = false

local function for_actor(actor)
    local address = util.address(util.unwrap(actor))
    for interactable in pairs(live) do
        if interactable.actor and util.address(interactable.actor) == address then
            return interactable
        end
    end
end

-- Writes each plain interactable's text over the prompt of the game's own interactable class.
local function start_prompt_hook()
    if prompt_hook_started then
        return
    end
    prompt_hook_started = true
    require("sgmod.hooks").blueprint(game_paths.functions.interaction_info, {
        mutates = true,
        after = function(actor, ...)
            local interactable = for_actor(actor)
            if not interactable or interactable.options.class then
                return
            end
            local parameters = { ... }
            parameters[PROMPT_PARAMETER]:set(FText(interactable.options.text))
            if interactable.options.description then
                parameters[DESCRIPTION_PARAMETER]:set(FText(interactable.options.description))
            end
        end,
    })
end

local function start_interact_hook()
    if interact_hook_started then
        return
    end
    interact_hook_started = true
    require("sgmod.hooks").blueprint(game_paths.functions.post_interact, {
        after = function(actor, pawn)
            local interactable = for_actor(actor)
            if not interactable or not interactable.options.on_interact then
                return
            end
            local ok, err = pcall(interactable.options.on_interact, util.unwrap(pawn))
            if not ok then
                log.core:error("on_interact for %q failed: %s", interactable:label(), tostring(err))
            end
        end,
    })
end

local function add_mesh(actor, options)
    local mesh = assets.load(options.mesh)
    if not util.valid(mesh) then
        error("mesh not found: " .. options.mesh)
    end
    local skeletal = util.class_name(mesh) == "SkeletalMesh"
    local class = assets.load(skeletal and SKELETAL_MESH_COMPONENT or STATIC_MESH_COMPONENT)
    local component = actor:AddComponentByClass(class, false, IDENTITY, false)
    if not skeletal then
        component:SetStaticMesh(mesh)
        return
    end
    component:SetSkeletalMeshAsset(mesh)
    if options.animation then
        local animation = assets.load(options.animation)
        if not util.valid(animation) then
            error("animation not found: " .. options.animation)
        end
        component:PlayAnimation(animation, true)
    end
end

-- What the log calls it.
function InteractableHandle:label()
    return self.options.text or self.options.class
end

function InteractableHandle:spawn(pawn)
    local options = self.options
    local ok, err = pcall(function()
        local class = assets.load(options.class or game_paths.classes.interactable)
        if not util.valid(class) then
            error("class not found: " .. tostring(options.class))
        end
        if options.class and not class:IsChildOf(assets.load(game_paths.classes.interactable)) then
            error(options.class .. " does not derive from the game's interactable")
        end
        local rotation = { Pitch = 0, Yaw = options.yaw or 0, Roll = 0 }
        local actor = pawn:GetWorld():SpawnActor(class, options.location, rotation)
        if not util.valid(actor) then
            error("the game spawned nothing")
        end
        self.actor = actor
        if options.mesh then
            add_mesh(actor, options)
        end
    end)
    if not ok then
        log.core:error("could not place %q on %s: %s", self:label(), options.map, tostring(err))
        self:despawn()
    end
end

function InteractableHandle:despawn()
    local actor = self.actor
    self.actor = nil
    if util.valid(actor) then
        pcall(function()
            actor:K2_DestroyActor()
        end)
    end
end

--- Takes it off the map and stops placing it. Safe to call more than once.
function InteractableHandle:remove()
    if not self.active then
        return
    end
    self.active = false
    self.event_handle:remove()
    self:despawn()
    live[self] = nil
end

--- Places an interactable on a map each time that map loads, and calls on_interact when a player uses it.
--- The game shows its usual prompt and handles the key, the range and facing. With class, the mod's Blueprint
--- supplies the prompt and looks; on_interact runs unless that Blueprint replaces PostInteract.
---@param options SG.InteractableOptions
---@return SG.Interactable
function Interactable.spawn(options)
    local api = "sg.interactable.spawn"
    arguments.check(api, "options", options, "table")
    arguments.check(api, "options.map", options.map, "string")
    arguments.check(api, "options.location", options.location, "table")
    arguments.check(api, "options.yaw", options.yaw, "number", true)
    arguments.check(api, "options.mesh", options.mesh, "string", true)
    arguments.check(api, "options.animation", options.animation, "string", true)
    arguments.check(api, "options.class", options.class, "string", true)
    arguments.check(api, "options.text", options.text, "string", options.class ~= nil)
    arguments.check(api, "options.description", options.description, "string", true)
    arguments.check(api, "options.on_interact", options.on_interact, "function", options.class ~= nil)
    if options.class then
        for _, field in ipairs({ "mesh", "animation", "text", "description" }) do
            if options[field] ~= nil then
                error(string.format("%s: options.%s belongs in the Blueprint when class is given", api, field), 2)
            end
        end
    end
    for _, axis in ipairs({ "X", "Y", "Z" }) do
        if type(options.location[axis]) ~= "number" then
            error(api .. ": options.location needs numbers X, Y and Z", 2)
        end
    end

    local interactable = setmetatable({ active = true, options = util.merge(options, {}) }, InteractableHandle)
    if not unload_registered then
        unload_registered = true
        require("sgmod.unload").add(function()
            for each in pairs(live) do
                each:remove()
            end
        end)
    end
    live[interactable] = true
    if not options.class then
        start_prompt_hook()
    end
    start_interact_hook()
    interactable.event_handle = require("sgmod.events").on("map_loaded", function(event)
        interactable.actor = nil
        if event.map == options.map then
            interactable:spawn(event.pawn)
        end
    end)
    return interactable
end

return Interactable
