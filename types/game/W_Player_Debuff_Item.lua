---@meta

---@class UW_Player_Debuff_Item_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TimerBar UProgressBar
---@field DebuffIcon_1 UCommonLazyImage
---@field DebuffIcon UCommonLazyImage
---@field Border UImage
---@field BG UImage
---@field TimeLeft double
---@field MaxTimeLeft double
---@field EffectsWithTagsToTrack FGameplayTagContainer
---@field Icon TSoftObjectPtr<UTexture2D>
---@field DamageType FGameplayTag
---@field WaitAction UNG_AbilityTask_WaitActiveGameplayEffectAdded
---@field InitTimerHandle FTimerHandle
---@field ActiveHandle FActiveGameplayEffectHandle
---@field IsHidden boolean
---@field InitPlayerStateAction UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field PlayerState ANG_PlayerState
local UW_Player_Debuff_Item_C = {}

---@param ASC UAbilitySystemComponent
---@param ActiveHandle FActiveGameplayEffectHandle
---@param MaxTimeRemaining double
function UW_Player_Debuff_Item_C:GetTimeLeft(ASC, ActiveHandle, MaxTimeRemaining) end
---@param Source AActor
---@param SpecHandle FGameplayEffectSpecHandle
---@param ActiveHandle FActiveGameplayEffectHandle
function UW_Player_Debuff_Item_C:OnAdded_604A8B14429933D5129A1B877FAB434C(Source, SpecHandle, ActiveHandle) end
---@param PlayerState ANG_PlayerState
function UW_Player_Debuff_Item_C:OnPlayerStateReady_D0AF5A76485445EBD09DF094DED5B505(PlayerState) end
function UW_Player_Debuff_Item_C:Construct() end
function UW_Player_Debuff_Item_C:Destruct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_Player_Debuff_Item_C:Tick(MyGeometry, InDeltaTime) end
---@param IsDesignTime boolean
function UW_Player_Debuff_Item_C:PreConstruct(IsDesignTime) end
function UW_Player_Debuff_Item_C:UpdateTimings() end
---@param EntryPoint int32
function UW_Player_Debuff_Item_C:ExecuteUbergraph_W_Player_Debuff_Item(EntryPoint) end


