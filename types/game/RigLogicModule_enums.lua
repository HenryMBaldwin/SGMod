---@enum EActivationFunction
local EActivationFunction = {
    Linear = 0,
    ReLU = 1,
    LeakyReLU = 2,
    Tanh = 3,
    Sigmoid = 4,
    EActivationFunction_MAX = 5,
}

---@enum EArchetype
local EArchetype = {
    Asian = 0,
    Black = 1,
    Caucasian = 2,
    Hispanic = 3,
    Alien = 4,
    Other = 5,
    EArchetype_MAX = 6,
}

---@enum EAutomaticRadius
local EAutomaticRadius = {
    On = 0,
    Off = 1,
    EAutomaticRadius_MAX = 2,
}

---@enum ECoordinateSystemTransformPolicy
local ECoordinateSystemTransformPolicy = {
    Preserve = 0,
    Transform = 1,
    ECoordinateSystemTransformPolicy_MAX = 2,
}

---@enum EDNACopyPolicy
local EDNACopyPolicy = {
    Copy = 0,
    Alias = 1,
    EDNACopyPolicy_MAX = 2,
}

---@enum EDNADataLayer
local EDNADataLayer = {
    None = 0,
    Descriptor = 1,
    Definition = 3,
    Behavior = 7,
    Geometry = 11,
    GeometryWithoutBlendShapes = 19,
    MachineLearnedBehavior = 35,
    RBFBehavior = 71,
    All = 111,
    EDNADataLayer_MAX = 112,
}

---@enum EDNADataLayerUIProxy
local EDNADataLayerUIProxy = {
    Descriptor = 0,
    Definition = 1,
    Behavior = 2,
    Geometry = 3,
    GeometryNoBlendShapes = 4,
    MLBehavior = 5,
    RBFBehavior = 6,
    EDNADataLayerUIProxy_MAX = 7,
}

---@enum EDirection
local EDirection = {
    Left = 0,
    Right = 1,
    Up = 2,
    Down = 3,
    Front = 4,
    Back = 5,
    EDirection_MAX = 6,
}

---@enum EFaceWindingOrder
local EFaceWindingOrder = {
    CCW = 0,
    CW = 1,
    EFaceWindingOrder_MAX = 2,
}

---@enum EGender
local EGender = {
    Male = 0,
    Female = 1,
    Other = 2,
    EGender_MAX = 3,
}

---@enum ELodUpdateOption
local ELodUpdateOption = {
    LOD0Only = 0,
    LOD0AndLOD1Only = 1,
    LOD1AndHigher = 2,
    All = 3,
    ELodUpdateOption_MAX = 4,
}

---@enum EMachineLearnedBehaviorOperationType
local EMachineLearnedBehaviorOperationType = {
    Unspecified = 0,
    Gather = 1,
    Scatter = 2,
    MLP = 3,
    Average = 4,
    EMachineLearnedBehaviorOperationType_MAX = 5,
}

---@enum ERigLogicCalculationType
local ERigLogicCalculationType = {
    Scalar = 0,
    SSE = 1,
    AVX = 2,
    NEON = 3,
    AnyVector = 4,
    ERigLogicCalculationType_MAX = 5,
}

---@enum ERigLogicFloatingPointType
local ERigLogicFloatingPointType = {
    Float = 0,
    HalfFloat = 1,
    Auto = 2,
    ERigLogicFloatingPointType_MAX = 3,
}

---@enum ERigLogicInitPolicy
local ERigLogicInitPolicy = {
    Initialize = 0,
    Defer = 1,
    ERigLogicInitPolicy_MAX = 2,
}

---@enum ERigLogicRotationOrder
local ERigLogicRotationOrder = {
    XYZ = 0,
    XZY = 1,
    YXZ = 2,
    YZX = 3,
    ZXY = 4,
    ZYX = 5,
    ERigLogicRotationOrder_MAX = 6,
}

---@enum ERigLogicRotationType
local ERigLogicRotationType = {
    None = 0,
    EulerAngles = 3,
    Quaternions = 4,
    ERigLogicRotationType_MAX = 5,
}

---@enum ERigLogicScaleType
local ERigLogicScaleType = {
    None = 0,
    Vector = 3,
    ERigLogicScaleType_MAX = 4,
}

---@enum ERigLogicTranslationType
local ERigLogicTranslationType = {
    None = 0,
    Vector = 3,
    ERigLogicTranslationType_MAX = 4,
}

---@enum ERotationDirection
local ERotationDirection = {
    None = 0,
    Positive = 1,
    Negative = 255,
    ERotationDirection_MAX = 256,
}

---@enum ERotationRepresentation
local ERotationRepresentation = {
    EulerAngles = 0,
    Quaternion = 1,
    ERotationRepresentation_MAX = 2,
}

---@enum ERotationSequence
local ERotationSequence = {
    XYZ = 0,
    XZY = 1,
    YXZ = 2,
    YZX = 3,
    ZXY = 4,
    ZYX = 5,
    ERotationSequence_MAX = 6,
}

---@enum ERotationUnit
local ERotationUnit = {
    Degrees = 0,
    Radians = 1,
    ERotationUnit_MAX = 2,
}

---@enum EScaleRepresentation
local EScaleRepresentation = {
    Vector = 0,
    EScaleRepresentation_MAX = 1,
}

---@enum ETranslationRepresentation
local ETranslationRepresentation = {
    Vector = 0,
    ETranslationRepresentation_MAX = 1,
}

---@enum ETranslationUnit
local ETranslationUnit = {
    CM = 0,
    M = 1,
    ETranslationUnit_MAX = 2,
}

---@enum ETwistAxis
local ETwistAxis = {
    X = 0,
    Y = 1,
    Z = 2,
    ETwistAxis_MAX = 3,
}

