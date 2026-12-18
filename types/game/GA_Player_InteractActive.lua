---@meta

---@class UGA_Player_InteractActive_C : UNG_GameplayAbility
---@field UberGraphFrame FPointerToUberGraphFrame
---@field InteractableTarget FGameplayAbilityTargetDataHandle
---@field InteractionDuration float
---@field WaitInputReleaseTask UAbilityTask_WaitInputRelease
---@field CompInteractedWith UPrimitiveComponent
---@field ActorInteractedWith AActor
---@field PreInteractSyncTask UAbilityTask_NetworkSyncPoint
---@field WaitDelayTask UAbilityTask_WaitDelay
---@field PostInteractSyncTask UAbilityTask_NetworkSyncPoint
---@field GEInteractHandle FActiveGameplayEffectHandle
---@field bIsInteracting boolean
---@field PlayerState ANG_PlayerState
---@field ContextHandle FGameplayEffectContextHandle
---@field ActiveTagTask UAbilityTask_WaitGameplayTagAdded
---@field CancelTagQuery FGameplayTagQuery
---@field CancelTagTask UAbilityTask_WaitGameplayTagQuery
local UGA_Player_InteractActive_C = {}

---@param TimeHeld float
function UGA_Player_InteractActive_C:OnRelease_B832C9324538C02807B9F0BAB230CC76(TimeHeld) end
function UGA_Player_InteractActive_C:OnSync_F7A3366749E5AC75228204B78660D064() end
function UGA_Player_InteractActive_C:OnFinish_6CB06E7043A1C3E8A0D0A79048994902() end
function UGA_Player_InteractActive_C:OnSync_540033D749601365D99D7BB862C7239A() end
function UGA_Player_InteractActive_C:OnCancelled_1980542245D071A206173197A73B3FA2() end
function UGA_Player_InteractActive_C:OnInterrupted_1980542245D071A206173197A73B3FA2() end
function UGA_Player_InteractActive_C:OnBlendOut_1980542245D071A206173197A73B3FA2() end
function UGA_Player_InteractActive_C:OnBlendedIn_1980542245D071A206173197A73B3FA2() end
function UGA_Player_InteractActive_C:OnCompleted_1980542245D071A206173197A73B3FA2() end
function UGA_Player_InteractActive_C:Triggered_926DDA3241C02617285A058AB6E00840() end
---@param bWasCancelled boolean
function UGA_Player_InteractActive_C:K2_OnEndAbility(bWasCancelled) end
---@param EventData FGameplayEventData
function UGA_Player_InteractActive_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Player_InteractActive_C:ExecuteUbergraph_GA_Player_InteractActive(EntryPoint) end


