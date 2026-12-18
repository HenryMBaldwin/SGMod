---@meta

---@class ABP_Bonfire_01_Base_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Wood3 UStaticMeshComponent
---@field Wood2 UStaticMeshComponent
---@field Wood1 UStaticMeshComponent
---@field PointLight UPointLightComponent
---@field Audio UAudioComponent
---@field Ash UStaticMeshComponent
---@field Fire UNiagaraComponent
---@field DefaultSceneRoot USceneComponent
---@field Intensity float
---@field Radius float
---@field ['Light Color'] FLinearColor
---@field ['Indirect Intensity'] float
---@field ['Volumetric Scattering Intensity'] float
local ABP_Bonfire_01_Base_C = {}

function ABP_Bonfire_01_Base_C:UserConstructionScript() end
function ABP_Bonfire_01_Base_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_Bonfire_01_Base_C:ExecuteUbergraph_BP_Bonfire_01_Base(EntryPoint) end


