---@meta

---@class UGA_Enemy_Hitreact_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EnemyRef ANG_NonPlayable_Character
---@field ShouldGainFocused boolean
---@field HitEventData UNG_AbilityHitEventData
---@field GlowAmount float
---@field HitLocation FVector
---@field StunDuration float
---@field HitReactStackDuration float
---@field AppliedFatigueArmor boolean
---@field AreaDamageTags FGameplayTagContainer
---@field Awareness_ExtraFatigueArmor boolean
---@field TriggeredByFalling boolean
---@field PreviousRootMotionMode ERootMotionMode::Type
local UGA_Enemy_Hitreact_C = {}

---@param ActorInfo FGameplayAbilityActorInfo
---@param Payload FGameplayEventData
function UGA_Enemy_Hitreact_C:K2_ShouldAbilityRespondToEvent(ActorInfo, Payload) end
---@param GameplayEventData FGameplayEventData
function UGA_Enemy_Hitreact_C:SetHitLocation(GameplayEventData) end
function UGA_Enemy_Hitreact_C:ApplyFatigueArmor() end
function UGA_Enemy_Hitreact_C:HandleHitReactStacks() end
function UGA_Enemy_Hitreact_C:OnCancelled_BFA7BC86486FB4FE29EA60805D46C92C() end
function UGA_Enemy_Hitreact_C:OnInterrupted_BFA7BC86486FB4FE29EA60805D46C92C() end
function UGA_Enemy_Hitreact_C:OnBlendOut_BFA7BC86486FB4FE29EA60805D46C92C() end
function UGA_Enemy_Hitreact_C:OnBlendedIn_BFA7BC86486FB4FE29EA60805D46C92C() end
function UGA_Enemy_Hitreact_C:OnCompleted_BFA7BC86486FB4FE29EA60805D46C92C() end
---@param EventData FGameplayEventData
function UGA_Enemy_Hitreact_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Enemy_Hitreact_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Enemy_Hitreact_C:ExecuteUbergraph_GA_Enemy_Hitreact(EntryPoint) end


