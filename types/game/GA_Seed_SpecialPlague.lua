---@meta

---@class UGA_Seed_SpecialPlague_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BouncesMax int32
---@field CurrentBounces int32
---@field Radius float
---@field Epicenter AActor
---@field TargetArray TArray<AActor>
---@field Target AActor
---@field WaitTask UAbilityTask_WaitDelay
---@field IntervalDelayTask UAbilityTask_WaitDelay
local UGA_Seed_SpecialPlague_C = {}

function UGA_Seed_SpecialPlague_C:PruneTargetArray() end
function UGA_Seed_SpecialPlague_C:OnFinish_A86B1E0046BD722A8412D68BB0BA0B71() end
function UGA_Seed_SpecialPlague_C:OnFinish_61FAD26A41CE9158804822A442CFE396() end
---@param EventData FGameplayEventData
function UGA_Seed_SpecialPlague_C:K2_ActivateAbilityFromEvent(EventData) end
---@param Epicenter AActor
function UGA_Seed_SpecialPlague_C:SpreadPlague(Epicenter) end
---@param bWasCancelled boolean
function UGA_Seed_SpecialPlague_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Seed_SpecialPlague_C:ExecuteUbergraph_GA_Seed_SpecialPlague(EntryPoint) end


