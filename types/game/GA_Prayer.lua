---@meta

---@class UGA_Prayer_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PrayerTag FGameplayTag
---@field UserWidget UW_BlessingChoice_C
---@field Array TArray<FNG_ShopItem>
---@field Montage UAnimMontage
---@field EventData FGameplayEventData
---@field AvailableBlessings FNG_AvailableBlessings
local UGA_Prayer_C = {}

function UGA_Prayer_C:EndAnimSections() end
function UGA_Prayer_C:ResetAnimSections() end
function UGA_Prayer_C:OnCancelled_AD8DE96943F724EE1C79C881C90248F7() end
function UGA_Prayer_C:OnInterrupted_AD8DE96943F724EE1C79C881C90248F7() end
function UGA_Prayer_C:OnBlendOut_AD8DE96943F724EE1C79C881C90248F7() end
function UGA_Prayer_C:OnBlendedIn_AD8DE96943F724EE1C79C881C90248F7() end
function UGA_Prayer_C:OnCompleted_AD8DE96943F724EE1C79C881C90248F7() end
---@param UserWidget UCommonActivatableWidget
function UGA_Prayer_C:AfterPush_C45573EE4E773C83280F6AA9FBBF5D63(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function UGA_Prayer_C:BeforePush_C45573EE4E773C83280F6AA9FBBF5D63(UserWidget) end
---@param Loaded TArray<UObject>
function UGA_Prayer_C:Completed_9017AD894AB8E1685104F0B820B32CB8(Loaded) end
---@param Loaded TArray<UObject>
function UGA_Prayer_C:Completed_EA48A94F4A0DC302DB0BCE85C7091725(Loaded) end
---@param EventData FGameplayEventData
function UGA_Prayer_C:K2_ActivateAbilityFromEvent(EventData) end
---@param Index int32
---@param Controller AController
function UGA_Prayer_C:OnSelected(Index, Controller) end
---@param bWasCancelled boolean
function UGA_Prayer_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Prayer_C:BP_OnWidgetDeactivated_Event() end
---@param EntryPoint int32
function UGA_Prayer_C:ExecuteUbergraph_GA_Prayer(EntryPoint) end


