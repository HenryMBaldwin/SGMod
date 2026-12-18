---@meta

---@class ABP_InstanceArray_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HierarchicalInstancedStaticMesh UHierarchicalInstancedStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field ['Offset X'] double
---@field MeshcountX int32
---@field ['Instanced Static Mesh'] UInstancedStaticMeshComponent
---@field MeshcountY int32
---@field Transform TArray<FTransform>
---@field ['Offset Y'] double
local ABP_InstanceArray_C = {}

function ABP_InstanceArray_C:UserConstructionScript() end
function ABP_InstanceArray_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_InstanceArray_C:ExecuteUbergraph_BP_InstanceArray(EntryPoint) end


