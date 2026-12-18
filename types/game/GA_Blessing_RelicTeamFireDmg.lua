---@meta

---@class UGA_Blessing_RelicTeamFireDmg_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FriedliesArray TArray<AActor>
---@field DelayTask UGameplayTask_WaitDelay
local UGA_Blessing_RelicTeamFireDmg_C = {}

function UGA_Blessing_RelicTeamFireDmg_C:OnFinish_CA363C1A41608590905A2690907978A5() end
---@param bWasCancelled boolean
function UGA_Blessing_RelicTeamFireDmg_C:K2_OnEndAbility(bWasCancelled) end
---@param EventData FGameplayEventData
function UGA_Blessing_RelicTeamFireDmg_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_RelicTeamFireDmg_C:ExecuteUbergraph_GA_Blessing_RelicTeamFireDmg(EntryPoint) end


