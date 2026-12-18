---@meta

---@class ABP_Blacksmith_Hub_C : ABP_Interactable_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_Blacksmith_NewUnlocks UNiagaraComponent
---@field Audio UAudioComponent
---@field Capsule UCapsuleComponent
---@field hammer UStaticMeshComponent
---@field sword UStaticMeshComponent
---@field FireIdle1 UNiagaraComponent
---@field Heat1 UNiagaraComponent
---@field Heat UNiagaraComponent
---@field Arrow UArrowComponent
---@field Anvil UStaticMeshComponent
---@field SkeletalMesh USkeletalMeshComponent
---@field NG_ConversationParticipant UNG_ConversationParticipantComponent
---@field Widget UCommonActivatableWidget
---@field InitTimer FTimerHandle
---@field ['Conversation Entry Tag'] FGameplayTag
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
local ABP_Blacksmith_Hub_C = {}

function ABP_Blacksmith_Hub_C:ToggleHalo() end
---@param InteractionComponent UPrimitiveComponent
---@param SourcePlayer ANG_Player_Character
---@param Duration float
---@param Text FText
---@param Description FText
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function ABP_Blacksmith_Hub_C:GetInteractionInfo(InteractionComponent, SourcePlayer, Duration, Text, Description, ItemAsset, Level) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Blacksmith_Hub_C:GetPostInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param bShouldSync boolean
---@param Type EAbilityTaskNetSyncType
---@param InteractionComponent UPrimitiveComponent
function ABP_Blacksmith_Hub_C:GetPreInteractSyncType(bShouldSync, Type, InteractionComponent) end
---@param SourcePlayer ANG_Player_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Blacksmith_Hub_C:IsAvailableForInteraction(SourcePlayer, InteractionComponent) end
---@param UserWidget UCommonActivatableWidget
function ABP_Blacksmith_Hub_C:AfterPush_47E3071444425F134CCD49A3045F0D55(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_Blacksmith_Hub_C:BeforePush_47E3071444425F134CCD49A3045F0D55(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_Blacksmith_Hub_C:AfterPush_68C21AC7404AC291B88AF1A308680937(UserWidget) end
---@param UserWidget UCommonActivatableWidget
function ABP_Blacksmith_Hub_C:BeforePush_68C21AC7404AC291B88AF1A308680937(UserWidget) end
---@param PlayerState ANG_PlayerState
function ABP_Blacksmith_Hub_C:OnPlayerStateReady_1AF34D4D4AAF82817F266D84291CCF3B(PlayerState) end
function ABP_Blacksmith_Hub_C:ReceiveBeginPlay() end
---@param Player ANG_Player_Character
---@param EntryTag FGameplayTag
---@param ChoiceTags FGameplayTagContainer
function ABP_Blacksmith_Hub_C:OnChoiceNodePickedByUser_Event(Player, EntryTag, ChoiceTags) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Blacksmith_Hub_C:ReceiveEndPlay(EndPlayReason) end
function ABP_Blacksmith_Hub_C:BP_OnWidgetDeactivated_Event() end
---@param InteractingActor ANG_Character
---@param InteractionComponent UPrimitiveComponent
function ABP_Blacksmith_Hub_C:PostInteract(InteractingActor, InteractionComponent) end
function ABP_Blacksmith_Hub_C:Init() end
function ABP_Blacksmith_Hub_C:OnClassAndWeaponDeactivated_Event() end
---@param EntryPoint int32
function ABP_Blacksmith_Hub_C:ExecuteUbergraph_BP_Blacksmith_Hub(EntryPoint) end


