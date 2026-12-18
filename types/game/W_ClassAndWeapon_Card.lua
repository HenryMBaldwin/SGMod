---@meta

---@class UW_ClassAndWeapon_Card_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field UnavailableText UCommonRichTextBlock
---@field UnavailableOverlay UOverlay
---@field RightTitleRibbon UImage
---@field RightBackgroundRibbons UCanvasPanel
---@field PassiveBox USizeBox
---@field LeftTitleRibbon UImage
---@field LeftBackgroundRibbons UCanvasPanel
---@field Image_94 UImage
---@field Image UCommonLazyImage
---@field ClassText UCommonTextBlock
---@field ClassPassive UCommonRichTextBlock
---@field Item UNG_ItemAsset
---@field PlayerState ANG_PlayerState
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field WeaponCard TSoftObjectPtr<UTexture2D>
---@field ShowRibbons boolean
---@field Unlocked boolean
---@field Primary FText
---@field Secondary FText
---@field Special FText
---@field WeaponPassiveText FText
---@field PlaceholderDots FText
---@field PlaceholderPrimary FText
---@field PlaceholderSecondary FText
---@field PlaceholderSpecial FText
local UW_ClassAndWeapon_Card_C = {}

function UW_ClassAndWeapon_Card_C:UpdateUnvailableOverlay() end
---@param PlayerState ANG_PlayerState
function UW_ClassAndWeapon_Card_C:OnPlayerStateReady_9247B0B449BD87F76828819AD4C692AF(PlayerState) end
---@param Player APlayerController
function UW_ClassAndWeapon_Card_C:TrySetItem(Player) end
function UW_ClassAndWeapon_Card_C:Construct() end
---@param LeftAligned boolean
function UW_ClassAndWeapon_Card_C:UpdateAlignment(LeftAligned) end
---@param IsDesignTime boolean
function UW_ClassAndWeapon_Card_C:PreConstruct(IsDesignTime) end
---@param Item UNG_ItemAsset
function UW_ClassAndWeapon_Card_C:Init(Item) end
function UW_ClassAndWeapon_Card_C:OnInitialized() end
---@param EntryPoint int32
function UW_ClassAndWeapon_Card_C:ExecuteUbergraph_W_ClassAndWeapon_Card(EntryPoint) end


