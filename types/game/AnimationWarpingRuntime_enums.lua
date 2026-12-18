---@enum EActorMovementCompensationMode
local EActorMovementCompensationMode = {
    ComponentSpace = 0,
    WorldSpace = 1,
    SuddenMotionOnly = 2,
    EActorMovementCompensationMode_MAX = 3,
}

---@enum EFootPlacementLockType
local EFootPlacementLockType = {
    Unlocked = 0,
    PivotAroundBall = 1,
    PivotAroundAnkle = 2,
    LockRotation = 3,
    EFootPlacementLockType_MAX = 4,
}

---@enum EOffsetRootBoneMode
local EOffsetRootBoneMode = {
    Accumulate = 0,
    Interpolate = 1,
    LockOffsetAndConsumeAnimation = 2,
    LockOffsetIncreaseAndConsumeAnimation = 3,
    LockOffsetAndIgnoreAnimation = 4,
    Release = 5,
    EOffsetRootBoneMode_MAX = 6,
}

---@enum EOffsetRootBone_CollisionTestingMode
local EOffsetRootBone_CollisionTestingMode = {
    Disabled = 0,
    ShrinkMaxTranslation = 1,
    PlanarCollision = 2,
    EOffsetRootBone_MAX = 3,
}

---@enum EOrientationWarpingSpace
local EOrientationWarpingSpace = {
    ComponentTransform = 0,
    RootBoneTransform = 1,
    CustomTransform = 2,
    EOrientationWarpingSpace_MAX = 3,
}

---@enum EPelvisHeightMode
local EPelvisHeightMode = {
    AllLegs = 0,
    AllPlantedFeet = 1,
    FrontPlantedFeetUphill_FrontFeetDownhill = 2,
    EPelvisHeightMode_MAX = 3,
}

