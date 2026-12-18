---@meta

---@class UGA_Utility_BurningGround_Passive_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier float
---@field BaseFatigueDamageMultiplier double
---@field BaseDamageMultiplierPerLevel float
---@field Duration double
---@field SpawnAndTickInterval float
---@field TimeElapsed double
---@field WaitTask UGameplayTask_WaitDelay
---@field Targets TArray<AActor>
---@field Instigator ANG_Character
---@field BurningGroundActors TArray<AUtility_BurningGround_Actor_C>
---@field GroundDuration double
---@field GroundRadius double
local UGA_Utility_BurningGround_Passive_C = {}

function UGA_Utility_BurningGround_Passive_C:GetAoeRadius() end
function UGA_Utility_BurningGround_Passive_C:OnFinish_28B1178246EC805BB458FA8B91E0BD85() end
function UGA_Utility_BurningGround_Passive_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_BurningGround_Passive_C:K2_OnEndAbility(bWasCancelled) end
---@param Character AActor
function UGA_Utility_BurningGround_Passive_C:RegisterTarget(Character) end
---@param EntryPoint int32
function UGA_Utility_BurningGround_Passive_C:ExecuteUbergraph_GA_Utility_BurningGround_Passive(EntryPoint) end


