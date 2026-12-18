---@enum EInterchangeGroomCacheImportType
local EInterchangeGroomCacheImportType = {
    None = 0,
    Strands = 1,
    Guides = 2,
    All = 3,
    EInterchangeGroomCacheImportType_MAX = 4,
}

---@enum EInterchangeNaniteFallbackTarget
local EInterchangeNaniteFallbackTarget = {
    Auto = 0,
    PercentTriangles = 1,
    RelativeError = 2,
    EInterchangeNaniteFallbackTarget_MAX = 3,
}

---@enum EInterchangeNaniteGenerateFallback
local EInterchangeNaniteGenerateFallback = {
    PlatformDefault = 0,
    Enabled = 1,
    EInterchangeNaniteGenerateFallback_MAX = 2,
}

---@enum EInterchangeNaniteShapePreservation
local EInterchangeNaniteShapePreservation = {
    None = 0,
    PreserveArea = 1,
    Voxelize = 2,
    EInterchangeNaniteShapePreservation_MAX = 3,
}

---@enum EInterchangeSkeletalMeshContentType
local EInterchangeSkeletalMeshContentType = {
    All = 0,
    Geometry = 1,
    SkinningWeights = 2,
    MAX = 3,
}

