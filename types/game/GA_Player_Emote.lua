---@meta

---@class UGA_Player_Emote_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TauntMap TMap<FGameplayTag, UAnimMontage>
---@field Montage UAnimMontage
local UGA_Player_Emote_C = {}

function UGA_Player_Emote_C:OnCancelled_820667F74120431985CB1383B36B4B35() end
function UGA_Player_Emote_C:OnInterrupted_820667F74120431985CB1383B36B4B35() end
function UGA_Player_Emote_C:OnBlendOut_820667F74120431985CB1383B36B4B35() end
function UGA_Player_Emote_C:OnBlendedIn_820667F74120431985CB1383B36B4B35() end
function UGA_Player_Emote_C:OnCompleted_820667F74120431985CB1383B36B4B35() end
---@param EventData FGameplayEventData
function UGA_Player_Emote_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Player_Emote_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Player_Emote_C:ExecuteUbergraph_GA_Player_Emote(EntryPoint) end


