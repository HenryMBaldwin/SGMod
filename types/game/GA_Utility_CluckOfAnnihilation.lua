---@meta

---@class UGA_Utility_CluckOfAnnihilation_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ActorClass TSoftClassPtr<ANG_NonPlayable_Character>
local UGA_Utility_CluckOfAnnihilation_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_CluckOfAnnihilation_C:EventReceived_7B80F95F4C74B4A122E7B9A075425C10(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_CluckOfAnnihilation_C:OnCancelled_7B80F95F4C74B4A122E7B9A075425C10(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_CluckOfAnnihilation_C:OnInterrupted_7B80F95F4C74B4A122E7B9A075425C10(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_CluckOfAnnihilation_C:OnBlendOut_7B80F95F4C74B4A122E7B9A075425C10(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_CluckOfAnnihilation_C:OnCompleted_7B80F95F4C74B4A122E7B9A075425C10(EventTag, EventData) end
---@param Loaded UClass
function UGA_Utility_CluckOfAnnihilation_C:OnLoaded_CB627F55408C3F77DE3C1A86C2B093A0(Loaded) end
function UGA_Utility_CluckOfAnnihilation_C:K2_ActivateAbility() end
function UGA_Utility_CluckOfAnnihilation_C:OnAvatarSet() end
---@param EntryPoint int32
function UGA_Utility_CluckOfAnnihilation_C:ExecuteUbergraph_GA_Utility_CluckOfAnnihilation(EntryPoint) end


