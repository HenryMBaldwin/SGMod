---@meta

---@class UGA_Player_InteractPassive_C : UNG_GameplayAbility
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TraceTask UNG_WaitForInteractableTarget
---@field TracedDataHandle FGameplayAbilityTargetDataHandle
---@field WaitInputReleaseTask UAbilityTask_WaitInputRelease
---@field WaitBlockingTagRemovalTask UAbilityTask_WaitGameplayTagRemoved
---@field WaitInputTask UNG_AbilityTask_WaitInputAction
---@field WaitInputStartedTask UNG_AbilityTask_WaitInputAction
---@field Duration float
---@field PlayerState ANG_PlayerState
---@field WaitInteracting UAbilityTask_WaitGameplayTagCountChanged
---@field IsInteracting boolean
---@field WaitBlockingTagsRemoval UAbilityTask_WaitGameplayTagQuery
---@field WaitRefreshEvent UAbilityTask_WaitGameplayEvent
local UGA_Player_InteractPassive_C = {}

function UGA_Player_InteractPassive_C:K2_OnAbilityAdded() end
---@param Data FGameplayAbilityTargetDataHandle
function UGA_Player_InteractPassive_C:LostInteractableTarget_96231F364861E238645740B6421AFE58(Data) end
---@param Data FGameplayAbilityTargetDataHandle
function UGA_Player_InteractPassive_C:FoundNewInteractableTarget_96231F364861E238645740B6421AFE58(Data) end
function UGA_Player_InteractPassive_C:OnTrigger_2FB1F41144F16C9F41B1BA9278B976C7() end
---@param TagCount int32
function UGA_Player_InteractPassive_C:TagCountChanged_3FF2E81E45EE5742EC7059B524364F73(TagCount) end
function UGA_Player_InteractPassive_C:Triggered_624FD9A549C2FE04F9BF7DB2B53E6F59() end
---@param Payload FGameplayEventData
function UGA_Player_InteractPassive_C:EventReceived_C4E44378488A3994F469E8B685391C06(Payload) end
function UGA_Player_InteractPassive_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Player_InteractPassive_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Player_InteractPassive_C:WaitForConfirmation() end
---@param EntryPoint int32
function UGA_Player_InteractPassive_C:ExecuteUbergraph_GA_Player_InteractPassive(EntryPoint) end


