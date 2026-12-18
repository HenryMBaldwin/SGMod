---@meta

---@class ALevelSequenceActor : AActor
---@field PlaybackSettings FMovieSceneSequencePlaybackSettings
---@field SequencePlayer ULevelSequencePlayer
---@field LevelSequenceAsset ULevelSequence
---@field CameraSettings FLevelSequenceCameraSettings
---@field BurnInOptions ULevelSequenceBurnInOptions
---@field BindingOverrides UMovieSceneBindingOverrides
---@field bAutoPlay boolean
---@field bOverrideInstanceData boolean
---@field bReplicatePlayback boolean
---@field DefaultInstanceData UObject
---@field BurnInInstance ULevelSequenceBurnIn
---@field bShowBurnin boolean
---@field WorldPartitionResolveData FWorldPartitionResolveData
local ALevelSequenceActor = {}

function ALevelSequenceActor:ShowBurnin() end
---@param InSequence ULevelSequence
function ALevelSequenceActor:SetSequence(InSequence) end
---@param ReplicatePlayback boolean
function ALevelSequenceActor:SetReplicatePlayback(ReplicatePlayback) end
---@param BindingTag FName
---@param Actors TArray<AActor>
---@param bAllowBindingsFromAsset boolean
function ALevelSequenceActor:SetBindingByTag(BindingTag, Actors, bAllowBindingsFromAsset) end
---@param Binding FMovieSceneObjectBindingID
---@param Actors TArray<AActor>
---@param bAllowBindingsFromAsset boolean
function ALevelSequenceActor:SetBinding(Binding, Actors, bAllowBindingsFromAsset) end
function ALevelSequenceActor:ResetBindings() end
---@param Binding FMovieSceneObjectBindingID
function ALevelSequenceActor:ResetBinding(Binding) end
---@param Tag FName
---@param Actor AActor
function ALevelSequenceActor:RemoveBindingByTag(Tag, Actor) end
---@param Binding FMovieSceneObjectBindingID
---@param Actor AActor
function ALevelSequenceActor:RemoveBinding(Binding, Actor) end
function ALevelSequenceActor:OnLevelSequenceLoaded__DelegateSignature() end
function ALevelSequenceActor:HideBurnin() end
function ALevelSequenceActor:GetSequencePlayer() end
function ALevelSequenceActor:GetSequence() end
---@param Tag FName
function ALevelSequenceActor:FindNamedBindings(Tag) end
---@param Tag FName
function ALevelSequenceActor:FindNamedBinding(Tag) end
---@param BindingTag FName
---@param Actor AActor
---@param bAllowBindingsFromAsset boolean
function ALevelSequenceActor:AddBindingByTag(BindingTag, Actor, bAllowBindingsFromAsset) end
---@param Binding FMovieSceneObjectBindingID
---@param Actor AActor
---@param bAllowBindingsFromAsset boolean
function ALevelSequenceActor:AddBinding(Binding, Actor, bAllowBindingsFromAsset) end


---@class ALevelSequenceMediaController : AActor
---@field Sequence ALevelSequenceActor
---@field MediaComponent UMediaComponent
---@field ServerStartTimeSeconds float
local ALevelSequenceMediaController = {}

---@param DesyncThresholdSeconds float
function ALevelSequenceMediaController:SynchronizeToServer(DesyncThresholdSeconds) end
function ALevelSequenceMediaController:Play() end
function ALevelSequenceMediaController:OnRep_ServerStartTimeSeconds() end
function ALevelSequenceMediaController:GetSequence() end
function ALevelSequenceMediaController:GetMediaComponent() end


---@class AReplicatedLevelSequenceActor : ALevelSequenceActor
local AReplicatedLevelSequenceActor = {}


---@class FBoundActorProxy
local FBoundActorProxy = {}


---@class FLegacyLazyObjectPtrFragment
---@field LazyObjectId FGuid
local FLegacyLazyObjectPtrFragment = {}



---@class FLevelSequenceAnimSequenceLinkItem
---@field SkelTrackGuid FGuid
---@field PathToAnimSequence FSoftObjectPath
---@field bAutoBake boolean
---@field bExportTransforms boolean
---@field bExportMorphTargets boolean
---@field bExportAttributeCurves boolean
---@field bExportMaterialCurves boolean
---@field bSkipCurvesWithZeroValue boolean
---@field bSetRetargetSourceAsset boolean
---@field Interpolation EAnimInterpolationType
---@field CurveInterpolation ERichCurveInterpMode
---@field bRecordInWorldSpace boolean
---@field bEvaluateAllSkeletalMeshComponents boolean
---@field IncludeAnimationNames TArray<FString>
---@field ExcludeAnimationNames TArray<FString>
---@field bRemoveExcludedCurves boolean
---@field WarmUpFrames FFrameNumber
---@field DelayBeforeStart FFrameNumber
---@field bUseCustomTimeRange boolean
---@field CustomStartFrame FFrameNumber
---@field CustomEndFrame FFrameNumber
---@field CustomDisplayRate FFrameRate
---@field bUseCustomFrameRate boolean
---@field CustomFrameRate FFrameRate
local FLevelSequenceAnimSequenceLinkItem = {}



---@class FLevelSequenceBindingReference
---@field PackageName FString
---@field ExternalObjectPath FSoftObjectPath
---@field ObjectPath FString
local FLevelSequenceBindingReference = {}



---@class FLevelSequenceBindingReferenceArray
---@field References TArray<FLevelSequenceBindingReference>
local FLevelSequenceBindingReferenceArray = {}



---@class FLevelSequenceBindingReferences
---@field BindingIdToReferences TMap<FGuid, FLevelSequenceBindingReferenceArray>
---@field AnimSequenceInstances TSet<FGuid>
---@field PostProcessInstances TSet<FGuid>
local FLevelSequenceBindingReferences = {}



---@class FLevelSequenceCameraSettings
---@field bOverrideAspectRatioAxisConstraint boolean
---@field AspectRatioAxisConstraint EAspectRatioAxisConstraint
local FLevelSequenceCameraSettings = {}



---@class FLevelSequenceLegacyObjectReference
local FLevelSequenceLegacyObjectReference = {}


---@class FLevelSequenceObjectReferenceMap
local FLevelSequenceObjectReferenceMap = {}


---@class FLevelSequencePlayerSnapshot
---@field RootName FString
---@field RootTime FQualifiedFrameTime
---@field SourceTime FQualifiedFrameTime
---@field CurrentShotName FString
---@field CurrentShotLocalTime FQualifiedFrameTime
---@field CurrentShotSourceTime FQualifiedFrameTime
---@field SourceTimecode FString
---@field CameraComponent TSoftObjectPtr<UCameraComponent>
---@field ActiveShot ULevelSequence
---@field ShotID FMovieSceneSequenceID
local FLevelSequencePlayerSnapshot = {}



---@class FUpgradedLevelSequenceBindingReferences : FMovieSceneBindingReferences
local FUpgradedLevelSequenceBindingReferences = {}


---@class UAnimSequenceLevelSequenceLink : UAssetUserData
---@field SkelTrackGuid FGuid
---@field PathToLevelSequence FSoftObjectPath
local UAnimSequenceLevelSequenceLink = {}



---@class UDefaultLevelSequenceInstanceData : UObject
---@field TransformOriginActor AActor
---@field TransformOrigin FTransform
local UDefaultLevelSequenceInstanceData = {}



---@class ULegacyLevelSequenceDirectorBlueprint : UBlueprint
local ULegacyLevelSequenceDirectorBlueprint = {}


---@class ULevelSequence : UMovieSceneSequence
---@field MovieScene UMovieScene
---@field BindingReferences FUpgradedLevelSequenceBindingReferences
---@field DirectorClass UClass
---@field AssetUserData TArray<UAssetUserData>
local ULevelSequence = {}

---@param InClass UClass
function ULevelSequence:RemoveMetaDataByClass(InClass) end
---@param InClass UClass
function ULevelSequence:FindOrAddMetaDataByClass(InClass) end
---@param InClass UClass
function ULevelSequence:FindMetaDataByClass(InClass) end
---@param InMetaData UObject
function ULevelSequence:CopyMetaData(InMetaData) end


---@class ULevelSequenceAnimSequenceLink : UAssetUserData
---@field AnimSequenceLinks TArray<FLevelSequenceAnimSequenceLinkItem>
local ULevelSequenceAnimSequenceLink = {}



---@class ULevelSequenceBurnIn : UUserWidget
---@field FrameInformation FLevelSequencePlayerSnapshot
---@field LevelSequenceActor ALevelSequenceActor
local ULevelSequenceBurnIn = {}

---@param InSettings UObject
function ULevelSequenceBurnIn:SetSettings(InSettings) end
function ULevelSequenceBurnIn:GetSettingsClass() end


---@class ULevelSequenceBurnInInitSettings : UObject
local ULevelSequenceBurnInInitSettings = {}


---@class ULevelSequenceBurnInOptions : UObject
---@field bUseBurnIn boolean
---@field BurnInClass FSoftClassPath
---@field Settings ULevelSequenceBurnInInitSettings
local ULevelSequenceBurnInOptions = {}

---@param InBurnInClass FSoftClassPath
function ULevelSequenceBurnInOptions:SetBurnIn(InBurnInClass) end


---@class ULevelSequenceDirector : UObject
---@field SubSequenceID int32
---@field WeakLinker TWeakObjectPtr<UMovieSceneEntitySystemLinker>
---@field InstanceID uint16
---@field InstanceSerial uint16
---@field Player ULevelSequencePlayer
---@field MovieScenePlayerIndex int32
local ULevelSequenceDirector = {}

function ULevelSequenceDirector:OnCreated() end
function ULevelSequenceDirector:GetSequenceCustomClock() end
function ULevelSequenceDirector:GetSequence() end
function ULevelSequenceDirector:GetRootSequenceTime() end
function ULevelSequenceDirector:GetRootSequenceCustomClock() end
function ULevelSequenceDirector:GetCurrentTime() end
---@param ObjectBinding FMovieSceneObjectBindingID
function ULevelSequenceDirector:GetBoundObjects(ObjectBinding) end
---@param ObjectBinding FMovieSceneObjectBindingID
function ULevelSequenceDirector:GetBoundObject(ObjectBinding) end
---@param ObjectBinding FMovieSceneObjectBindingID
function ULevelSequenceDirector:GetBoundActors(ObjectBinding) end
---@param ObjectBinding FMovieSceneObjectBindingID
function ULevelSequenceDirector:GetBoundActor(ObjectBinding) end


---@class ULevelSequencePlayer : UMovieSceneSequencePlayer
---@field OnCameraCut FLevelSequencePlayerOnCameraCut
local ULevelSequencePlayer = {}

function ULevelSequencePlayer:GetActiveCameraComponent() end
---@param WorldContextObject UObject
---@param LevelSequence ULevelSequence
---@param Settings FMovieSceneSequencePlaybackSettings
---@param OutActor ALevelSequenceActor
function ULevelSequencePlayer:CreateLevelSequencePlayer(WorldContextObject, LevelSequence, Settings, OutActor) end


---@class ULevelSequenceProjectSettings : UDeveloperSettings
---@field bDefaultLockEngineToDisplayRate boolean
---@field DefaultDisplayRate FString
---@field DefaultTickResolution FString
---@field DefaultClockSource EUpdateClockSource
local ULevelSequenceProjectSettings = {}



---@class ULevelSequenceShotMetaDataLibrary : UBlueprintFunctionLibrary
local ULevelSequenceShotMetaDataLibrary = {}

---@param InLevelSequence ULevelSequence
---@param bInIsSubSequence boolean
function ULevelSequenceShotMetaDataLibrary:SetIsSubSequence(InLevelSequence, bInIsSubSequence) end
---@param InLevelSequence ULevelSequence
---@param bInIsRecorded boolean
function ULevelSequenceShotMetaDataLibrary:SetIsRecorded(InLevelSequence, bInIsRecorded) end
---@param InLevelSequence ULevelSequence
---@param bInIsNoGood boolean
function ULevelSequenceShotMetaDataLibrary:SetIsNoGood(InLevelSequence, bInIsNoGood) end
---@param InLevelSequence ULevelSequence
---@param bInIsFlagged boolean
function ULevelSequenceShotMetaDataLibrary:SetIsFlagged(InLevelSequence, bInIsFlagged) end
---@param InLevelSequence ULevelSequence
---@param InFavoriteRating int32
function ULevelSequenceShotMetaDataLibrary:SetFavoriteRating(InLevelSequence, InFavoriteRating) end
---@param InAssetData FAssetData
function ULevelSequenceShotMetaDataLibrary:HasIsSubSequenceByAssetData(InAssetData) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:HasIsSubSequence(InLevelSequence) end
---@param InAssetData FAssetData
function ULevelSequenceShotMetaDataLibrary:HasIsRecordedByAssetData(InAssetData) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:HasIsRecorded(InLevelSequence) end
---@param InAssetData FAssetData
function ULevelSequenceShotMetaDataLibrary:HasIsNoGoodByAssetData(InAssetData) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:HasIsNoGood(InLevelSequence) end
---@param InAssetData FAssetData
function ULevelSequenceShotMetaDataLibrary:HasIsFlaggedByAssetData(InAssetData) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:HasIsFlagged(InLevelSequence) end
---@param InAssetData FAssetData
function ULevelSequenceShotMetaDataLibrary:HasFavoriteRatingByAssetData(InAssetData) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:HasFavoriteRating(InLevelSequence) end
---@param InAssetData FAssetData
---@param bOutIsSubSequence boolean
function ULevelSequenceShotMetaDataLibrary:GetIsSubSequenceByAssetData(InAssetData, bOutIsSubSequence) end
function ULevelSequenceShotMetaDataLibrary:GetIsSubSequenceAssetTag() end
---@param InLevelSequence ULevelSequence
---@param bOutIsSubSequence boolean
function ULevelSequenceShotMetaDataLibrary:GetIsSubSequence(InLevelSequence, bOutIsSubSequence) end
---@param InAssetData FAssetData
---@param bOutIsRecorded boolean
function ULevelSequenceShotMetaDataLibrary:GetIsRecordedByAssetData(InAssetData, bOutIsRecorded) end
function ULevelSequenceShotMetaDataLibrary:GetIsRecordedAssetTag() end
---@param InLevelSequence ULevelSequence
---@param bOutIsRecorded boolean
function ULevelSequenceShotMetaDataLibrary:GetIsRecorded(InLevelSequence, bOutIsRecorded) end
---@param InAssetData FAssetData
---@param bOutNoGood boolean
function ULevelSequenceShotMetaDataLibrary:GetIsNoGoodByAssetData(InAssetData, bOutNoGood) end
function ULevelSequenceShotMetaDataLibrary:GetIsNoGoodAssetTag() end
---@param InLevelSequence ULevelSequence
---@param bOutNoGood boolean
function ULevelSequenceShotMetaDataLibrary:GetIsNoGood(InLevelSequence, bOutNoGood) end
---@param InAssetData FAssetData
---@param bOutIsFlagged boolean
function ULevelSequenceShotMetaDataLibrary:GetIsFlaggedByAssetData(InAssetData, bOutIsFlagged) end
function ULevelSequenceShotMetaDataLibrary:GetIsFlaggedAssetTag() end
---@param InLevelSequence ULevelSequence
---@param bOutIsFlagged boolean
function ULevelSequenceShotMetaDataLibrary:GetIsFlagged(InLevelSequence, bOutIsFlagged) end
---@param InAssetData FAssetData
---@param OutFavoriteRating int32
function ULevelSequenceShotMetaDataLibrary:GetFavoriteRatingByAssetData(InAssetData, OutFavoriteRating) end
function ULevelSequenceShotMetaDataLibrary:GetFavoriteRatingAssetTag() end
---@param InLevelSequence ULevelSequence
---@param OutFavoriteRating int32
function ULevelSequenceShotMetaDataLibrary:GetFavoriteRating(InLevelSequence, OutFavoriteRating) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:ClearIsSubSequence(InLevelSequence) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:ClearIsRecorded(InLevelSequence) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:ClearIsNoGood(InLevelSequence) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:ClearIsFlagged(InLevelSequence) end
---@param InLevelSequence ULevelSequence
function ULevelSequenceShotMetaDataLibrary:ClearFavoriteRating(InLevelSequence) end


