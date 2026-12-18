---@meta

---@class FTakeRecorderPropertyTrackSettings
---@field ComponentPath FString
---@field PropertyPath FString
local FTakeRecorderPropertyTrackSettings = {}



---@class FTakeRecorderTrackSettings
---@field MatchingActorClass FSoftClassPath
---@field DefaultPropertyTracks TArray<FTakeRecorderPropertyTrackSettings>
---@field ExcludePropertyTracks TArray<FTakeRecorderPropertyTrackSettings>
local FTakeRecorderTrackSettings = {}



---@class UMovieScene3DAttachTrackRecorder : UMovieSceneTrackRecorder
local UMovieScene3DAttachTrackRecorder = {}


---@class UMovieScene3DTransformTrackRecorder : UMovieSceneTrackRecorder
local UMovieScene3DTransformTrackRecorder = {}


---@class UMovieSceneActorReferenceTrackRecorder : UMovieSceneTrackRecorder
local UMovieSceneActorReferenceTrackRecorder = {}


---@class UMovieSceneAnimationTrackRecorder : UMovieSceneTrackRecorder
local UMovieSceneAnimationTrackRecorder = {}


---@class UMovieSceneAnimationTrackRecorderEditorSettings : UMovieSceneTrackRecorderSettings
---@field AnimationTrackName FText
---@field AnimationAssetName FString
---@field AnimationSubDirectory FString
---@field InterpMode ERichCurveInterpMode
---@field TangentMode ERichCurveTangentMode
---@field bRemoveRootAnimation boolean
---@field bSetRetargetSourceAsset boolean
---@field TimecodeBoneMethod FTimecodeBoneMethod
local UMovieSceneAnimationTrackRecorderEditorSettings = {}



---@class UMovieSceneAnimationTrackRecorderSettings : UMovieSceneAnimationTrackRecorderEditorSettings
local UMovieSceneAnimationTrackRecorderSettings = {}


---@class UMovieSceneParticleTrackRecorder : UMovieSceneTrackRecorder
local UMovieSceneParticleTrackRecorder = {}

---@param Component UParticleSystemComponent
---@param bActivating boolean
function UMovieSceneParticleTrackRecorder:OnTriggered(Component, bActivating) end


---@class UMovieScenePropertyTrackRecorder : UMovieSceneTrackRecorder
local UMovieScenePropertyTrackRecorder = {}


---@class UMovieSceneSpawnTrackRecorder : UMovieSceneTrackRecorder
local UMovieSceneSpawnTrackRecorder = {}


---@class UMovieSceneTrackRecorder : UObject
local UMovieSceneTrackRecorder = {}


---@class UMovieSceneTrackRecorderSettings : UObject
local UMovieSceneTrackRecorderSettings = {}


---@class UMovieSceneVisibilityTrackRecorder : UMovieSceneTrackRecorder
local UMovieSceneVisibilityTrackRecorder = {}


