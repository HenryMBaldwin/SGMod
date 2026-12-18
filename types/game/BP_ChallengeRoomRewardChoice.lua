---@meta

---@class ABP_ChallengeRoomRewardChoice_C : ABP_Interactable_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AudioTriggerBox UBoxComponent
---@field NS_ChallengeRoom_Reward UNiagaraComponent
---@field Arrow UArrowComponent
---@field SpotLight USpotLightComponent
---@field ['User Widget'] UCommonActivatableWidget
---@field Rewards TArray<UNG_ItemAsset>
---@field Items TArray<FNG_ShopItem>
---@field DynamicAnvilMaterial UMaterialInstanceDynamic
---@field WaitPlayerState UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field Debug boolean
---@field IsUnlocked boolean
---@field WasEnabled boolean
---@field RewardLevel int32
---@field DroneAudio UAudioComponent
local ABP_ChallengeRoomRewardChoice_C = {}

function ABP_ChallengeRoomRewardChoice_C:HideAndMakeUnInteractable() end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoomRewardChoice_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_ChallengeRoomRewardChoice_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param UserWidget UCommonActivatableWidget
function ABP_ChallengeRoomRewardChoice_C:AfterPush_08D178214ABBD821833FE3BE9DB9D05D(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_ChallengeRoomRewardChoice_C:BeforePush_08D178214ABBD821833FE3BE9DB9D05D(UserWidget) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_ChallengeRoomRewardChoice_C:PostInteract(InteractingActor, InteractionComponent) end
function ABP_ChallengeRoomRewardChoice_C:Disable() end
---@param EndPlayReason EEndPlayReason::Type
function ABP_ChallengeRoomRewardChoice_C:ReceiveEndPlay(EndPlayReason) end
function ABP_ChallengeRoomRewardChoice_C:ReceiveBeginPlay() end
---@param Player ANG_PlayerState
function ABP_ChallengeRoomRewardChoice_C:RerollItems(Player) end
function ABP_ChallengeRoomRewardChoice_C:BP_OnWidgetDeactivated_Event() end
---@param Index int32
---@param Controller AController
function ABP_ChallengeRoomRewardChoice_C:OnSelected(Index, Controller) end
function ABP_ChallengeRoomRewardChoice_C:SetHasBeenUsed() end
---@param PlayerState ANG_PlayerState
function ABP_ChallengeRoomRewardChoice_C:ServerTryRerollItems(PlayerState) end
---@param PlayerState ANG_PlayerState
function ABP_ChallengeRoomRewardChoice_C:MulticastRerollItems(PlayerState) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_ChallengeRoomRewardChoice_C:BndEvt__BP_SeedChoice_2_AudioTriggerBox_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
function ABP_ChallengeRoomRewardChoice_C:BndEvt__BP_SeedChoice_2_AudioTriggerBox_K2Node_ComponentBoundEvent_1_ComponentEndOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex) end
---@param EntryPoint int32
function ABP_ChallengeRoomRewardChoice_C:ExecuteUbergraph_BP_ChallengeRoomRewardChoice(EntryPoint) end


