---@meta

---@class UGA_Sprint_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field InCombatSpeedEffect TSubclassOf<UGameplayEffect>
---@field OutOfCombatSpeedEffect TSubclassOf<UGameplayEffect>
---@field WaitForActiveTag UAbilityAsync_WaitGameplayTagAdded
---@field WaitInputReleaseTask UAbilityTask_WaitInputRelease
---@field WaitSprintStatusTask UAbilityTask_WaitDelay
---@field TickTimer FTimerHandle
---@field SprintInCombat FActiveGameplayEffectHandle
---@field SprintOutOfCombat FActiveGameplayEffectHandle
local UGA_Sprint_C = {}

function UGA_Sprint_C:HasRequiredVelocity() end
---@param ActorInfo FGameplayAbilityActorInfo
---@param Handle FGameplayAbilitySpecHandle
---@param RelevantTags FGameplayTagContainer
function UGA_Sprint_C:K2_CanActivateAbility(ActorInfo, Handle, RelevantTags) end
function UGA_Sprint_C:Added_4FB1E6014FF8450C08C20CAF339CFED8() end
---@param TimeHeld float
function UGA_Sprint_C:OnRelease_C81D1DEF4562A3A646AC208C776FA8BF(TimeHeld) end
---@param bWasCancelled boolean
function UGA_Sprint_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Sprint_C:K2_ActivateAbility() end
function UGA_Sprint_C:CheckVelocity() end
---@param EntryPoint int32
function UGA_Sprint_C:ExecuteUbergraph_GA_Sprint(EntryPoint) end


