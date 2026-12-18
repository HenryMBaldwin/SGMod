---@meta

---@class UGA_FireFister_Special_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Async Task'] UNG_PlayMontageAndWaitForEvent
---@field ConeHalfAngle float
---@field ConeLength float
---@field BlastDuration float
---@field MaxDamageMult double
---@field AoeDirection FVector
---@field Upgrade_DamageCone boolean
---@field ['Out Hits'] TArray<FHitResult>
---@field Montage UAnimMontage
---@field Upgrade_IntScaling boolean
---@field IntDamage double
---@field HasTriggeredAoe boolean
---@field ChannelEnergyCost float
---@field ChannelCount int32
---@field InputReleaseTask UAbilityTask_WaitInputRelease
---@field HasTriggered boolean
---@field DangerZoneRadius float
---@field RentedCollider ANG_PooledFieldSystemActor
local UGA_FireFister_Special_C = {}

function UGA_FireFister_Special_C:SetConeAngleAndDamage() end
---@param Avatar ANG_Character
function UGA_FireFister_Special_C:GetDirection(Avatar) end
function UGA_FireFister_Special_C:GetDebuffLevel() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Special_C:EventReceived_66AF719B44145C399463BABC99CD563F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Special_C:OnCancelled_66AF719B44145C399463BABC99CD563F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Special_C:OnInterrupted_66AF719B44145C399463BABC99CD563F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Special_C:OnBlendOut_66AF719B44145C399463BABC99CD563F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Special_C:OnCompleted_66AF719B44145C399463BABC99CD563F(EventTag, EventData) end
---@param TimeHeld float
function UGA_FireFister_Special_C:OnRelease_BC4AC0D149267E3DD669A9A580821E35(TimeHeld) end
function UGA_FireFister_Special_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_FireFister_Special_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_FireFister_Special_C:ExecuteUbergraph_GA_FireFister_Special(EntryPoint) end


