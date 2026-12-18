---@enum EAttributeBasedRootMotionMode
local EAttributeBasedRootMotionMode = {
    ApplyDelta = 0,
    ApplyVelocity = 1,
    EAttributeBasedRootMotionMode_MAX = 2,
}

---@enum EMotionWarpRotationMethod
local EMotionWarpRotationMethod = {
    Slerp = 0,
    SlerpWithClampedRate = 1,
    ConstantRate = 2,
    Scale = 3,
    EMotionWarpRotationMethod_MAX = 4,
}

---@enum EMotionWarpRotationType
local EMotionWarpRotationType = {
    Default = 0,
    Facing = 1,
    OppositeDefault = 2,
    OppositeFacing = 3,
    EMotionWarpRotationType_MAX = 4,
}

---@enum EPrecomputedWarpUpdateMode
local EPrecomputedWarpUpdateMode = {
    World = 0,
    Relative = 1,
    EPrecomputedWarpUpdateMode_MAX = 2,
}

---@enum EPrecomputedWarpWeightCurveType
local EPrecomputedWarpWeightCurveType = {
    FromRootMotionTranslation = 0,
    FromRootMotionRotation = 1,
    Linear = 2,
    EaseIn = 3,
    EaseOut = 4,
    EaseInOut = 5,
    Instant = 6,
    DoNotWarp = 7,
    EPrecomputedWarpWeightCurveType_MAX = 8,
}

---@enum ERootMotionModifierState
local ERootMotionModifierState = {
    Waiting = 0,
    Active = 1,
    MarkedForRemoval = 2,
    Disabled = 3,
    ERootMotionModifierState_MAX = 4,
}

---@enum ESwitchOffConditionAngleOp
local ESwitchOffConditionAngleOp = {
    LessThan = 0,
    GreaterThan = 1,
    ESwitchOffConditionAngleOp_MAX = 2,
}

---@enum ESwitchOffConditionCompositeOp
local ESwitchOffConditionCompositeOp = {
    Or = 0,
    And = 1,
    ESwitchOffConditionCompositeOp_MAX = 2,
}

---@enum ESwitchOffConditionDistanceAxesType
local ESwitchOffConditionDistanceAxesType = {
    AllAxes = 0,
    IgnoreZAxis = 1,
    OnlyZAxis = 2,
    ESwitchOffConditionDistanceAxesType_MAX = 3,
}

---@enum ESwitchOffConditionDistanceOp
local ESwitchOffConditionDistanceOp = {
    LessThan = 0,
    GreaterThan = 1,
    ESwitchOffConditionDistanceOp_MAX = 2,
}

---@enum ESwitchOffConditionEffect
local ESwitchOffConditionEffect = {
    CancelFollow = 0,
    CancelWarping = 1,
    PauseWarping = 2,
    PauseRootMotion = 3,
    ESwitchOffConditionEffect_MAX = 4,
}

---@enum EWarpPointAnimProvider
local EWarpPointAnimProvider = {
    None = 0,
    Static = 1,
    Bone = 2,
    EWarpPointAnimProvider_MAX = 3,
}

---@enum EWarpTargetLocationOffsetDirection
local EWarpTargetLocationOffsetDirection = {
    TargetsForwardVector = 0,
    VectorFromTargetToOwner = 1,
    WorldSpace = 2,
    EWarpTargetLocationOffsetDirection_MAX = 3,
}

