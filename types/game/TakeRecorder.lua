---@meta

---@class FTakeRecorderHitchProtectionParameters
---@field bEnableHitchProtection boolean
---@field RegressionBufferSizeInSeconds float
---@field CustomTimestep TSoftClassPtr<UCatchupFixedRateCustomTimeStep>
---@field MaxCatchupSeconds double
local FTakeRecorderHitchProtectionParameters = {}



---@class FTakeRecorderNamingTokensFieldMapping
---@field FieldName FString
---@field UndefinedKeys TArray<FString>
local FTakeRecorderNamingTokensFieldMapping = {}



---@class FTakeRecorderParameters
---@field User FTakeRecorderUserParameters
---@field Project FTakeRecorderProjectParameters
---@field HitchProtection FTakeRecorderHitchProtectionParameters
---@field TakeRecorderMode ETakeRecorderMode
---@field StartFrame FFrameNumber
---@field bDisableRecordingAndSave boolean
---@field bOpenSequencer boolean
local FTakeRecorderParameters = {}



---@class FTakeRecorderProjectParameters
---@field RootTakeSaveDir FDirectoryPath
---@field TakeSaveDir FString
---@field SubSequenceDirectory FString
---@field DefaultSlate FString
---@field RecordingClockSource EUpdateClockSource
---@field bStartAtCurrentTimecode boolean
---@field bRecordTimecode boolean
---@field bRecordSourcesIntoSubSequences boolean
---@field bRecordToPossessable boolean
---@field SpawnableOverwriteBehavior ETakeRecorderSpawnableOverwriteBehavior
---@field AttachRecordBehaviour ETakeRecorderAttachRecordBehaviour
---@field DefaultTracks TArray<FTakeRecorderTrackSettings>
---@field bShowNotifications boolean
---@field bRecordWithSimpleSequencerView boolean
local FTakeRecorderProjectParameters = {}



---@class FTakeRecorderSequenceParameters
---@field BasePreset UTakePreset
---@field BaseSequence ULevelSequence
---@field RecordIntoSequence ULevelSequence
---@field SequenceToView ULevelSequence
local FTakeRecorderSequenceParameters = {}



---@class FTakeRecorderUserParameters
---@field bMaximizeViewport boolean
---@field CountdownSeconds float
---@field EngineTimeDilation float
---@field bResetPlayhead boolean
---@field bStopAtPlaybackEnd boolean
---@field bStopOnRollover boolean
---@field bRemoveRedundantTracks boolean
---@field ReduceKeysTolerance float
---@field bSaveRecordedAssets boolean
---@field bAutoLock boolean
---@field bAutoSerialize boolean
local FTakeRecorderUserParameters = {}



---@class ITakeRecorderSubsystemInterface : IInterface
local ITakeRecorderSubsystemInterface = {}


---@class UTakeRecorder : UObject
---@field SequenceAsset ULevelSequence
---@field OverlayWidget UTakeRecorderOverlayWidget
---@field WeakWorld TWeakObjectPtr<UWorld>
---@field Parameters FTakeRecorderParameters
local UTakeRecorder = {}

---@param InSeconds float
function UTakeRecorder:SetCountdown(InSeconds) end
function UTakeRecorder:GetState() end
function UTakeRecorder:GetSequence() end
function UTakeRecorder:GetCountdownSeconds() end


---@class UTakeRecorderBlueprintLibrary : UBlueprintFunctionLibrary
local UTakeRecorderBlueprintLibrary = {}

function UTakeRecorderBlueprintLibrary:StopRecording() end
---@param LevelSequence ULevelSequence
---@param Sources UTakeRecorderSources
---@param MetaData UTakeMetaData
---@param Parameters FTakeRecorderParameters
function UTakeRecorderBlueprintLibrary:StartRecording(LevelSequence, Sources, MetaData, Parameters) end
---@param OnTakeRecorderStopped FSetOnTakeRecorderStoppedOnTakeRecorderStopped
function UTakeRecorderBlueprintLibrary:SetOnTakeRecorderStopped(OnTakeRecorderStopped) end
---@param OnTakeRecorderStarted FSetOnTakeRecorderStartedOnTakeRecorderStarted
function UTakeRecorderBlueprintLibrary:SetOnTakeRecorderStarted(OnTakeRecorderStarted) end
---@param OnTakeRecorderPreInitialize FSetOnTakeRecorderPreInitializeOnTakeRecorderPreInitialize
function UTakeRecorderBlueprintLibrary:SetOnTakeRecorderPreInitialize(OnTakeRecorderPreInitialize) end
---@param OnTakeRecorderPanelChanged FSetOnTakeRecorderPanelChangedOnTakeRecorderPanelChanged
function UTakeRecorderBlueprintLibrary:SetOnTakeRecorderPanelChanged(OnTakeRecorderPanelChanged) end
---@param OnTakeRecorderMarkedFrameAdded FSetOnTakeRecorderMarkedFrameAddedOnTakeRecorderMarkedFrameAdded
function UTakeRecorderBlueprintLibrary:SetOnTakeRecorderMarkedFrameAdded(OnTakeRecorderMarkedFrameAdded) end
---@param OnTakeRecorderFinished FSetOnTakeRecorderFinishedOnTakeRecorderFinished
function UTakeRecorderBlueprintLibrary:SetOnTakeRecorderFinished(OnTakeRecorderFinished) end
---@param OnTakeRecorderCancelled FSetOnTakeRecorderCancelledOnTakeRecorderCancelled
function UTakeRecorderBlueprintLibrary:SetOnTakeRecorderCancelled(OnTakeRecorderCancelled) end
---@param DefaultParameters FTakeRecorderParameters
function UTakeRecorderBlueprintLibrary:SetDefaultParameters(DefaultParameters) end
function UTakeRecorderBlueprintLibrary:OpenTakeRecorderPanel() end
function UTakeRecorderBlueprintLibrary:IsTakeRecorderEnabled() end
function UTakeRecorderBlueprintLibrary:IsRecording() end
function UTakeRecorderBlueprintLibrary:GetTakeRecorderPanel() end
function UTakeRecorderBlueprintLibrary:GetDefaultParameters() end
function UTakeRecorderBlueprintLibrary:GetActiveRecorder() end
function UTakeRecorderBlueprintLibrary:CancelRecording() end


---@class UTakeRecorderNamingTokensData : UObject
---@field UserDefinedTokens TMap<FNamingTokenData, FText>
---@field FieldToUndefinedKeys TArray<FTakeRecorderNamingTokensFieldMapping>
---@field EvaluatedTextValue FText
local UTakeRecorderNamingTokensData = {}



---@class UTakeRecorderOverlayWidget : UUserWidget
---@field Recorder UTakeRecorder
local UTakeRecorderOverlayWidget = {}



---@class UTakeRecorderPanel : UObject
local UTakeRecorderPanel = {}

function UTakeRecorderPanel:StopRecording() end
function UTakeRecorderPanel:StartRecording() end
---@param LevelSequenceAsset ULevelSequence
function UTakeRecorderPanel:SetupForViewing(LevelSequenceAsset) end
---@param LevelSequenceAsset ULevelSequence
function UTakeRecorderPanel:SetupForRecordingInto_LevelSequence(LevelSequenceAsset) end
---@param TakePresetAsset UTakePreset
function UTakeRecorderPanel:SetupForRecording_TakePreset(TakePresetAsset) end
---@param LevelSequenceAsset ULevelSequence
function UTakeRecorderPanel:SetupForRecording_LevelSequence(LevelSequenceAsset) end
---@param TakePreset UTakePreset
function UTakeRecorderPanel:SetupForEditing(TakePreset) end
---@param bInFromTimecode boolean
function UTakeRecorderPanel:SetFrameRateFromTimecode(bInFromTimecode) end
---@param InFrameRate FFrameRate
function UTakeRecorderPanel:SetFrameRate(InFrameRate) end
function UTakeRecorderPanel:GetTakeMetaData() end
function UTakeRecorderPanel:GetSources() end
function UTakeRecorderPanel:GetMode() end
function UTakeRecorderPanel:GetLevelSequence() end
function UTakeRecorderPanel:GetLastRecordedLevelSequence() end
function UTakeRecorderPanel:GetFrameRate() end
function UTakeRecorderPanel:ClearPendingTake() end
---@param OutErrorText FText
function UTakeRecorderPanel:CanStartRecording(OutErrorText) end


---@class UTakeRecorderProjectSettings : UObject
---@field Settings FTakeRecorderProjectParameters
---@field HitchProtectionSettings FTakeRecorderHitchProtectionParameters
local UTakeRecorderProjectSettings = {}



---@class UTakeRecorderSubsystem : UEngineSubsystem
---@field Implementation TScriptInterface<ITakeRecorderSubsystemInterface>
---@field TakeRecorderPreInitialize FTakeRecorderSubsystemTakeRecorderPreInitialize
---@field TakeRecorderInitialized FTakeRecorderSubsystemTakeRecorderInitialized
---@field TakeRecorderStarted FTakeRecorderSubsystemTakeRecorderStarted
---@field TakeRecorderStopped FTakeRecorderSubsystemTakeRecorderStopped
---@field TakeRecorderFinished FTakeRecorderSubsystemTakeRecorderFinished
---@field TakeRecorderCancelled FTakeRecorderSubsystemTakeRecorderCancelled
---@field TakeRecorderMarkedFrameAdded FTakeRecorderSubsystemTakeRecorderMarkedFrameAdded
---@field TakeRecorderSlateChanged FTakeRecorderSubsystemTakeRecorderSlateChanged
---@field TakeRecorderTakeNumberChanged FTakeRecorderSubsystemTakeRecorderTakeNumberChanged
---@field TakeRecorderSourceAdded FTakeRecorderSubsystemTakeRecorderSourceAdded
---@field TakeRecorderSourceRemoved FTakeRecorderSubsystemTakeRecorderSourceRemoved
---@field TakeRecorderSourceModified FTakeRecorderSubsystemTakeRecorderSourceModified
---@field PendingTakeCleared FTakeRecorderSubsystemPendingTakeCleared
local UTakeRecorderSubsystem = {}

---@param OutValue float
function UTakeRecorderSubsystem:TryGetSequenceCountdown(OutValue) end
function UTakeRecorderSubsystem:StopRecording() end
---@param bOpenSequencer boolean
---@param bShowErrorMessage boolean
function UTakeRecorderSubsystem:StartRecording(bOpenSequencer, bShowErrorMessage) end
---@param InData FTakeRecorderSequenceParameters
function UTakeRecorderSubsystem:SetTargetSequence(InData) end
---@param InNewTakeNumber int32
---@param bEmitChanged boolean
function UTakeRecorderSubsystem:SetTakeNumber(InNewTakeNumber, bEmitChanged) end
---@param InSlateName FString
---@param bEmitChanged boolean
function UTakeRecorderSubsystem:SetSlateName(InSlateName, bEmitChanged) end
---@param InSeconds float
function UTakeRecorderSubsystem:SetSequenceCountdown(InSeconds) end
---@param InClass TSubclassOf<ULevelSequence>
function UTakeRecorderSubsystem:SetPresetTargetRecordClass(InClass) end
---@param InParameters FTakeRecorderParameters
function UTakeRecorderSubsystem:SetGlobalRecordSettings(InParameters) end
function UTakeRecorderSubsystem:SetFrameRateFromTimecode() end
---@param InFrameRate FFrameRate
function UTakeRecorderSubsystem:SetFrameRate(InFrameRate) end
function UTakeRecorderSubsystem:ReviewLastRecording() end
function UTakeRecorderSubsystem:RevertChanges() end
function UTakeRecorderSubsystem:ResetToPendingTake() end
---@param InSource UTakeRecorderSource
function UTakeRecorderSubsystem:RemoveSource(InSource) end
---@param InActor AActor
function UTakeRecorderSubsystem:RemoveActorFromSources(InActor) end
function UTakeRecorderSubsystem:MarkFrame() end
function UTakeRecorderSubsystem:IsReviewing() end
function UTakeRecorderSubsystem:IsRecordingUsingExistingSequence() end
function UTakeRecorderSubsystem:IsRecording() end
function UTakeRecorderSubsystem:IncrementTakeNumber() end
function UTakeRecorderSubsystem:GetTakeRecorderMode() end
function UTakeRecorderSubsystem:GetTakeMetaData() end
function UTakeRecorderSubsystem:GetState() end
function UTakeRecorderSubsystem:GetSources() end
---@param InSource UTakeRecorderSource
function UTakeRecorderSubsystem:GetSourceRecordSettings(InSource) end
---@param InSourceClass TSubclassOf<UTakeRecorderSource>
function UTakeRecorderSubsystem:GetSourceByClass(InSourceClass) end
---@param InSource UTakeRecorderSource
function UTakeRecorderSubsystem:GetSourceActor(InSource) end
---@param InPackagePath FName
function UTakeRecorderSubsystem:GetSlates(InPackagePath) end
function UTakeRecorderSubsystem:GetPresetTargetRecordClass() end
function UTakeRecorderSubsystem:GetPendingTake() end
---@param InSlate FString
---@param OutMaxTake int32
---@param OutNumTakes int32
function UTakeRecorderSubsystem:GetNumberOfTakes(InSlate, OutMaxTake, OutNumTakes) end
---@param InSlate FString
function UTakeRecorderSubsystem:GetNextTakeNumber(InSlate) end
function UTakeRecorderSubsystem:GetLevelSequence() end
function UTakeRecorderSubsystem:GetLastRecordedLevelSequence() end
function UTakeRecorderSubsystem:GetGlobalRecordSettings() end
function UTakeRecorderSubsystem:GetFrameRate() end
function UTakeRecorderSubsystem:GetAllSourcesCopy() end
---@param SettingsType UClass
function UTakeRecorderSubsystem:GetAdditionalSettings(SettingsType) end
function UTakeRecorderSubsystem:ClearSources() end
function UTakeRecorderSubsystem:ClearPendingTake() end
function UTakeRecorderSubsystem:CanReviewLastRecording() end
---@param bShowConfirmMessage boolean
function UTakeRecorderSubsystem:CancelRecording(bShowConfirmMessage) end
---@param InActor AActor
---@param bReduceKeys boolean
---@param bShowProgress boolean
function UTakeRecorderSubsystem:AddSourceForActor(InActor, bReduceKeys, bShowProgress) end
---@param InSourceClass TSubclassOf<UTakeRecorderSource>
function UTakeRecorderSubsystem:AddSource(InSourceClass) end


---@class UTakeRecorderSubsystemImplementation : UObject
---@field TransientPreset UTakePreset
---@field SuppliedLevelSequence ULevelSequence
---@field RecordIntoLevelSequence ULevelSequence
---@field RecordingLevelSequence ULevelSequence
---@field LastRecordedLevelSequence TWeakObjectPtr<ULevelSequence>
---@field TakeMetaData UTakeMetaData
---@field TransientTakeMetaData UTakeMetaData
---@field NamingTokensData UTakeRecorderNamingTokensData
local UTakeRecorderSubsystemImplementation = {}



---@class UTakeRecorderUserSettings : UObject
---@field Settings FTakeRecorderUserParameters
---@field PresetSaveDir FDirectoryPath
---@field LastOpenedPreset TSoftObjectPtr<UTakePreset>
---@field bIsSequenceOpen boolean
---@field bShowUserSettingsOnUI boolean
local UTakeRecorderUserSettings = {}



