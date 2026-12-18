---@meta

---@class FAdvanceConversationRequest
---@field Choice FConversationChoiceReference
---@field UserParameters TArray<FConversationNodeParameterPair>
local FAdvanceConversationRequest = {}



---@class FClientConversationMessage
---@field SpeakerID FGameplayTag
---@field ParticipantDisplayName FText
---@field Text FText
---@field MetadataParameters TArray<FConversationNodeParameterPair>
local FClientConversationMessage = {}



---@class FClientConversationMessagePayload
---@field Message FClientConversationMessage
---@field Participants FConversationParticipants
---@field CurrentNode FConversationNodeHandle
---@field Options TArray<FClientConversationOptionEntry>
local FClientConversationMessagePayload = {}



---@class FClientConversationOptionEntry
---@field ChoiceText FText
---@field ChoiceTags FGameplayTagContainer
---@field ChoiceType EConversationChoiceType
---@field ChoiceReference FConversationChoiceReference
---@field ExtraData TArray<FConversationNodeParameterPair>
local FClientConversationOptionEntry = {}



---@class FCommonDialogueBankParticipant
---@field FallbackName FText
---@field ParticipantName FGameplayTag
---@field NodeTint FLinearColor
local FCommonDialogueBankParticipant = {}



---@class FConversationBranchPoint
---@field ReturnScopeStack TArray<FConversationNodeHandle>
---@field ClientChoice FClientConversationOptionEntry
local FConversationBranchPoint = {}



---@class FConversationChoiceData
local FConversationChoiceData = {}


---@class FConversationChoiceDataHandle
local FConversationChoiceDataHandle = {}


---@class FConversationChoiceReference
---@field NodeReference FConversationNodeHandle
---@field NodeParameters TArray<FConversationNodeParameterPair>
local FConversationChoiceReference = {}



---@class FConversationContext
---@field ConversationRegistry UConversationRegistry
---@field ActiveConversation UConversationInstance
---@field ClientParticipant UConversationParticipantComponent
---@field TaskBeingConsidered UConversationTaskNode
---@field ReturnScopeStack TArray<FConversationNodeHandle>
---@field bServer_PRIVATE boolean
---@field bClient_PRIVATE boolean
local FConversationContext = {}



---@class FConversationEntryList
---@field EntryTag FGameplayTag
---@field DestinationList TArray<FGuid>
---@field EntryIdentifier FString
local FConversationEntryList = {}



---@class FConversationNodeHandle
---@field NodeGuid FGuid
local FConversationNodeHandle = {}



---@class FConversationNodeParameterPair
---@field Name FString
---@field Value FString
---@field ToolTip FText
local FConversationNodeParameterPair = {}



---@class FConversationParticipantEntry
---@field Actor AActor
---@field ParticipantID FGameplayTag
local FConversationParticipantEntry = {}



---@class FConversationParticipants
---@field List TArray<FConversationParticipantEntry>
local FConversationParticipants = {}



---@class FConversationTaskResult
---@field Type EConversationTaskResultType
---@field AdvanceToChoice FAdvanceConversationRequest
---@field Message FClientConversationMessage
local FConversationTaskResult = {}



---@class FNetSerializeScriptStructCache_ConvVersion
---@field ScriptStructsToIndex TMap<UScriptStruct, int32>
---@field IndexToScriptStructs TArray<UScriptStruct>
local FNetSerializeScriptStructCache_ConvVersion = {}



---@class UConversationChoiceNode : UConversationSubNode
---@field DefaultChoiceDisplayText FText
---@field ChoiceTags FGameplayTagContainer
---@field ExtraData TArray<FConversationNodeParameterPair>
local UConversationChoiceNode = {}

---@param Context FConversationContext
---@param ChoiceEntry FClientConversationOptionEntry
function UConversationChoiceNode:FillChoice(Context, ChoiceEntry) end


---@class UConversationContextHelpers : UBlueprintFunctionLibrary
local UConversationContextHelpers = {}

---@param Context FConversationContext
function UConversationContextHelpers:ReturnToLastClientChoice(Context) end
---@param Context FConversationContext
function UConversationContextHelpers:ReturnToCurrentClientChoice(Context) end
---@param Context FConversationContext
function UConversationContextHelpers:ReturnToConversationStart(Context) end
---@param Context FConversationContext
---@param Message FClientConversationMessage
function UConversationContextHelpers:PauseConversationAndSendClientChoices(Context, Message) end
---@param Context FConversationContext
---@param ParticipantActor AActor
---@param ParticipantTag FGameplayTag
function UConversationContextHelpers:MakeConversationParticipant(Context, ParticipantActor, ParticipantTag) end
---@param Context FConversationContext
function UConversationContextHelpers:GetCurrentConversationNodeHandle(Context) end
---@param Context FConversationContext
---@param ParticipantTag FGameplayTag
function UConversationContextHelpers:GetConversationParticipantActor(Context, ParticipantTag) end
---@param Context FConversationContext
---@param ParticipantTag FGameplayTag
function UConversationContextHelpers:GetConversationParticipant(Context, ParticipantTag) end
---@param Context FConversationContext
function UConversationContextHelpers:GetConversationInstance(Context) end
---@param Actor AActor
function UConversationContextHelpers:FindConversationComponent(Actor) end
---@param ConversationTasResult FConversationTaskResult
function UConversationContextHelpers:CanConversationContinue(ConversationTasResult) end
---@param Context FConversationContext
---@param Choice FAdvanceConversationRequest
function UConversationContextHelpers:AdvanceConversationWithChoice(Context, Choice) end
---@param Context FConversationContext
function UConversationContextHelpers:AdvanceConversation(Context) end
---@param Context FConversationContext
function UConversationContextHelpers:AbortConversation(Context) end


---@class UConversationDatabase : UPrimaryDataAsset
---@field CompilerVersion int32
---@field ReachableNodeMap TMap<FGuid, UConversationNode>
---@field EntryTags TArray<FConversationEntryList>
---@field ExitTags FGameplayTagContainer
---@field InternalNodeIds TArray<FGuid>
---@field LinkedToNodeIds TArray<FGuid>
---@field Speakers TArray<FCommonDialogueBankParticipant>
local UConversationDatabase = {}



---@class UConversationEntryPointNode : UConversationNodeWithLinks
---@field EntryTag FGameplayTag
local UConversationEntryPointNode = {}

function UConversationEntryPointNode:GetIdentifier() end


---@class UConversationInstance : UObject
---@field Participants FConversationParticipants
---@field ActiveConversationGraph UConversationDatabase
local UConversationInstance = {}



---@class UConversationLibrary : UBlueprintFunctionLibrary
local UConversationLibrary = {}

---@param ConversationEntryTag FGameplayTag
---@param Instigator AActor
---@param InstigatorTag FGameplayTag
---@param Target AActor
---@param TargetTag FGameplayTag
---@param Graph UConversationDatabase
---@param EntryPointIdentifier FString
function UConversationLibrary:StartConversationFromGraph(ConversationEntryTag, Instigator, InstigatorTag, Target, TargetTag, Graph, EntryPointIdentifier) end
---@param ConversationEntryTag FGameplayTag
---@param Instigator AActor
---@param InstigatorTag FGameplayTag
---@param Target AActor
---@param TargetTag FGameplayTag
---@param ConversationInstanceClass TSubclassOf<UConversationInstance>
function UConversationLibrary:StartConversation(ConversationEntryTag, Instigator, InstigatorTag, Target, TargetTag, ConversationInstanceClass) end


---@class UConversationLinkNode : UConversationTaskNode
---@field RemoteEntryTag FGameplayTag
local UConversationLinkNode = {}



---@class UConversationNode : UObject
---@field EvalWorldContextObj UObject
---@field NodeName FString
---@field Compiled_NodeGUID FGuid
---@field ParentNode UConversationNode
local UConversationNode = {}

---@param ParticipantID FGameplayTag
function UConversationNode:GetDebugParticipantColor(ParticipantID) end


---@class UConversationNodeWithLinks : UConversationNode
---@field OutputConnections TArray<FGuid>
local UConversationNodeWithLinks = {}



---@class UConversationParticipantComponent : UActorComponent
---@field ConversationsActive int32
---@field Auth_CurrentConversation UConversationInstance
---@field Auth_Conversations TArray<UConversationInstance>
---@field LastMessage FClientConversationMessagePayload
local UConversationParticipantComponent = {}

---@param InChoicePicked FAdvanceConversationRequest
function UConversationParticipantComponent:ServerAdvanceConversation(InChoicePicked) end
---@param InChoicePicked FAdvanceConversationRequest
function UConversationParticipantComponent:RequestServerAdvanceConversation(InChoicePicked) end
---@param OldConversationsActive int32
function UConversationParticipantComponent:OnRep_ConversationsActive(OldConversationsActive) end
function UConversationParticipantComponent:IsInActiveConversation() end
function UConversationParticipantComponent:GetParticipantDisplayName() end
---@param ParticipantTag FGameplayTag
function UConversationParticipantComponent:GetParticipantActor(ParticipantTag) end
---@param OutParticipantActors TArray<AActor>
function UConversationParticipantComponent:GetOtherParticipantActors(OutParticipantActors) end
---@param InParticipants FConversationParticipants
function UConversationParticipantComponent:ClientUpdateParticipants(InParticipants) end
---@param Handle FConversationNodeHandle
---@param OptionEntry FClientConversationOptionEntry
function UConversationParticipantComponent:ClientUpdateConversationTaskChoiceData(Handle, OptionEntry) end
---@param InConversationsActive int32
function UConversationParticipantComponent:ClientUpdateConversations(InConversationsActive) end
---@param Message FClientConversationMessagePayload
function UConversationParticipantComponent:ClientUpdateConversation(Message) end
---@param InParticipants FConversationParticipants
function UConversationParticipantComponent:ClientStartConversation(InParticipants) end
---@param InParticipants FConversationParticipants
function UConversationParticipantComponent:ClientExitConversation(InParticipants) end
---@param Handle FConversationNodeHandle
---@param Graph UConversationDatabase
function UConversationParticipantComponent:ClientExecuteTaskAndSideEffects(Handle, Graph) end


---@class UConversationRegistry : UWorldSubsystem
---@field ConversationChoiceDataStructCache FNetSerializeScriptStructCache_ConvVersion
local UConversationRegistry = {}



---@class UConversationRequirementNode : UConversationSubNode
local UConversationRequirementNode = {}

---@param Context FConversationContext
function UConversationRequirementNode:IsRequirementSatisfied(Context) end


---@class UConversationSettings : UDeveloperSettings
---@field ConversationInstanceClass TSoftClassPtr<UConversationInstance>
local UConversationSettings = {}



---@class UConversationSideEffectNode : UConversationSubNode
local UConversationSideEffectNode = {}

---@param Context FConversationContext
function UConversationSideEffectNode:ServerCauseSideEffect(Context) end
---@param Context FConversationContext
function UConversationSideEffectNode:ClientCauseSideEffect(Context) end


---@class UConversationSubNode : UConversationNode
local UConversationSubNode = {}


---@class UConversationTaskNode : UConversationNodeWithLinks
---@field SubNodes TArray<UConversationSubNode>
---@field bIgnoreRequirementsWhileAdvancingConversations boolean
---@field BranchOrder EConversationNodeBranchOrder
local UConversationTaskNode = {}

---@param Context FConversationContext
function UConversationTaskNode:IsRequirementSatisfied(Context) end
---@param BodyColor FLinearColor
function UConversationTaskNode:GetNodeBodyColor(BodyColor) end
---@param Context FConversationContext
---@param InOutExtraData TArray<FConversationNodeParameterPair>
function UConversationTaskNode:GatherStaticExtraData(Context, InOutExtraData) end
---@param Context FConversationContext
function UConversationTaskNode:ExecuteTaskNode(Context) end
---@param Context FConversationContext
function UConversationTaskNode:ExecuteClientEffects(Context) end


