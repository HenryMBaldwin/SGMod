---@enum EDataflowMeshFloatSamplerOutputType
local EDataflowMeshFloatSamplerOutputType = {
    ClosestPointDistance = 0,
    ClosestTriangleID = 1,
    EDataflowMeshFloatSamplerOutputType_MAX = 2,
}

---@enum EDataflowMeshVectorSamplerOutputType
local EDataflowMeshVectorSamplerOutputType = {
    VectorToClosestPoint = 0,
    ClosestPoint = 1,
    ClosestTriangleNormal = 2,
    UV = 3,
    EDataflowMeshVectorSamplerOutputType_MAX = 4,
}

---@enum EDataflowSlicePlaneOrientation
local EDataflowSlicePlaneOrientation = {
    XYPlane = 0,
    YZPlane = 1,
    ZXPlane = 2,
    EDataflowSlicePlaneOrientation_MAX = 3,
}

---@enum EDataflowStairTypeEnum
local EDataflowStairTypeEnum = {
    Linear = 0,
    Floating = 1,
    Curved = 2,
    Spiral = 3,
    EDataflowStairTypeEnum_MAX = 4,
}

---@enum EDataflowWeightMapOverrideType
local EDataflowWeightMapOverrideType = {
    ReplaceAll = 0,
    AddDifference = 1,
    ReplaceChanged = 2,
    EDataflowWeightMapOverrideType_MAX = 3,
}

---@enum EMakeMeshTypeEnum
local EMakeMeshTypeEnum = {
    Sphere = 0,
    Capsule = 1,
    Cylinder = 2,
    EMakeMeshTypeEnum_MAX = 3,
}

---@enum EProxySourceType
local EProxySourceType = {
    All = 0,
    Specific = 1,
    EProxySourceType_MAX = 2,
}

