---@meta

---@class ABP_NinjaMesh_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NG_NinjaMesh UNG_NinjaMeshComponent
---@field DynamicMaterial UMaterialInstanceDynamic
---@field InitTimer FTimerHandle
local ABP_NinjaMesh_C = {}

function ABP_NinjaMesh_C:ReceiveBeginPlay() end
function ABP_NinjaMesh_C:Init() end
---@param EntryPoint int32
function ABP_NinjaMesh_C:ExecuteUbergraph_BP_NinjaMesh(EntryPoint) end


