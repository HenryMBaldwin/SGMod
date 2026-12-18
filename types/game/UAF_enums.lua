---@enum EAnimNextModuleEventDependencyOrdering
local EAnimNextModuleEventDependencyOrdering = {
    Before = 0,
    After = 1,
    EAnimNextModuleEventDependencyOrdering_MAX = 2,
}

---@enum EAnimNextModuleInitMethod
local EAnimNextModuleInitMethod = {
    None = 0,
    InitializeAndPause = 1,
    InitializeAndPauseInEditor = 2,
    InitializeAndRun = 3,
    EAnimNextModuleInitMethod_MAX = 4,
}

---@enum EUAFBindingSourceType
local EUAFBindingSourceType = {
    Variable = 0,
    SubProperty = 1,
    Function = 2,
    EUAFBindingSourceType_MAX = 3,
}

---@enum EUAFBlendProfileType
local EUAFBlendProfileType = {
    WeightFactor = 0,
    TimeFactor = 1,
    EUAFBlendProfileType_MAX = 2,
}

---@enum EUAFSkeletalMeshComponentOutputMode
local EUAFSkeletalMeshComponentOutputMode = {
    WriteToSkeletalMeshComponentPose = 0,
    SkipWriteToSkeletalMeshComponentPose = 1,
    EUAFSkeletalMeshComponentOutputMode_MAX = 2,
}

