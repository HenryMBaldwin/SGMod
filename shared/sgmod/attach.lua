--- Attaches static and skeletal meshes to actors, and to players' characters again on every map.

local arguments = require("sgmod.core.arguments")
local assets = require("sgmod.assets")
local find = require("sgmod.find")
local frames = require("sgmod.core.frames")
local game_paths = require("sgmod.game.paths")
local log = require("sgmod.log")
local util = require("sgmod.core.util")

local Attach = {}

local STATIC_MESH_COMPONENT = "/Script/Engine.StaticMeshComponent"
local SKELETAL_MESH_COMPONENT = "/Script/Engine.SkeletalMeshComponent"
local MATH_LIBRARY = "/Script/Engine.Default__KismetMathLibrary"
-- Engine enum values: EAttachmentRule::SnapToTarget, ECollisionEnabled::PhysicsOnly, ECollisionChannel::ECC_PhysicsBody,
-- ECollisionResponse::ECR_Ignore and ECR_Block.
local SNAP_TO_TARGET = 2
local PHYSICS_ONLY = 2
local PHYSICS_BODY = 5
local IGNORE = 0
local BLOCK = 2
local NO_BONE = -1
-- Frames a new character has to get its PlayerState before it is ignored.
local PLAYER_WAIT_FRAMES = 300
local IDENTITY = {
    Rotation = { X = 0, Y = 0, Z = 0, W = 1 },
    Translation = { X = 0, Y = 0, Z = 0 },
    Scale3D = { X = 1, Y = 1, Z = 1 },
}

---@class SG.AttachOffset
---@field location { X: number, Y: number, Z: number }? In cm. Default none.
---@field rotation { Pitch: number, Yaw: number, Roll: number }? In degrees. Default none.
---@field scale { X: number, Y: number, Z: number }? Default 1.

---@class SG.AttachOptions
---@field bone string? Bone of the actor's mesh. Default none, which follows the mesh's origin.
---@field physics boolean? Simulate a skeletal mesh's physics asset, keeping its kinematic bodies fixed. Default false.
---@field offset SG.AttachOffset? Moves the mesh in its own space before placing it.

---@class SG.PlayerAttachOptions : SG.AttachOptions
---@field bone SG.PlayerBone? Bone of the player's character. Default none, which follows the character's origin.
---@field player any? The player's PlayerState. Default the local player.

---@class SG.Attachment
---@field active boolean False once removed.
---@field reason string? Why the mesh is not attached, while it is not.
---@field component any? The mesh component while attached.
---@field mesh string|any The path or mesh given.
---@field options SG.AttachOptions
---@field api string
---@field event_handle { remove: fun(self) }?
---@field waits { remove: fun(self) }[]
local Attachment = {}
Attachment.__index = Attachment

local live = {}
local unload_registered = false

-- The bone's reference pose in the target's component space, composed from the root down.
local function reference_pose(target, math_library, bone)
    local chain = {}
    local name = FName(bone)
    while name:ToString() ~= "None" do
        chain[#chain + 1] = target:GetRefPoseTransform(target:GetBoneIndex(name))
        name = target:GetParentBone(name)
    end
    local total = chain[1]
    for index = 2, #chain do
        total = math_library:ComposeTransforms(total, chain[index])
    end
    return total
end

-- The mesh's transform relative to the bone, which puts it where it was modelled on the reference character.
local function relative_transform(target, math_library, options)
    local offset = options.offset or {}
    local placed = math_library:MakeTransform(
        offset.location or IDENTITY.Translation,
        offset.rotation or { Pitch = 0, Yaw = 0, Roll = 0 },
        offset.scale or IDENTITY.Scale3D
    )
    if not options.bone then
        return placed
    end
    local pose = reference_pose(target, math_library, options.bone)
    local origin = math_library:MakeTransform(pose.Translation, { Pitch = 0, Yaw = 0, Roll = 0 }, IDENTITY.Scale3D)
    return math_library:ComposeTransforms(
        placed,
        math_library:ComposeTransforms(origin, math_library:InvertTransform(pose))
    )
end

local function start_physics(component)
    component:SetCollisionEnabled(PHYSICS_ONLY)
    component:SetCollisionObjectType(PHYSICS_BODY)
    component:SetCollisionResponseToAllChannels(IGNORE)
    component:SetCollisionResponseToChannel(PHYSICS_BODY, BLOCK)
    component:SetAllBodiesBelowSimulatePhysics(component:GetBoneName(0), true, false)
end

function Attachment:fail(reason)
    if self.reason ~= reason then
        log.core:warn("%s %s: %s", self.api, tostring(self.mesh), reason)
    end
    self.reason = reason
end

function Attachment:detach()
    if util.valid(self.component) then
        local component = self.component
        pcall(function()
            component:K2_DestroyComponent(component)
        end)
    end
    self.component = nil
end

-- The component a mesh attaches to on actor: a character's Mesh, else its root component.
local function target_component(actor)
    local mesh = util.safe(function()
        return actor.Mesh
    end)
    if util.valid(mesh) then
        return mesh
    end
    local root = util.safe(function()
        return actor:K2_GetRootComponent()
    end)
    return util.valid(root) and root or nil
end

-- Replaces any current component with a new one on actor.
function Attachment:attach_to(actor)
    self:detach()
    local options = self.options
    local mesh = type(self.mesh) == "string" and assets.load(self.mesh) or self.mesh
    if not util.valid(mesh) then
        return self:fail("mesh not found")
    end
    local skeletal = util.class_name(mesh) == "SkeletalMesh"
    if options.physics and not skeletal then
        return self:fail("physics needs a skeletal mesh")
    end
    local target = target_component(actor)
    if not target then
        return self:fail("the actor has no component to attach to")
    end
    if options.bone and target:GetBoneIndex(FName(options.bone)) == NO_BONE then
        return self:fail("no bone " .. options.bone .. " on " .. tostring(util.name(target)))
    end

    local class = assets.load(skeletal and SKELETAL_MESH_COMPONENT or STATIC_MESH_COMPONENT)
    local ok, err = pcall(function()
        local component = actor:AddComponentByClass(class, true, IDENTITY, false)
        self.component = component
        if skeletal then
            component:SetSkeletalMeshAsset(mesh)
        else
            component:SetStaticMesh(mesh)
        end
        local bone = FName(options.bone or "None")
        component:K2_AttachToComponent(target, bone, SNAP_TO_TARGET, SNAP_TO_TARGET, SNAP_TO_TARGET, false)
        local relative = relative_transform(target, assets.find(MATH_LIBRARY), options)
        component:K2_SetRelativeTransform(relative, false, {}, false)
        if options.physics then
            start_physics(component)
        end
    end)
    if not ok then
        self:detach()
        return self:fail("could not attach: " .. tostring(err))
    end
    self.reason = nil
end

--- Destroys the mesh, and for a player stops attaching it on new maps. Safe to call more than once.
function Attachment:remove()
    if not self.active then
        return
    end
    self.active = false
    if self.event_handle then
        self.event_handle:remove()
    end
    for _, wait in ipairs(self.waits) do
        wait:remove()
    end
    self:detach()
    self.reason = "removed"
    live[self] = nil
end

-- Checks a public function's arguments, raising errors at that function's caller.
local function check_arguments(api, mesh, options)
    if type(mesh) ~= "string" and not util.valid(mesh) then
        error(api .. ": mesh must be a path or a loaded mesh, got " .. type(mesh), 3)
    end
    arguments.check(api, "options", options, "table", true, 4)
    options = options or {}
    arguments.check(api, "options.bone", options.bone, "string", true, 4)
    arguments.check(api, "options.physics", options.physics, "boolean", true, 4)
    arguments.check(api, "options.offset", options.offset, "table", true, 4)
    return options
end

local function new_attachment(api, mesh, options)
    local attachment =
        setmetatable({ active = true, api = api, mesh = mesh, options = options, waits = {} }, Attachment)
    live[attachment] = true
    if not unload_registered then
        unload_registered = true
        require("sgmod.unload").add(function()
            for each in pairs(live) do
                each:remove()
            end
        end)
    end
    return attachment
end

local function player_id(state)
    return util.safe(function()
        return state:GetPlayerId()
    end)
end

local function character_player_id(character)
    return util.safe(function()
        return character.PlayerState:GetPlayerId()
    end)
end

-- Attaches to the character of the player with id now, if there is one, and to each new character that player gets.
local function follow_player(attachment, id)
    for _, character in ipairs(find.all(game_paths.short_name(game_paths.classes.player_character))) do
        if character_player_id(character) == id then
            attachment:attach_to(character)
        end
    end
    attachment.event_handle = require("sgmod.construct").on_construct(
        game_paths.classes.player_character,
        function(character)
            local waited = 0
            local wait
            wait = frames.each(function()
                waited = waited + 1
                local found = character_player_id(character)
                if found ~= nil or waited >= PLAYER_WAIT_FRAMES or not util.valid(character) then
                    wait:remove()
                    if found == id then
                        attachment:attach_to(character)
                    end
                end
            end)
            attachment.waits[#attachment.waits + 1] = wait
        end
    )
end

--- Shows mesh on a player's character, attached to options.bone, now if the character exists and again on every map.
--- The mesh should be modelled on the reference character with its origin at the bone's rest position.
---@param mesh string|any A mesh's full path, such as "/Game/Mods/MyHat/SM_Hat.SM_Hat", or a loaded mesh.
---@param options SG.PlayerAttachOptions?
---@return SG.Attachment
function Attach.player(mesh, options)
    options = check_arguments("sg.player.attach", mesh, options)
    local attachment = new_attachment("sg.player.attach", mesh, options)
    attachment.reason = "waiting for the player"
    if options.player == nil then
        attachment.event_handle = require("sgmod.events").on("map_loaded", function(event)
            attachment:attach_to(event.pawn)
        end)
        return attachment
    end
    local id = player_id(options.player)
    if id == nil then
        error("sg.player.attach: options.player must be a live PlayerState", 2)
    end
    follow_player(attachment, id)
    return attachment
end

--- Shows mesh on actor, attached to options.bone of its mesh, until removed or the actor is destroyed.
--- Call from the game thread: a hook, a timer, a key bind or an event.
---@param actor any The actor, such as an enemy.
---@param mesh string|any A mesh's full path, such as "/Game/Mods/MyHat/SM_Hat.SM_Hat", or a loaded mesh.
---@param options SG.AttachOptions?
---@return SG.Attachment
function Attach.actor(actor, mesh, options)
    if not util.valid(actor) then
        error("sg.attach: actor must be a live actor", 2)
    end
    options = check_arguments("sg.attach", mesh, options)
    local attachment = new_attachment("sg.attach", mesh, options)
    attachment:attach_to(actor)
    return attachment
end

return Attach
