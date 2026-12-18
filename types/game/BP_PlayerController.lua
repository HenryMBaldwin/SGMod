---@meta

---@class ABP_PlayerController_C : ANG_PlayerController
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CheatModKey FKey
---@field SpectateWidget UW_SpectatorSettings_C
local ABP_PlayerController_C = {}

---@param StatueGroup ABP_Prayer_Statue_Group_C
---@param Statue ABP_Prayer_Statue_C
function ABP_PlayerController_C:OnPrayerSelected(StatueGroup, Statue) end
---@param Intensity Enum_CameraShakes::Type
---@param IntensityScalar float
function ABP_PlayerController_C:StartCameraShake(Intensity, IntensityScalar) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_K_K2Node_InputDebugKeyEvent_12(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_Down_K2Node_InputDebugKeyEvent_11(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_Up_K2Node_InputDebugKeyEvent_10(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_H_K2Node_InputDebugKeyEvent_9(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_G_K2Node_InputDebugKeyEvent_8(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
ABP_PlayerController_C['InpActEvt_´_K2Node_InputDebugKeyEvent_7'] = function(self, Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
ABP_PlayerController_C['InpActEvt_+_K2Node_InputDebugKeyEvent_6'] = function(self, Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_Zero_K2Node_InputDebugKeyEvent_5(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_Nine_K2Node_InputDebugKeyEvent_4(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_Eight_K2Node_InputDebugKeyEvent_3(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_Seven_K2Node_InputDebugKeyEvent_2(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_Six_K2Node_InputDebugKeyEvent_1(Key, ActionValue) end
---@param Key FKey
---@param ActionValue FInputActionValue
function ABP_PlayerController_C:InpActEvt_Five_K2Node_InputDebugKeyEvent_0(Key, ActionValue) end
---@param LocalUserNum int32
---@param bWasSuccessful boolean
---@param UserId FString
---@param Error FString
function ABP_PlayerController_C:MultiplayerOnLoginComplete_Event_0(LocalUserNum, bWasSuccessful, UserId, Error) end
function ABP_PlayerController_C:ReceiveBeginPlay() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_PlayerController_C:ReceiveEndPlay(EndPlayReason) end
function ABP_PlayerController_C:ServerKillCharacter() end
---@param Shop ABP_Shop_C
function ABP_PlayerController_C:ClientRerollShop(Shop) end
---@param Shop ABP_Shop_C
function ABP_PlayerController_C:ServerRerollShop(Shop) end
---@param ItemChoice ABP_SeedChoice_Base_C
function ABP_PlayerController_C:ClientRerollItemChoice(ItemChoice) end
---@param ItemChoice ABP_SeedChoice_Base_C
function ABP_PlayerController_C:ServerRerollItemChoice(ItemChoice) end
function ABP_PlayerController_C:OnBeginSpectate() end
function ABP_PlayerController_C:OnEndSpectate() end
---@param Player FUniqueNetIdRepl
---@param Seed ABP_SeedChoice_Base_C
function ABP_PlayerController_C:Server_OnSeedSelected(Player, Seed) end
---@param StatueGroup ABP_Prayer_Statue_Group_C
---@param Statue ABP_Prayer_Statue_C
function ABP_PlayerController_C:Server_OnPrayerSelected(StatueGroup, Statue) end
---@param RewardChoice ABP_ChallengeRoomRewardChoice_C
function ABP_PlayerController_C:ClientRerollChallengeReward(RewardChoice) end
---@param RewardChoice ABP_ChallengeRoomRewardChoice_C
function ABP_PlayerController_C:ServerRerollChallengeReward(RewardChoice) end
---@param AbilityUpgradeShrine ABP_AbilityUpgradeShrine_C
function ABP_PlayerController_C:ClientRerollAbilityUpgrade(AbilityUpgradeShrine) end
---@param AbilityUpgradeShrine ABP_AbilityUpgradeShrine_C
function ABP_PlayerController_C:ServerRerollAbilityUpgrade(AbilityUpgradeShrine) end
function ABP_PlayerController_C:ServerCheatDecreaseMoveSpeed() end
function ABP_PlayerController_C:ServerCheatIncreaseMoveSpeed() end
function ABP_PlayerController_C:ServerCheatDecreaseAttackSpeed() end
function ABP_PlayerController_C:ServerCheatIncreaseAttackSpeed() end
function ABP_PlayerController_C:ServerCheatReduceCooldowns() end
function ABP_PlayerController_C:ServerCheatNoCooldowns() end
function ABP_PlayerController_C:ServerCheatBaseFatigueDamage() end
function ABP_PlayerController_C:ServerCheatBaseDamage() end
function ABP_PlayerController_C:ServerCheatResetFatigue() end
function ABP_PlayerController_C:ServerCheatFatigueImmunity() end
function ABP_PlayerController_C:ServerCheatMaxEnergy() end
function ABP_PlayerController_C:ServerCheatNoEnergyCost() end
function ABP_PlayerController_C:ServerCheatDamageImmunity() end
function ABP_PlayerController_C:ServerCheatMaxHP() end
---@param EntryPoint int32
function ABP_PlayerController_C:ExecuteUbergraph_BP_PlayerController(EntryPoint) end


