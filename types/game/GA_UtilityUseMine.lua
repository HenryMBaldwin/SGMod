---@meta

---@class UGA_UtilityUseMine_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EQSTask UNG_AbilityTask_RunEQSQuery
---@field SpawnLocation FVector
local UGA_UtilityUseMine_C = {}

function UGA_UtilityUseMine_C:GetFaithScaling() end
---@param Array TArray<AActor>
function UGA_UtilityUseMine_C:DetonateMine(Array) end
---@param Locations TArray<FVector>
---@param Actors TArray<AActor>
function UGA_UtilityUseMine_C:OnQueryCompleted_D8B32A1D49418A5B3ACC318FC6E181BB(Locations, Actors) end
---@param bWasCancelled boolean
function UGA_UtilityUseMine_C:K2_OnEndAbility(bWasCancelled) end
---@param EventData FGameplayEventData
function UGA_UtilityUseMine_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_UtilityUseMine_C:ExecuteUbergraph_GA_UtilityUseMine(EntryPoint) end


