---@meta

---@class ABP_HubDruid_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_Druid_NewUnlocks UNiagaraComponent
---@field Capsule UCapsuleComponent
---@field Fan UStaticMeshComponent
---@field NPC_Druid_01_Vase USkeletalMeshComponent
---@field DoorwayCollider UBoxComponent
---@field NG_ConversationParticipant UNG_ConversationParticipantComponent
---@field InteractableCollider UBoxComponent
---@field SkeletalMesh USkeletalMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field IsInteractable boolean
---@field ['Conversation Entry Tag'] FGameplayTag
---@field TutorialConversationTag FGameplayTag
---@field WaitPS UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field QuestHalo boolean
local ABP_HubDruid_C = {}

---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_HubDruid_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_HubDruid_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_HubDruid_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_HubDruid_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
function ABP_HubDruid_C:ToggleHalo() end
---@param UserWidget UCommonActivatableWidget
function ABP_HubDruid_C:AfterPush_8B98AC8A4D98DCA8D3C5439D73011C34(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_HubDruid_C:BeforePush_8B98AC8A4D98DCA8D3C5439D73011C34(UserWidget) end
---@param PlayerState ANG_PlayerState
function ABP_HubDruid_C:OnPlayerStateReady_93F3A3E44E0F5AADEF6DD58BB9160A40(PlayerState) end
---@param InteractionComponent UPrimitiveComponent
function ABP_HubDruid_C:CancelInteraction(InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
function ABP_HubDruid_C:InteractableCancelInteraction(InteractionComponent) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_HubDruid_C:PreInteract(InteractingActor, InteractionComponent) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_HubDruid_C:RegisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractionComponent UPrimitiveComponent
---@param InteractingActor ANG_Character
function ABP_HubDruid_C:UnregisterInteracter(InteractionComponent, InteractingActor) end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_HubDruid_C:PostInteract(InteractingActor, InteractionComponent) end
function ABP_HubDruid_C:ReceiveBeginPlay() end
---@param Player ANG_Player_Character
---@param EntryTag FGameplayTag
---@param ChoiceTags FGameplayTagContainer
function ABP_HubDruid_C:OnChoiceNodePickedByUser_Event(Player, EntryTag, ChoiceTags) end
---@param Player ANG_Player_Character
---@param EntryTag FGameplayTag
function ABP_HubDruid_C:OnActiveConversationAbortedByUser_Event(Player, EntryTag) end
---@param PlayerRef ANG_Player_Character
function ABP_HubDruid_C:Choice1(PlayerRef) end
---@param PlayerRef ANG_Player_Character
function ABP_HubDruid_C:Choice3(PlayerRef) end
---@param PlayerRef ANG_Player_Character
function ABP_HubDruid_C:Choice4(PlayerRef) end
---@param PlayerRef ANG_Player_Character
function ABP_HubDruid_C:Leave(PlayerRef) end
---@param PlayerRef UObject
function ABP_HubDruid_C:Aborted(PlayerRef) end
function ABP_HubDruid_C:OnClassAndWeaponDeactivated_Event() end
---@param DeltaSeconds float
function ABP_HubDruid_C:ReceiveTick(DeltaSeconds) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_HubDruid_C:ReceiveEndPlay(EndPlayReason) end
---@param InteractingActor ANG_Character
function ABP_HubDruid_C:ForceInteraction(InteractingActor) end
---@param EntryPoint int32
function ABP_HubDruid_C:ExecuteUbergraph_BP_HubDruid(EntryPoint) end


