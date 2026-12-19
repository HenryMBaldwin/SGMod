--- Attaches static and skeletal meshes to the player's character, again on every map.

local arguments = require("sgmod.core.arguments")
local assets = require("sgmod.assets")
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
---@field bone SG.PlayerBone? Bone of the player's character. Default: the character's origin, no bone.
---@field physics boolean? Simulate a skeletal mesh's physics asset; its kinematic bodies stay fixed. Default false.
---@field offset SG.AttachOffset? Moves the mesh in its own space before placing it.

---@class SG.Attachment
---@field active boolean False once removed.
---@field reason string? Why the mesh is not attached, while it is not.
---@field component any? The mesh component while attached.
---@field mesh string|any The path or mesh given.
---@field options SG.AttachOptions
---@field event_handle SG.EventHandle?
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

-- Where the mesh sits relative to the bone: as modelled on the reference character, origin at the bone's rest position.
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
        log.core:warn("sg.player.attach %s: %s", tostring(self.mesh), reason)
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

-- Replaces any current component with a new one on pawn.
function Attachment:attach_to(pawn)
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
    local target = util.safe(function()
        return pawn.Mesh
    end)
    if not util.valid(target) then
        return self:fail("the player's character has no mesh")
    end
    if options.bone and target:GetBoneIndex(FName(options.bone)) == NO_BONE then
        return self:fail("no bone " .. options.bone .. " on " .. tostring(util.name(target)))
    end

    local class = assets.load(skeletal and SKELETAL_MESH_COMPONENT or STATIC_MESH_COMPONENT)
    local ok, err = pcall(function()
        local component = pawn:AddComponentByClass(class, true, IDENTITY, false)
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

--- Destroys the mesh and stops attaching it on new maps. Safe to call more than once.
function Attachment:remove()
    if not self.active then
        return
    end
    self.active = false
    if self.event_handle then
        self.event_handle:remove()
    end
    self:detach()
    self.reason = "removed"
    live[self] = nil
end

--- Shows mesh on the player's character, attached to options.bone, now if the player exists and again on every map.
--- Model the mesh on the reference character with its origin at the bone's rest position; it then sits as modelled.
---@param mesh string|any A mesh's full path, such as "/Game/Mods/MyHat/SM_Hat.SM_Hat", or a loaded mesh.
---@param options SG.AttachOptions?
---@return SG.Attachment
function Attach.attach(mesh, options)
    if type(mesh) ~= "string" and not util.valid(mesh) then
        error("sg.player.attach: mesh must be a path or a loaded mesh, got " .. type(mesh), 2)
    end
    arguments.check("sg.player.attach", "options", options, "table", true)
    options = options or {}
    arguments.check("sg.player.attach", "options.bone", options.bone, "string", true)
    arguments.check("sg.player.attach", "options.physics", options.physics, "boolean", true)
    arguments.check("sg.player.attach", "options.offset", options.offset, "table", true)

    local attachment = setmetatable({ active = true, mesh = mesh, options = options }, Attachment)
    live[attachment] = true
    if not unload_registered then
        unload_registered = true
        require("sgmod.unload").add(function()
            for each in pairs(live) do
                each:remove()
            end
        end)
    end
    attachment.reason = "waiting for the player"
    attachment.event_handle = require("sgmod.events").on("map_loaded", function(event)
        attachment:attach_to(event.pawn)
    end)
    return attachment
end

return Attach
