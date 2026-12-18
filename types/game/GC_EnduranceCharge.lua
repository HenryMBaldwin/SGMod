---@meta

---@class AGC_EnduranceCharge_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ASC UNG_AbilitySystemComponent
---@field NiagaraSystem UFXSystemComponent
---@field DelayTask UGameplayTask_WaitDelay
local AGC_EnduranceCharge_C = {}

function AGC_EnduranceCharge_C:OnFinish_0D0FF68F4CBB2C06840AD182E44A0D98() end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_EnduranceCharge_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_EnduranceCharge_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_EnduranceCharge_C:ExecuteUbergraph_GC_EnduranceCharge(EntryPoint) end


