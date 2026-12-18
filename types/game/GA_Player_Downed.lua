---@meta

---@class UGA_Player_Downed_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PlayerMesh USkeletalMeshComponent
---@field DownedDuration float
---@field DownedEffect FActiveGameplayEffectHandle
---@field AutoReviveDelay double
---@field DownedGameplayCueTag FGameplayTag
local UGA_Player_Downed_C = {}

---@param Out boolean
function UGA_Player_Downed_C:AnyAlivePlayers(Out) end
function UGA_Player_Downed_C:TryInitDownedUI() end
---@param Payload FGameplayEventData
function UGA_Player_Downed_C:EventReceived_440D7441475A5AF5582E50824F5F403F(Payload) end
---@param Payload FGameplayEventData
function UGA_Player_Downed_C:EventReceived_7D7600F1467984E32328A2BAA7CDCA6A(Payload) end
---@param EventData FGameplayEventData
function UGA_Player_Downed_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Player_Downed_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Player_Downed_C:OnSelfRevive() end
---@param EntryPoint int32
function UGA_Player_Downed_C:ExecuteUbergraph_GA_Player_Downed(EntryPoint) end


