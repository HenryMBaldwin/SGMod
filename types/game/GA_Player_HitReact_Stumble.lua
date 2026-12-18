---@meta

---@class UGA_Player_HitReact_Stumble_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HitLocation FVector
---@field StunImmunityDuration float
---@field Direction ENG_CardinalDirection
---@field HitReactMontage UAnimMontage
local UGA_Player_HitReact_Stumble_C = {}

function UGA_Player_HitReact_Stumble_C:OnCancelled_B3C0B414427C1165D04D2685EDE81D26() end
function UGA_Player_HitReact_Stumble_C:OnInterrupted_B3C0B414427C1165D04D2685EDE81D26() end
function UGA_Player_HitReact_Stumble_C:OnBlendOut_B3C0B414427C1165D04D2685EDE81D26() end
function UGA_Player_HitReact_Stumble_C:OnBlendedIn_B3C0B414427C1165D04D2685EDE81D26() end
function UGA_Player_HitReact_Stumble_C:OnCompleted_B3C0B414427C1165D04D2685EDE81D26() end
---@param EventData FGameplayEventData
function UGA_Player_HitReact_Stumble_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Player_HitReact_Stumble_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Player_HitReact_Stumble_C:ExecuteUbergraph_GA_Player_HitReact_Stumble(EntryPoint) end


