---@meta

---@class UGA_SuperSprint_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpeedEffect TSubclassOf<UGameplayEffect>
---@field WaitForActiveTag UAbilityAsync_WaitGameplayTagAdded
---@field WaitInputReleaseTask UAbilityTask_WaitInputRelease
---@field WaitSprintStatusTask UAbilityTask_WaitDelay
---@field TickTimer FTimerHandle
---@field SprintOutOfCombat FActiveGameplayEffectHandle
---@field EnergyBlockEffect FActiveGameplayEffectHandle
local UGA_SuperSprint_C = {}

function UGA_SuperSprint_C:HasRequiredVelocity() end
---@param ActorInfo FGameplayAbilityActorInfo
---@param Handle FGameplayAbilitySpecHandle
---@param RelevantTags FGameplayTagContainer
function UGA_SuperSprint_C:K2_CanActivateAbility(ActorInfo, Handle, RelevantTags) end
function UGA_SuperSprint_C:Added_547D13FC48DF3576F26EE48AC83F7100() end
function UGA_SuperSprint_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_SuperSprint_C:K2_OnEndAbility(bWasCancelled) end
function UGA_SuperSprint_C:CheckVelocity() end
---@param EntryPoint int32
function UGA_SuperSprint_C:ExecuteUbergraph_GA_SuperSprint(EntryPoint) end


