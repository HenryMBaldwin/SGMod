---@enum EAnimAssetLoopMode
local EAnimAssetLoopMode = {
    Auto = 0,
    ForceLoop = 1,
    ForceNonLoop = 2,
    EAnimAssetLoopMode_MAX = 3,
}

---@enum EAnimGroupSynchronizationMode
local EAnimGroupSynchronizationMode = {
    NoSynchronization = 0,
    SynchronizeUsingGroupName = 1,
    SynchronizeUsingUniqueGroupName = 2,
    EAnimGroupSynchronizationMode_MAX = 3,
}

---@enum EAnimGroupSynchronizationRole
local EAnimGroupSynchronizationRole = {
    CanBeLeader = 0,
    AlwaysFollower = 1,
    AlwaysLeader = 2,
    TransitionLeader = 3,
    TransitionFollower = 4,
    ExclusiveAlwaysLeader = 5,
    EAnimGroupSynchronizationRole_MAX = 6,
}

---@enum EAnimNextCallFunctionCallSite
local EAnimNextCallFunctionCallSite = {
    BecomeRelevant = 0,
    PreUpdate = 1,
    PostUpdate = 2,
    EAnimNextCallFunctionCallSite_MAX = 3,
}

---@enum EAnimNextInjectionBlendMode
local EAnimNextInjectionBlendMode = {
    Standard = 0,
    Inertialization = 1,
    EAnimNextInjectionBlendMode_MAX = 2,
}

---@enum EAnimNextInjectionLifetimeType
local EAnimNextInjectionLifetimeType = {
    Auto = 0,
    ForcePersistent = 1,
    EAnimNextInjectionLifetimeType_MAX = 2,
}

---@enum EAnimNextInjectionStatus
local EAnimNextInjectionStatus = {
    None = 0,
    Pending = 1,
    Playing = 2,
    Completed = 4,
    Expired = 16,
    Interrupted = 64,
    BlendingOut = 128,
    EAnimNextInjectionStatus_MAX = 129,
}

---@enum EAnimNextInjectionType
local EAnimNextInjectionType = {
    InjectObject = 0,
    EvaluationModifier = 1,
    EAnimNextInjectionType_MAX = 2,
}

---@enum EAnimNextReferencePoseType
local EAnimNextReferencePoseType = {
    MeshLocalSpace = 0,
    AdditiveIdentity = 1,
    EAnimNextReferencePoseType_MAX = 2,
}

---@enum EAnimNext_ModifyCurveApplyMode
local EAnimNext_ModifyCurveApplyMode = {
    Add = 0,
    Scale = 1,
    Blend = 2,
    EAnimNext_MAX = 3,
}

---@enum EAnimationStartTimeType
local EAnimationStartTimeType = {
    TimeInSeconds = 0,
    TimePercent = 1,
    EAnimationStartTimeType_MAX = 2,
}

---@enum EUninjectionResult
local EUninjectionResult = {
    Succeeded = 0,
    Failed = 1,
    EUninjectionResult_MAX = 2,
}

