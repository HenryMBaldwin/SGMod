---@enum EClusterConnectionTypeEnum
local EClusterConnectionTypeEnum = {
    Chaos_PointImplicit = 0,
    Chaos_DelaunayTriangulation = 1,
    Chaos_MinimalSpanningSubsetDelaunayTriangulation = 2,
    Chaos_PointImplicitAugmentedWithMinimalDelaunay = 3,
    Chaos_BoundsOverlapFilteredDelaunayTriangulation = 4,
    Chaos_None = 5,
    Chaos_EClsuterCreationParameters_Max = 6,
    Chaos_MAX = 7,
}

---@enum ERelayThrottlingState
local ERelayThrottlingState = {
    Inactive = 0,
    Active = 1,
    ERelayThrottlingState_MAX = 2,
}

