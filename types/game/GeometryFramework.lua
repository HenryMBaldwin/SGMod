---@meta

---@class ADynamicMeshActor : AActor
---@field DynamicMeshComponent UDynamicMeshComponent
---@field bEnableComputeMeshPool boolean
---@field DynamicMeshPool UDynamicMeshPool
local ADynamicMeshActor = {}

---@param Mesh UDynamicMesh
function ADynamicMeshActor:ReleaseComputeMesh(Mesh) end
function ADynamicMeshActor:ReleaseAllComputeMeshes() end
function ADynamicMeshActor:GetDynamicMeshComponent() end
function ADynamicMeshActor:GetComputeMeshPool() end
function ADynamicMeshActor:FreeAllComputeMeshes() end
function ADynamicMeshActor:AllocateComputeMesh() end


---@class FDynamicMeshChangeInfo
---@field Type EDynamicMeshChangeType
---@field Flags EDynamicMeshAttributeChangeFlags
---@field bIsRevertChange boolean
local FDynamicMeshChangeInfo = {}



---@class IMeshCommandChangeTarget : IInterface
local IMeshCommandChangeTarget = {}


---@class IMeshReplacementCommandChangeTarget : IInterface
local IMeshReplacementCommandChangeTarget = {}


---@class IMeshVertexCommandChangeTarget : IInterface
local IMeshVertexCommandChangeTarget = {}


---@class UBaseDynamicMeshComponent : UMeshComponent
---@field bExplicitShowWireframe boolean
---@field WireframeColor FLinearColor
---@field ColorMode EDynamicMeshComponentColorOverrideMode
---@field ConstantColor FColor
---@field ColorSpaceMode EDynamicMeshVertexColorTransformMode
---@field bTwoSided boolean
---@field bEnableFlatShading boolean
---@field bEnableViewModeOverrides boolean
---@field OverrideRenderMaterial UMaterialInterface
---@field SecondaryRenderMaterial UMaterialInterface
---@field WireframeMaterialOverride UMaterialInterface
---@field SecondaryWireframeMaterialOverride UMaterialInterface
---@field bEnableRayTracing boolean
---@field DrawPath EDynamicMeshDrawPath
---@field DistanceFieldMode EDynamicMeshComponentDistanceFieldMode
---@field BaseMaterials TArray<UMaterialInterface>
local UBaseDynamicMeshComponent = {}

---@param bEnabled boolean
function UBaseDynamicMeshComponent:SetViewModeOverridesEnabled(bEnabled) end
---@param NewMode EDynamicMeshVertexColorTransformMode
function UBaseDynamicMeshComponent:SetVertexColorSpaceTransformMode(NewMode) end
---@param bEnabled boolean
function UBaseDynamicMeshComponent:SetShadowsEnabled(bEnabled) end
---@param Material UMaterialInterface
function UBaseDynamicMeshComponent:SetSecondaryRenderMaterial(Material) end
---@param bSetVisible boolean
function UBaseDynamicMeshComponent:SetSecondaryBuffersVisibility(bSetVisible) end
---@param Material UMaterialInterface
function UBaseDynamicMeshComponent:SetOverrideWireframeRenderMaterial(Material) end
---@param Material UMaterialInterface
function UBaseDynamicMeshComponent:SetOverrideSecondaryWireframeRenderMaterial(Material) end
---@param Material UMaterialInterface
function UBaseDynamicMeshComponent:SetOverrideRenderMaterial(Material) end
---@param NewDrawPath EDynamicMeshDrawPath
function UBaseDynamicMeshComponent:SetMeshDrawPath(NewDrawPath) end
---@param bEnable boolean
function UBaseDynamicMeshComponent:SetEnableWireframeRenderPass(bEnable) end
---@param bSetEnabled boolean
function UBaseDynamicMeshComponent:SetEnableRaytracing(bSetEnabled) end
---@param bEnable boolean
function UBaseDynamicMeshComponent:SetEnableFlatShading(bEnable) end
---@param NewDistFieldMode EDynamicMeshComponentDistanceFieldMode
function UBaseDynamicMeshComponent:SetDistanceFieldMode(NewDistFieldMode) end
---@param NewColor FColor
function UBaseDynamicMeshComponent:SetConstantOverrideColor(NewColor) end
---@param NewMode EDynamicMeshComponentColorOverrideMode
function UBaseDynamicMeshComponent:SetColorOverrideMode(NewMode) end
---@param K int32
function UBaseDynamicMeshComponent:HasOverrideRenderMaterial(K) end
function UBaseDynamicMeshComponent:GetViewModeOverridesEnabled() end
function UBaseDynamicMeshComponent:GetVertexColorSpaceTransformMode() end
function UBaseDynamicMeshComponent:GetShadowsEnabled() end
function UBaseDynamicMeshComponent:GetSecondaryRenderMaterial() end
function UBaseDynamicMeshComponent:GetSecondaryBuffersVisibility() end
function UBaseDynamicMeshComponent:GetOverrideWireframeRenderMaterial() end
function UBaseDynamicMeshComponent:GetOverrideSecondaryWireframeRenderMaterial() end
---@param MaterialIndex int32
function UBaseDynamicMeshComponent:GetOverrideRenderMaterial(MaterialIndex) end
function UBaseDynamicMeshComponent:GetMeshDrawPath() end
function UBaseDynamicMeshComponent:GetFlatShadingEnabled() end
function UBaseDynamicMeshComponent:GetEnableWireframeRenderPass() end
function UBaseDynamicMeshComponent:GetEnableRaytracing() end
function UBaseDynamicMeshComponent:GetDynamicMesh() end
function UBaseDynamicMeshComponent:GetDistanceFieldMode() end
function UBaseDynamicMeshComponent:GetConstantOverrideColor() end
function UBaseDynamicMeshComponent:GetColorOverrideMode() end
function UBaseDynamicMeshComponent:ClearSecondaryRenderMaterial() end
function UBaseDynamicMeshComponent:ClearOverrideWireframeRenderMaterial() end
function UBaseDynamicMeshComponent:ClearOverrideSecondaryWireframeRenderMaterial() end
function UBaseDynamicMeshComponent:ClearOverrideRenderMaterial() end


---@class UDynamicMesh : UObject
---@field MeshModifiedBPEvent FDynamicMeshMeshModifiedBPEvent
---@field MeshGenerator UDynamicMeshGenerator
---@field bEnableMeshGenerator boolean
local UDynamicMesh = {}

function UDynamicMesh:ResetToCube() end
function UDynamicMesh:Reset() end
function UDynamicMesh:IsEmpty() end
function UDynamicMesh:GetTriangleCount() end


---@class UDynamicMeshComponent : UBaseDynamicMeshComponent
---@field MeshObject UDynamicMesh
---@field bAllowsGeometrySelection boolean
---@field TangentsType EDynamicMeshComponentTangentsMode
---@field CollisionType ECollisionTraceFlag
---@field bUseAsyncCooking boolean
---@field bEnableComplexCollision boolean
---@field bDeferCollisionUpdates boolean
---@field bDisableMeshUVHitResults boolean
---@field MeshBodySetup UBodySetup
---@field AggGeom FKAggregateGeom
---@field AsyncBodySetupQueue TArray<UBodySetup>
local UDynamicMeshComponent = {}

---@param bCreateIfMissing boolean
---@param bDeleteExtraSlots boolean
function UDynamicMeshComponent:ValidateMaterialSlots(bCreateIfMissing, bDeleteExtraSlots) end
---@param bOnlyIfPending boolean
function UDynamicMeshComponent:UpdateCollision(bOnlyIfPending) end
---@param NewTangentsType EDynamicMeshComponentTangentsMode
function UDynamicMeshComponent:SetTangentsType(NewTangentsType) end
---@param NewMesh UDynamicMesh
function UDynamicMeshComponent:SetDynamicMesh(NewMesh) end
---@param bEnabled boolean
---@param bImmediateUpdate boolean
function UDynamicMeshComponent:SetDeferredCollisionUpdatesEnabled(bEnabled, bImmediateUpdate) end
---@param bEnabled boolean
---@param bImmediateUpdate boolean
function UDynamicMeshComponent:SetComplexAsSimpleCollisionEnabled(bEnabled, bImmediateUpdate) end
---@param bInAllowsGeometrySelection boolean
function UDynamicMeshComponent:SetAllowsGeometrySelection(bInAllowsGeometrySelection) end
---@param bPositions boolean
---@param bNormals boolean
---@param bUVs boolean
---@param bColors boolean
function UDynamicMeshComponent:NotifyMeshVertexAttributesModified(bPositions, bNormals, bUVs, bColors) end
function UDynamicMeshComponent:NotifyMeshModified() end
function UDynamicMeshComponent:GetTangentsTypePure() end
function UDynamicMeshComponent:GetTangentsType() end
function UDynamicMeshComponent:EnableComplexAsSimpleCollision() end
---@param NewMaterialSet TArray<UMaterialInterface>
---@param bDeleteExtraSlots boolean
function UDynamicMeshComponent:ConfigureMaterialSet(NewMaterialSet, bDeleteExtraSlots) end
function UDynamicMeshComponent:AllowsGeometrySelection() end


---@class UDynamicMeshGenerator : UObject
local UDynamicMeshGenerator = {}


---@class UDynamicMeshPool : UObject
---@field CachedMeshes TArray<UDynamicMesh>
---@field AllCreatedMeshes TArray<UDynamicMesh>
local UDynamicMeshPool = {}

---@param Mesh UDynamicMesh
function UDynamicMeshPool:ReturnMesh(Mesh) end
function UDynamicMeshPool:ReturnAllMeshes() end
function UDynamicMeshPool:RequestMesh() end
function UDynamicMeshPool:FreeAllMeshes() end


---@class UDynamicMeshProcessorBlueprint : UObject
---@field bRequiresGameThread boolean
local UDynamicMeshProcessorBlueprint = {}

---@param TargetMesh UDynamicMesh
---@param bFailed boolean
function UDynamicMeshProcessorBlueprint:ProcessDynamicMesh(TargetMesh, bFailed) end


