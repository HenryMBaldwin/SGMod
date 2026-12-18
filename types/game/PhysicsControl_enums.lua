---@enum EPhysicsControlForceType
local EPhysicsControlForceType = {
    Force = 0,
    Acceleration = 1,
    Impulse = 2,
    VelocityChange = 3,
    EPhysicsControlForceType_MAX = 4,
}

---@enum EPhysicsControlKinematicTargetSpace
local EPhysicsControlKinematicTargetSpace = {
    World = 0,
    Component = 1,
    OffsetInBoneSpace = 2,
    OffsetInWorldSpace = 3,
    OffsetInComponentSpace = 4,
    IgnoreTarget = 5,
    EPhysicsControlKinematicTargetSpace_MAX = 6,
}

---@enum EPhysicsControlSpace
local EPhysicsControlSpace = {
    World = 0,
    Component = 1,
    Body = 2,
    EPhysicsControlSpace_MAX = 3,
}

---@enum EPhysicsControlType
local EPhysicsControlType = {
    WorldSpace = 0,
    ParentSpace = 1,
    EPhysicsControlType_MAX = 2,
}

---@enum EPhysicsMovementType
local EPhysicsMovementType = {
    Static = 0,
    Kinematic = 1,
    Simulated = 2,
    Default = 3,
    EPhysicsMovementType_MAX = 4,
}

---@enum EResetToCachedTargetBehavior
local EResetToCachedTargetBehavior = {
    ResetImmediately = 0,
    ResetDuringUpdateControls = 1,
    EResetToCachedTargetBehavior_MAX = 2,
}

---@enum MapConstraintsBehaviorType
local MapConstraintsBehaviorType = {
    AuthoredSkeleton = 0,
    DefaultTransform = 1,
    None = 2,
    MapConstraintsBehaviorType_MAX = 3,
}

