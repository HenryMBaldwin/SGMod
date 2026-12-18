---@meta

---@class UTakeRecorderActorSource : UTakeRecorderSource
---@field Target TSoftObjectPtr<AActor>
---@field RecordType ETakeRecorderActorRecordType
---@field SpawnableOverwriteBehavior ETakeRecorderSpawnableOverwriteBehavior
---@field bRecordParentHierarchy boolean
---@field AttachRecordBehaviour ETakeRecorderAttachRecordBehaviour
---@field bReduceKeys boolean
---@field RecordedProperties UActorRecorderPropertyMap
---@field IncludeAnimationNames TArray<FString>
---@field ExcludeAnimationNames TArray<FString>
---@field TargetLevelSequence ULevelSequence
---@field RootLevelSequence ULevelSequence
---@field FactorySettings TArray<UObject>
---@field TrackRecorders TArray<UMovieSceneTrackRecorder>
---@field ParentSource UTakeRecorderActorSource
---@field bShowProgressDialog boolean
---@field bTargetIsSequencerActor boolean
---@field CachedActorLabel FString
local UTakeRecorderActorSource = {}

---@param InTarget TSoftObjectPtr<AActor>
function UTakeRecorderActorSource:SetSourceActor(InTarget) end
---@param bValue boolean
function UTakeRecorderActorSource:SetRecordParentHierarchy(bValue) end
---@param InAttachRecordBehaviour ETakeRecorderAttachRecordBehaviour
function UTakeRecorderActorSource:SetAttachRecordBehaviour(InAttachRecordBehaviour) end
---@param InActor AActor
---@param InSources UTakeRecorderSources
function UTakeRecorderActorSource:RemoveActorFromSources(InActor, InSources) end
function UTakeRecorderActorSource:GetSourceActor() end
function UTakeRecorderActorSource:GetRecordParentHierarchy() end
function UTakeRecorderActorSource:GetAttachRecordBehaviour() end
---@param InActor AActor
---@param InSources UTakeRecorderSources
function UTakeRecorderActorSource:AddSourceForActor(InActor, InSources) end


---@class UTakeRecorderCameraCutSource : UTakeRecorderSource
---@field World UWorld
---@field RootLevelSequence ULevelSequence
local UTakeRecorderCameraCutSource = {}



---@class UTakeRecorderLevelSequenceSource : UTakeRecorderSource
---@field LevelSequencesToTrigger TArray<ULevelSequence>
local UTakeRecorderLevelSequenceSource = {}



---@class UTakeRecorderLevelVisibilitySource : UTakeRecorderLevelVisibilitySourceSettings
local UTakeRecorderLevelVisibilitySource = {}


---@class UTakeRecorderLevelVisibilitySourceSettings : UTakeRecorderSource
---@field LevelVisibilityTrackName FText
local UTakeRecorderLevelVisibilitySourceSettings = {}



---@class UTakeRecorderMicrophoneAudioManager : UTakeRecorderAudioInputSettings
---@field AudioInputDevice FAudioInputDeviceProperty
---@field OnAudioInputDevicePropertyChanged FTakeRecorderMicrophoneAudioManagerOnAudioInputDevicePropertyChanged
local UTakeRecorderMicrophoneAudioManager = {}

---@param InAudioInputDevice FAudioInputDeviceProperty
function UTakeRecorderMicrophoneAudioManager:SetAudioInputDevice(InAudioInputDevice) end
function UTakeRecorderMicrophoneAudioManager:GetDeviceChannelCount() end
function UTakeRecorderMicrophoneAudioManager:GetAudioInputDevice() end
---@param InForceRefresh boolean
function UTakeRecorderMicrophoneAudioManager:EnumerateAudioDevices(InForceRefresh) end


---@class UTakeRecorderMicrophoneAudioSource : UTakeRecorderMicrophoneAudioSourceSettings
---@field AudioGain float
---@field bReplaceRecordedAudio boolean
---@field AudioChannel FAudioInputDeviceChannelProperty
local UTakeRecorderMicrophoneAudioSource = {}



---@class UTakeRecorderMicrophoneAudioSourceSettings : UTakeRecorderSource
---@field AudioSourceName FText
---@field AudioTrackName FText
---@field AudioAssetName FString
---@field AudioSubDirectory FString
local UTakeRecorderMicrophoneAudioSourceSettings = {}



---@class UTakeRecorderNearbySpawnedActorSource : UTakeRecorderSource
---@field Proximity float
---@field bFilterSpawnedActors boolean
---@field FilterTypes TArray<TSubclassOf<AActor>>
local UTakeRecorderNearbySpawnedActorSource = {}



---@class UTakeRecorderPlayerSource : UTakeRecorderSource
local UTakeRecorderPlayerSource = {}


---@class UTakeRecorderWorldSource : UTakeRecorderWorldSourceSettings
local UTakeRecorderWorldSource = {}


---@class UTakeRecorderWorldSourceSettings : UTakeRecorderSource
---@field bRecordWorldSettings boolean
---@field bAutotrackActors boolean
---@field bAllowEditorOnlyActors boolean
---@field bOnlyRecordMoveableActors boolean
local UTakeRecorderWorldSourceSettings = {}



