---@meta

---@class UW_HUD_Layout_C : UNG_HUDLayout
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_Summon_List UW_Summon_List_C
---@field W_ScreenMessage UW_ScreenMessage_C
---@field W_RewardList UW_RewardList_C
---@field W_Player_Location UW_Player_Location_C
---@field W_Player_Debuffs UW_Player_Debuffs_C
---@field W_Player_BloodBar UW_Player_BloodBar_C
---@field W_LevelUpIndicator UW_LevelUpIndicator_C
---@field W_InteractPopup UW_InteractPopup_C
---@field W_HealthBar UW_Player_HealthBar_C
---@field W_GroupList UW_GroupList_C
---@field W_GreatEnemyFelled UW_BossKillPopup_C
---@field W_GenericTimer_Popup UW_GenericTimer_Popup_C
---@field W_EnergyBar UW_Player_EnergyBar_C
---@field W_Downed UW_Downed_C
---@field W_ChallengeRoomPopup UW_ChallengeRoomPopup_C
---@field W_Buff_Bar UW_Buff_Bar_C
---@field W_Boss_HealthBar UW_Boss_EngagementBar_C
---@field W_BlurOverlay UW_BlurOverlay_C
---@field W_AbilityBar UW_AbilityBar_C
---@field SafeZone_0 USafeZone
---@field PVPImage UImage
---@field OnHitVignette UImage
---@field Canvas UCanvasPanel
---@field Bottom_swirlies UImage
---@field OnHit UWidgetAnimation
---@field ReversingOnHit boolean
local UW_HUD_Layout_C = {}

function UW_HUD_Layout_C:Show() end
function UW_HUD_Layout_C:Hide() end
---@param UserWidget UCommonActivatableWidget
function UW_HUD_Layout_C:AfterPush_F3E5877F4C7A0FC93B6B6F95CECC1DF0(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function UW_HUD_Layout_C:BeforePush_F3E5877F4C7A0FC93B6B6F95CECC1DF0(UserWidget) end
---@param InteractionDuration float
---@param Text FText
---@param Description FText
---@param OptionalObject1 UObject
---@param OptionalObject2 UObject
---@param Level int32
function UW_HUD_Layout_C:ShowInteractionPrompt(InteractionDuration, Text, Description, OptionalObject1, OptionalObject2, Level) end
function UW_HUD_Layout_C:HideInteractionPrompt() end
---@param InteractionDuration float
function UW_HUD_Layout_C:StartInteractionTimer(InteractionDuration) end
function UW_HUD_Layout_C:StopInteractionTimer() end
function UW_HUD_Layout_C:Construct() end
---@param Reward UNG_RewardWrapper
function UW_HUD_Layout_C:ShowReward(Reward) end
function UW_HUD_Layout_C:TriggerOnHitVignette() end
---@param Visible boolean
function UW_HUD_Layout_C:LoadingScreenVisibilityChanged_Event(Visible) end
function UW_HUD_Layout_C:Destruct() end
---@param Message FText
function UW_HUD_Layout_C:ShowOnScreenMessage(Message) end
---@param ObjectChangingTeam UObject
---@param OldTeamID int32
---@param NewTeamID int32
function UW_HUD_Layout_C:OnTeamChangedDelegate_Event(ObjectChangingTeam, OldTeamID, NewTeamID) end
---@param EntryPoint int32
function UW_HUD_Layout_C:ExecuteUbergraph_W_HUD_Layout(EntryPoint) end


