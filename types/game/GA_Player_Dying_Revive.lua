---@meta

---@class UGA_Player_Dying_Revive_C : UNG_GameplayAbility
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ReviveDuration float
local UGA_Player_Dying_Revive_C = {}

---@param ActorInfo FGameplayAbilityActorInfo
---@param Handle FGameplayAbilitySpecHandle
---@param RelevantTags FGameplayTagContainer
function UGA_Player_Dying_Revive_C:K2_CanActivateAbility(ActorInfo, Handle, RelevantTags) end
---@param TimeHeld float
function UGA_Player_Dying_Revive_C:OnRelease_F18B0D034FEF713FB7698D9E080114C6(TimeHeld) end
function UGA_Player_Dying_Revive_C:OnFinish_0C53B7C3487CC134DDA419847980A64F() end
---@param TagCount int32
function UGA_Player_Dying_Revive_C:TagCountChanged_034A71B542FAB1E692FDA996531226DC(TagCount) end
function UGA_Player_Dying_Revive_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Player_Dying_Revive_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Player_Dying_Revive_C:K2_OnAbilityAdded() end
function UGA_Player_Dying_Revive_C:K2_OnAbilityRemoved() end
---@param EntryPoint int32
function UGA_Player_Dying_Revive_C:ExecuteUbergraph_GA_Player_Dying_Revive(EntryPoint) end


