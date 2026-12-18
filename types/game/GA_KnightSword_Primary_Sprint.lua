---@meta

---@class UGA_KnightSword_Primary_Sprint_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
local UGA_KnightSword_Primary_Sprint_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Primary_Sprint_C:EventReceived_93736587489EA58FDEF676A5DD7F3D91(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Primary_Sprint_C:OnCancelled_93736587489EA58FDEF676A5DD7F3D91(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Primary_Sprint_C:OnInterrupted_93736587489EA58FDEF676A5DD7F3D91(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Primary_Sprint_C:OnBlendOut_93736587489EA58FDEF676A5DD7F3D91(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Primary_Sprint_C:OnCompleted_93736587489EA58FDEF676A5DD7F3D91(EventTag, EventData) end
function UGA_KnightSword_Primary_Sprint_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_KnightSword_Primary_Sprint_C:ExecuteUbergraph_GA_KnightSword_Primary_Sprint(EntryPoint) end


