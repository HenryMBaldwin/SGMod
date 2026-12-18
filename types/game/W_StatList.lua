---@meta

---@class UW_StatList_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Toughness UW_StatListItem_C
---@field Strength UW_StatListItem_C
---@field Stamina UW_StatListItem_C
---@field LevelUpText UTextBlock
---@field LevelUpBox USizeBox
---@field Intelligence UW_StatListItem_C
---@field Image_64 UImage
---@field Image UImage
---@field Faith UW_StatListItem_C
---@field Dexterity UW_StatListItem_C
---@field UsePlayerAttributes boolean
---@field ShowLevelUp boolean
---@field HideZeroStats boolean
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field PlayerState ANG_PlayerState
---@field AttributeComponent UNG_PlayerAttributeComponent
local UW_StatList_C = {}

---@param MyGeometry FGeometry
---@param InFocusEvent FFocusEvent
function UW_StatList_C:OnFocusReceived(MyGeometry, InFocusEvent) end
---@param Class UNG_ClassAsset
---@param Weapon UNG_TreeItemAsset
---@param AlwaysSign boolean
function UW_StatList_C:SetClassAndWeaponStats(Class, Weapon, AlwaysSign) end
---@param Stats FNG_PlayerStats
---@param AlwaysSign boolean
function UW_StatList_C:UpdateStats(Stats, AlwaysSign) end
---@param PlayerState ANG_PlayerState
function UW_StatList_C:OnPlayerStateReady_2523BBFA442F7B731B5993BCCD1B6199(PlayerState) end
---@param IsDesignTime boolean
function UW_StatList_C:PreConstruct(IsDesignTime) end
function UW_StatList_C:Construct() end
function UW_StatList_C:Destruct() end
---@param OldLevelUps int32
---@param NewLevelUps int32
function UW_StatList_C:LevelUpsChanged_Event(OldLevelUps, NewLevelUps) end
---@param AttributeComponent UNG_PlayerAttributeComponent
---@param Stats FNG_PlayerStats
function UW_StatList_C:OnStatsChanged_Event(AttributeComponent, Stats) end
---@param EntryPoint int32
function UW_StatList_C:ExecuteUbergraph_W_StatList(EntryPoint) end


