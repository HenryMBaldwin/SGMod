---@meta

---@class FActorRecordedProperty
---@field PropertyName FName
---@field bEnabled boolean
---@field RecorderName FText
local FActorRecordedProperty = {}



---@class FAudioInputDeviceChannelProperty
---@field AudioInputDeviceChannel int32
local FAudioInputDeviceChannelProperty = {}



---@class FAudioInputDeviceInfoProperty
---@field DeviceName FString
---@field DeviceID FString
---@field InputChannels int32
---@field PreferredSampleRate int32
---@field bIsDefaultDevice boolean
local FAudioInputDeviceInfoProperty = {}



---@class FAudioInputDeviceProperty
---@field bUseSystemDefaultAudioDevice boolean
---@field DeviceInfoArray TArray<FAudioInputDeviceInfoProperty>
---@field DeviceID FString
---@field AudioInputBufferSize int32
local FAudioInputDeviceProperty = {}



---@class FTakeRecorderTargetRecordClassProperty
---@field TargetRecordClass TSoftClassPtr<ULevelSequence>
local FTakeRecorderTargetRecordClassProperty = {}



---@class ITakeRecorderSourcesManager : IInterface
local ITakeRecorderSourcesManager = {}


---@class UActorRecorderPropertyMap : UObject
---@field RecordedObject TSoftObjectPtr<UObject>
---@field Properties TArray<FActorRecordedProperty>
---@field Children TArray<UActorRecorderPropertyMap>
local UActorRecorderPropertyMap = {}



---@class UTakeMetaData : UObject
---@field bIsLocked boolean
---@field Slate FString
---@field TakeNumber int32
---@field Timestamp FDateTime
---@field TimecodeIn FTimecode
---@field TimecodeOut FTimecode
---@field Duration FFrameTime
---@field FrameRate FFrameRate
---@field Description FString
---@field PresetOrigin TSoftObjectPtr<UTakePreset>
---@field bFrameRateFromTimecode boolean
local UTakeMetaData = {}

function UTakeMetaData:Unlock() end
---@param InTimestamp FDateTime
function UTakeMetaData:SetTimestamp(InTimestamp) end
---@param InTimecodeOut FTimecode
function UTakeMetaData:SetTimecodeOut(InTimecodeOut) end
---@param InTimecodeIn FTimecode
function UTakeMetaData:SetTimecodeIn(InTimecodeIn) end
---@param InTakeNumber int32
---@param bEmitChanged boolean
function UTakeMetaData:SetTakeNumber(InTakeNumber, bEmitChanged) end
---@param InSlate FString
---@param bEmitChanged boolean
function UTakeMetaData:SetSlate(InSlate, bEmitChanged) end
---@param InPresetOrigin UTakePreset
function UTakeMetaData:SetPresetOrigin(InPresetOrigin) end
---@param InLevelOrigin ULevel
function UTakeMetaData:SetLevelOrigin(InLevelOrigin) end
---@param InFromTimecode boolean
function UTakeMetaData:SetFrameRateFromTimecode(InFromTimecode) end
---@param InFrameRate FFrameRate
function UTakeMetaData:SetFrameRate(InFrameRate) end
---@param InDuration FFrameTime
function UTakeMetaData:SetDuration(InDuration) end
---@param InDescription FString
function UTakeMetaData:SetDescription(InDescription) end
function UTakeMetaData:Recorded() end
function UTakeMetaData:Lock() end
function UTakeMetaData:IsLocked() end
function UTakeMetaData:GetTimeStamp() end
function UTakeMetaData:GetTimecodeOut() end
function UTakeMetaData:GetTimecodeIn() end
function UTakeMetaData:GetTakeNumber() end
function UTakeMetaData:GetSlate() end
function UTakeMetaData:GetPresetOrigin() end
function UTakeMetaData:GetLevelPath() end
function UTakeMetaData:GetLevelOrigin() end
function UTakeMetaData:GetFrameRateFromTimecode() end
function UTakeMetaData:GetFrameRate() end
function UTakeMetaData:GetDuration() end
function UTakeMetaData:GetDescription() end
---@param PathFormatString FString
---@param InContext UTakeRecorderNamingTokensContext
function UTakeMetaData:GenerateAssetPath(PathFormatString, InContext) end


---@class UTakePreset : UObject
---@field LevelSequence ULevelSequence
local UTakePreset = {}



---@class UTakePresetSettings : UObject
---@field TargetRecordClass FTakeRecorderTargetRecordClassProperty
local UTakePresetSettings = {}



---@class UTakeRecorderAudioInputSettings : UObject
local UTakeRecorderAudioInputSettings = {}


---@class UTakeRecorderNamingTokensContext : UObject
---@field TakeMetaData TWeakObjectPtr<UTakeMetaData>
---@field Actor TWeakObjectPtr<AActor>
---@field AudioInputDeviceChannel int32
local UTakeRecorderNamingTokensContext = {}



---@class UTakeRecorderSource : UObject
---@field bEnabled boolean
---@field TakeNumber int32
---@field TrackTint FColor
local UTakeRecorderSource = {}



---@class UTakeRecorderSources : UObject
---@field Sources TArray<UTakeRecorderSource>
---@field SourceSubSequenceMap TMap<UTakeRecorderSource, ULevelSequence>
---@field ActiveSubSections TArray<UMovieSceneSubSection>
local UTakeRecorderSources = {}

---@param InSources TArray<UTakeRecorderSource>
---@param CurrentFrameTime FQualifiedFrameTime
function UTakeRecorderSources:StartRecordingSource(InSources, CurrentFrameTime) end
---@param InSource UTakeRecorderSource
function UTakeRecorderSources:RemoveSource(InSource) end
function UTakeRecorderSources:GetSourcesCopy() end
---@param InSourceType TSubclassOf<UTakeRecorderSource>
function UTakeRecorderSources:AddSource(InSourceType) end


---@class UTakeRecorderSourcesManagerImpl : UEngineSubsystem
---@field RuntimeSources TMap<ULevelSequence, UTakeRecorderSources>
local UTakeRecorderSourcesManagerImpl = {}



---@class UTakesCoreBlueprintLibrary : UBlueprintFunctionLibrary
local UTakesCoreBlueprintLibrary = {}

---@param OnTakeRecorderTakeNumberChanged FSetOnTakeRecorderTakeNumberChangedOnTakeRecorderTakeNumberChanged
function UTakesCoreBlueprintLibrary:SetOnTakeRecorderTakeNumberChanged(OnTakeRecorderTakeNumberChanged) end
---@param OnTakeRecorderSlateChanged FSetOnTakeRecorderSlateChangedOnTakeRecorderSlateChanged
function UTakesCoreBlueprintLibrary:SetOnTakeRecorderSlateChanged(OnTakeRecorderSlateChanged) end
---@param TakeNumber int32
function UTakesCoreBlueprintLibrary:OnTakeRecorderTakeNumberChanged__DelegateSignature(TakeNumber) end
---@param Slate FString
function UTakesCoreBlueprintLibrary:OnTakeRecorderSlateChanged__DelegateSignature(Slate) end
---@param Slate FString
---@param TakeNumber int32
function UTakesCoreBlueprintLibrary:FindTakes(Slate, TakeNumber) end
---@param Slate FString
function UTakesCoreBlueprintLibrary:ComputeNextTakeNumber(Slate) end


