---@enum ECustomizableObjectGroupType
local ECustomizableObjectGroupType = {
    COGT_TOGGLE = 0,
    COGT_ALL = 1,
    COGT_ONE = 2,
    COGT_ONE_OR_NONE = 3,
    COGT_MAX = 4,
}

---@enum ECustomizableObjectNumBoneInfluences
local ECustomizableObjectNumBoneInfluences = {
    Four = 4,
    Eight = 8,
    Twelve = 12,
    ECustomizableObjectNumBoneInfluences_MAX = 13,
}

---@enum ECustomizableObjectOptimizationLevel
local ECustomizableObjectOptimizationLevel = {
    None = 0,
    Minimal = 1,
    Maximum = 2,
    FromCustomizableObject = 3,
    ECustomizableObjectOptimizationLevel_MAX = 4,
}

---@enum ECustomizableObjectProjectorType
local ECustomizableObjectProjectorType = {
    Planar = 0,
    Cylindrical = 1,
    Wrapping = 2,
    ECustomizableObjectProjectorType_MAX = 3,
}

---@enum ECustomizableObjectTextureCompression
local ECustomizableObjectTextureCompression = {
    None = 0,
    Fast = 1,
    HighQuality = 2,
    ECustomizableObjectTextureCompression_MAX = 3,
}

---@enum EMutableCompileMeshType
local EMutableCompileMeshType = {
    Full = 0,
    Local = 1,
    LocalAndChildren = 2,
    AddWorkingSetNoChildren = 3,
    AddWorkingSetAndChildren = 4,
    EMutableCompileMeshType_MAX = 5,
}

---@enum EMutableParameterType
local EMutableParameterType = {
    None = 0,
    Bool = 1,
    Int = 2,
    Float = 3,
    Color = 4,
    Projector = 5,
    Texture = 6,
    Transform = 7,
    SkeletalMesh = 8,
    Material = 9,
    InstancedStruct = 10,
    EMutableParameterType_MAX = 11,
}

---@enum EPackageSaveResolutionType
local EPackageSaveResolutionType = {
    None = 0,
    NewFile = 1,
    ReusedFile = 2,
    Overriden = 3,
    UnableToOverride = 4,
    EPackageSaveResolutionType_MAX = 5,
}

---@enum EUpdateResult
local EUpdateResult = {
    Success = 0,
    Warning = 1,
    Error = 2,
    ErrorOptimized = 3,
    ErrorReplaced = 4,
    ErrorDiscarded = 5,
    Error16BitBoneIndex = 6,
    ErrorUncompiled = 7,
    EUpdateResult_MAX = 8,
}

