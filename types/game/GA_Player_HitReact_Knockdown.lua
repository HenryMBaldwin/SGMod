---@meta

---@class UGA_Player_HitReact_Knockdown_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FalldownMontage UAnimMontage
---@field HitLocation FVector
---@field FromInfront boolean
---@field FullFatigueReceived float
---@field ActorYawRotation float
local UGA_Player_HitReact_Knockdown_C = {}

function UGA_Player_HitReact_Knockdown_C:OnCancelled_286793BB4DA65CE45873B2AFD5B991E8() end
function UGA_Player_HitReact_Knockdown_C:OnInterrupted_286793BB4DA65CE45873B2AFD5B991E8() end
function UGA_Player_HitReact_Knockdown_C:OnBlendOut_286793BB4DA65CE45873B2AFD5B991E8() end
function UGA_Player_HitReact_Knockdown_C:OnBlendedIn_286793BB4DA65CE45873B2AFD5B991E8() end
function UGA_Player_HitReact_Knockdown_C:OnCompleted_286793BB4DA65CE45873B2AFD5B991E8() end
---@param EventData FGameplayEventData
function UGA_Player_HitReact_Knockdown_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Player_HitReact_Knockdown_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Player_HitReact_Knockdown_C:ExecuteUbergraph_GA_Player_HitReact_Knockdown(EntryPoint) end


