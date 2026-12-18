---@meta

---@class ABP_SeedChoice_UpgradeSeed_C : ABP_SeedChoice_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PointLight UPointLightComponent
---@field Niagara UNiagaraComponent
---@field Timeline_OpacityScale_5C6614F848D0D104C1FFE5B0DBCB6925 float
---@field Timeline__Direction_5C6614F848D0D104C1FFE5B0DBCB6925 ETimelineDirection::Type
---@field Timeline UTimelineComponent
local ABP_SeedChoice_UpgradeSeed_C = {}

function ABP_SeedChoice_UpgradeSeed_C:Timeline__FinishedFunc() end
function ABP_SeedChoice_UpgradeSeed_C:Timeline__UpdateFunc() end
function ABP_SeedChoice_UpgradeSeed_C:OnSelected_LocalVisuals() end
---@param EntryPoint int32
function ABP_SeedChoice_UpgradeSeed_C:ExecuteUbergraph_BP_SeedChoice_UpgradeSeed(EntryPoint) end


