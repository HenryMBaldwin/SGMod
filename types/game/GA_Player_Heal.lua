---@meta

---@class UGA_Player_Heal_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HealRadius double
---@field HealMagnitude double
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field HealAmount double
---@field HealDuration double
---@field MovementSlow FActiveGameplayEffectHandle
---@field TargetsArray TArray<AActor>
local UGA_Player_Heal_C = {}

---@param Duration double
---@param DoesNotHaveReknitting boolean
function UGA_Player_Heal_C:GetReknittingMushroomDuration(Duration, DoesNotHaveReknitting) end
---@param HealingScalar double
---@param DoesNotHaveReknitting boolean
function UGA_Player_Heal_C:GetReknittingMushroomHealingScalar(HealingScalar, DoesNotHaveReknitting) end
---@param Avatar ANG_Character
---@param TargetsArray TArray<AActor>
---@param Success boolean
function UGA_Player_Heal_C:GetTeamHealTargets(Avatar, TargetsArray, Success) end
---@param Avatar ANG_Character
function UGA_Player_Heal_C:SetHealMagnitude(Avatar) end
function UGA_Player_Heal_C:SetDuration() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Heal_C:EventReceived_856A1AF04923582B3B11A7BCAA617364(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Heal_C:OnCancelled_856A1AF04923582B3B11A7BCAA617364(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Heal_C:OnInterrupted_856A1AF04923582B3B11A7BCAA617364(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Heal_C:OnBlendOut_856A1AF04923582B3B11A7BCAA617364(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Heal_C:OnCompleted_856A1AF04923582B3B11A7BCAA617364(EventTag, EventData) end
function UGA_Player_Heal_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Player_Heal_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Player_Heal_C:ExecuteUbergraph_GA_Player_Heal(EntryPoint) end


