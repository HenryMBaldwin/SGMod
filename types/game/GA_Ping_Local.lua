---@meta

---@class UGA_Ping_Local_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TargetTask UNG_AbilityTask_WaitTargetData
---@field MaxPingRange float
local UGA_Ping_Local_C = {}

---@param TimeHeld float
function UGA_Ping_Local_C:OnRelease_E78F2CC24FC7FC922E0B1A89D5C7FEF6(TimeHeld) end
---@param Data FGameplayAbilityTargetDataHandle
function UGA_Ping_Local_C:Cancelled_683AE77548FAD55C392147BDDB0C015F(Data) end
---@param Data FGameplayAbilityTargetDataHandle
function UGA_Ping_Local_C:ValidData_683AE77548FAD55C392147BDDB0C015F(Data) end
function UGA_Ping_Local_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Ping_Local_C:ExecuteUbergraph_GA_Ping_Local(EntryPoint) end


