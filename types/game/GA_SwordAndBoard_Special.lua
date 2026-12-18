---@meta

---@class UGA_SwordAndBoard_Special_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field WaitBlockedEvent UNG_WaitForGameplayEvent
---@field Charge int32
---@field WaitWeaponHitEvent UNG_WaitForGameplayEvent
---@field AOEScale double
---@field TraceOrigin FVector
---@field TraceDirection FVector
---@field WeaponHitActors TArray<AActor>
---@field ActorHits TArray<FHitResult>
local UGA_SwordAndBoard_Special_C = {}

---@param GameplayEventData FGameplayEventData
function UGA_SwordAndBoard_Special_C:AddWeaponHits(GameplayEventData) end
---@param ChargeAdd int32
function UGA_SwordAndBoard_Special_C:AddCharge(ChargeAdd) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Special_C:EventReceived_827024D646AEE31F34F1CDBF39E67C93(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Special_C:OnCancelled_827024D646AEE31F34F1CDBF39E67C93(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Special_C:OnInterrupted_827024D646AEE31F34F1CDBF39E67C93(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Special_C:OnBlendOut_827024D646AEE31F34F1CDBF39E67C93(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_SwordAndBoard_Special_C:OnCompleted_827024D646AEE31F34F1CDBF39E67C93(EventTag, EventData) end
---@param bWasCancelled boolean
function UGA_SwordAndBoard_Special_C:K2_OnEndAbility(bWasCancelled) end
function UGA_SwordAndBoard_Special_C:K2_ActivateAbility() end
function UGA_SwordAndBoard_Special_C:K2_OnAbilityRemoved() end
---@param EntryPoint int32
function UGA_SwordAndBoard_Special_C:ExecuteUbergraph_GA_SwordAndBoard_Special(EntryPoint) end


