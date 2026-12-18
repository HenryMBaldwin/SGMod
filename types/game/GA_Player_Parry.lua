---@meta

---@class UGA_Player_Parry_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WaitInputReleaseTask UAbilityTask_WaitInputRelease
---@field Montage UAnimMontage
---@field BlockEffectHandle FActiveGameplayEffectHandle
---@field WaitGameplayEvent UAbilityTask_WaitGameplayEvent
---@field InBlock boolean
local UGA_Player_Parry_C = {}

---@param GameplayEventData FGameplayEventData
---@param Avatar ANG_Character
---@param Success boolean
function UGA_Player_Parry_C:WasHitBlocked(GameplayEventData, Avatar, Success) end
---@param Payload FGameplayEventData
function UGA_Player_Parry_C:EventReceived_3EC2602A40EBD880431229879E99E427(Payload) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Parry_C:EventReceived_C4780D0840F7A100C48F1494945B8F7D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Parry_C:OnCancelled_C4780D0840F7A100C48F1494945B8F7D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Parry_C:OnInterrupted_C4780D0840F7A100C48F1494945B8F7D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Parry_C:OnBlendOut_C4780D0840F7A100C48F1494945B8F7D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Parry_C:OnCompleted_C4780D0840F7A100C48F1494945B8F7D(EventTag, EventData) end
function UGA_Player_Parry_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Player_Parry_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Player_Parry_C:ExecuteUbergraph_GA_Player_Parry(EntryPoint) end


