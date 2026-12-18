---@meta

---@class AGC_PowerCharge_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ASC UNG_AbilitySystemComponent
---@field NiagaraSystem UFXSystemComponent
---@field DelayTask UGameplayTask_WaitDelay
local AGC_PowerCharge_C = {}

function AGC_PowerCharge_C:OnFinish_FECD627C4178A16FBA464CB6157BB5C0() end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_PowerCharge_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_PowerCharge_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_PowerCharge_C:ExecuteUbergraph_GC_PowerCharge(EntryPoint) end


