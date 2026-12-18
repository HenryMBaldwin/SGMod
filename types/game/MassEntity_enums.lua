---@enum EActivationState
local EActivationState = {
    Inactive = 0,
    Active = 1,
    OneShot = 2,
    EActivationState_MAX = 3,
}

---@enum EMassCommandOperationType
local EMassCommandOperationType = {
    None = 0,
    Create = 1,
    Add = 2,
    Remove = 3,
    ChangeComposition = 4,
    Set = 5,
    Destroy = 6,
    MAX = 7,
}

---@enum EMassFragmentAccess
local EMassFragmentAccess = {
    None = 0,
    ReadOnly = 1,
    ReadWrite = 2,
    MAX = 3,
}

---@enum EMassFragmentPresence
local EMassFragmentPresence = {
    All = 0,
    Any = 1,
    None = 2,
    Optional = 3,
    MAX = 4,
}

---@enum EMassObservedOperation
local EMassObservedOperation = {
    AddElement = 0,
    RemoveElement = 1,
    DestroyEntity = 2,
    CreateEntity = 3,
    MAX = 4,
    Add = 5,
    Remove = 6,
}

---@enum EMassProcessingPhase
local EMassProcessingPhase = {
    PrePhysics = 0,
    StartPhysics = 1,
    DuringPhysics = 2,
    EndPhysics = 3,
    PostPhysics = 4,
    FrameEnd = 5,
    MAX = 6,
}

---@enum EMassQueryBasedPruning
local EMassQueryBasedPruning = {
    Prune = 0,
    Never = 1,
    Default = 0,
    EMassQueryBasedPruning_MAX = 2,
}

---@enum EProcessorExecutionFlags
local EProcessorExecutionFlags = {
    None = 0,
    Standalone = 1,
    Server = 2,
    Client = 4,
    Editor = 8,
    EditorWorld = 16,
    AllNetModes = 7,
    AllWorldModes = 23,
    All = 31,
    EProcessorExecutionFlags_MAX = 32,
}

