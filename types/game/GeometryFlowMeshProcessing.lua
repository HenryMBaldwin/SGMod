---@meta

---@class FBakeMeshMultiTextureSettings : FBakeMeshTextureImageSettings
local FBakeMeshMultiTextureSettings = {}


---@class FBakeMeshNormalMapSettings
---@field MaxDistance double
local FBakeMeshNormalMapSettings = {}



---@class FBakeMeshTextureImageSettings
---@field DetailUVLayer int32
---@field MaxDistance double
local FBakeMeshTextureImageSettings = {}



---@class FGenerateConvexHullMeshSettings
---@field bPrefilterVertices boolean
---@field PrefilterGridResolution int32
local FGenerateConvexHullMeshSettings = {}



---@class FGenerateConvexHullSettings
---@field SimplifyToTriangleCount int32
---@field GeometricToleranceAfterTarget double
---@field bPrefilterVertices boolean
---@field PrefilterGridResolution int32
local FGenerateConvexHullSettings = {}



---@class FGenerateSimpleCollisionSettings
---@field ConvexHullSettings FGenerateConvexHullSettings
---@field SweptHullSettings FGenerateSweptHullSettings
local FGenerateSimpleCollisionSettings = {}



---@class FGenerateSweptHullSettings
---@field bSimplifyPolygons boolean
---@field SweepAxis EGeometryFlow_ProjectedHullAxisMode
---@field HullTolerance float
local FGenerateSweptHullSettings = {}



---@class FMeshMakeBakingCacheSettings
---@field Dimensions FIntPoint
---@field UVLayer int32
---@field Thickness float
local FMeshMakeBakingCacheSettings = {}



---@class FMeshMakeCleanGeometrySettings
---@field FillHolesEdgeCountThresh int32
---@field FillHolesEstimatedAreaFraction double
---@field bDiscardAllAttributes boolean
---@field bClearUVs boolean
---@field bClearNormals boolean
---@field bClearTangents boolean
---@field bClearVertexColors boolean
---@field bClearMaterialIDs boolean
---@field bOutputMeshVertexNormals boolean
---@field bOutputOverlayVertexNormals boolean
local FMeshMakeCleanGeometrySettings = {}



---@class FMeshNormalFlowSettings : FMeshSimplifySettings
---@field MaxRemeshIterations int32
---@field NumExtraProjectionIterations int32
---@field bFlips boolean
---@field bSplits boolean
---@field bCollapses boolean
---@field SmoothingType EGeometryFlow_SmoothTypes
---@field SmoothingStrength float
local FMeshNormalFlowSettings = {}



---@class FMeshNormalsSettings
---@field NormalsType EGeometryFlow_ComputeNormalsType
---@field bInvert boolean
---@field bAreaWeighted boolean
---@field bAngleWeighted boolean
---@field AngleThresholdDeg double
local FMeshNormalsSettings = {}



---@class FMeshRecalculateUVsSettings
---@field UnwrapType EGeometryFlow_RecalculateUVsUnwrapType
---@field UVLayer int32
local FMeshRecalculateUVsSettings = {}



---@class FMeshRepackUVsSettings
---@field UVLayer int32
---@field TextureResolution int32
---@field GutterSize int32
---@field bAllowFlips boolean
---@field UVScale FVector2f
---@field UVTranslation FVector2f
local FMeshRepackUVsSettings = {}



---@class FMeshSimplifySettings
---@field SimplifyType EGeometryFlow_MeshSimplifyType
---@field TargetType EGeomtryFlow_MeshSimplifyTargetType
---@field TargetCount int32
---@field TargetFraction float
---@field GeometricTolerance float
---@field bDiscardAttributes boolean
---@field bPreventNormalFlips boolean
---@field bPreserveSharpEdges boolean
---@field bAllowSeamCollapse boolean
---@field bAllowSeamSplits boolean
---@field MeshBoundaryConstraints EGeometryFlow_EdgeRefineFlags
---@field GroupBorderConstraints EGeometryFlow_EdgeRefineFlags
---@field MaterialBorderConstraints EGeometryFlow_EdgeRefineFlags
local FMeshSimplifySettings = {}



---@class FMeshSolidifySettings
---@field VoxelResolution int32
---@field WindingThreshold float
---@field SurfaceConvergeSteps int32
---@field ExtendBounds float
local FMeshSolidifySettings = {}



---@class FMeshTangentsSettings
---@field TangentsType EGeometryFlow_ComputeTangentsType
---@field UVLayer int32
local FMeshTangentsSettings = {}



---@class FMeshThickenSettings
local FMeshThickenSettings = {}


---@class FVoxMorphologyOpSettings
---@field VoxelResolution int32
---@field Distance double
local FVoxMorphologyOpSettings = {}



