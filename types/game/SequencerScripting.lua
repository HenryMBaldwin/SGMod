---@meta

---@class FSequencerScriptingRange
---@field bHasStart boolean
---@field bHasEnd boolean
---@field InclusiveStart int32
---@field ExclusiveEnd int32
---@field InternalRate FFrameRate
local FSequencerScriptingRange = {}



---@class UMovieSceneBindingExtensions : UBlueprintFunctionLibrary
local UMovieSceneBindingExtensions = {}

---@param InBinding FMovieSceneBindingProxy
---@param SpawnableBindingID FMovieSceneObjectBindingID
function UMovieSceneBindingExtensions:SetSpawnableBindingID(InBinding, SpawnableBindingID) end
---@param InBinding FMovieSceneBindingProxy
---@param SortingOrder int32
function UMovieSceneBindingExtensions:SetSortingOrder(InBinding, SortingOrder) end
---@param InBinding FMovieSceneBindingProxy
---@param InParentBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:SetParent(InBinding, InParentBinding) end
---@param InBinding FMovieSceneBindingProxy
---@param InName FString
function UMovieSceneBindingExtensions:SetName(InBinding, InName) end
---@param InBinding FMovieSceneBindingProxy
---@param InDisplayName FText
function UMovieSceneBindingExtensions:SetDisplayName(InBinding, InDisplayName) end
---@param InBinding FMovieSceneBindingProxy
---@param TrackToRemove UMovieSceneTrack
function UMovieSceneBindingExtensions:RemoveTrack(InBinding, TrackToRemove) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:Remove(InBinding) end
---@param A FMovieSceneBindingProxy
---@param B FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:NotEqual_MovieSceneBindingProxy(A, B) end
---@param SourceBindingId FMovieSceneBindingProxy
---@param DestinationBindingId FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:MoveBindingContents(SourceBindingId, DestinationBindingId) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:IsValid(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetTracks(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetSortingOrder(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetPossessedObjectClass(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetParent(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetObjectTemplate(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetName(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetId(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetDisplayName(InBinding) end
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:GetChildPossessables(InBinding) end
---@param InBinding FMovieSceneBindingProxy
---@param TrackType TSubclassOf<UMovieSceneTrack>
function UMovieSceneBindingExtensions:FindTracksByType(InBinding, TrackType) end
---@param InBinding FMovieSceneBindingProxy
---@param TrackType TSubclassOf<UMovieSceneTrack>
function UMovieSceneBindingExtensions:FindTracksByExactType(InBinding, TrackType) end
---@param A FMovieSceneBindingProxy
---@param B FMovieSceneBindingProxy
function UMovieSceneBindingExtensions:EqualEqual_MovieSceneBindingProxy(A, B) end
---@param InBinding FMovieSceneBindingProxy
---@param TrackType TSubclassOf<UMovieSceneTrack>
function UMovieSceneBindingExtensions:AddTrack(InBinding, TrackType) end


---@class UMovieSceneBindingTagExtensions : UBlueprintFunctionLibrary
local UMovieSceneBindingTagExtensions = {}

---@param Binding FMovieSceneBindingProxy
---@param TagName FName
function UMovieSceneBindingTagExtensions:UntagBinding(Binding, TagName) end
---@param Binding FMovieSceneBindingProxy
---@param TagName FName
function UMovieSceneBindingTagExtensions:TagBinding(Binding, TagName) end
---@param Sequence UMovieSceneSequence
---@param TagName FName
function UMovieSceneBindingTagExtensions:RemoveBindingTag(Sequence, TagName) end
---@param Binding FMovieSceneBindingProxy
function UMovieSceneBindingTagExtensions:GetBindingTags(Binding) end
---@param Sequence UMovieSceneSequence
function UMovieSceneBindingTagExtensions:GetAllBindingTags(Sequence) end


---@class UMovieSceneConditionExtensions : UBlueprintFunctionLibrary
local UMovieSceneConditionExtensions = {}

---@param Track UMovieSceneTrack
---@param RowIndex int32
---@param ConditionClass TSubclassOf<UMovieSceneCondition>
function UMovieSceneConditionExtensions:SetTrackRowCondition(Track, RowIndex, ConditionClass) end
---@param Track UMovieSceneTrack
---@param ConditionClass TSubclassOf<UMovieSceneCondition>
function UMovieSceneConditionExtensions:SetTrackCondition(Track, ConditionClass) end
---@param Section UMovieSceneSection
---@param ConditionClass TSubclassOf<UMovieSceneCondition>
function UMovieSceneConditionExtensions:SetSectionCondition(Section, ConditionClass) end
---@param Track UMovieSceneTrack
---@param RowIndex int32
function UMovieSceneConditionExtensions:GetTrackRowCondition(Track, RowIndex) end
---@param Track UMovieSceneTrack
function UMovieSceneConditionExtensions:GetTrackCondition(Track) end
---@param Section UMovieSceneSection
function UMovieSceneConditionExtensions:GetSectionCondition(Section) end
---@param Track UMovieSceneTrack
---@param RowIndex int32
function UMovieSceneConditionExtensions:ClearTrackRowCondition(Track, RowIndex) end
---@param Track UMovieSceneTrack
function UMovieSceneConditionExtensions:ClearTrackCondition(Track) end
---@param Section UMovieSceneSection
function UMovieSceneConditionExtensions:ClearSectionCondition(Section) end


---@class UMovieSceneDoubleVectorTrackExtensions : UBlueprintFunctionLibrary
local UMovieSceneDoubleVectorTrackExtensions = {}

---@param Track UMovieSceneDoubleVectorTrack
---@param InNumChannelsUsed int32
function UMovieSceneDoubleVectorTrackExtensions:SetNumChannelsUsed(Track, InNumChannelsUsed) end
---@param Track UMovieSceneDoubleVectorTrack
function UMovieSceneDoubleVectorTrackExtensions:GetNumChannelsUsed(Track) end


---@class UMovieSceneEventTrackExtensions : UBlueprintFunctionLibrary
local UMovieSceneEventTrackExtensions = {}

---@param EventKey FMovieSceneEvent
function UMovieSceneEventTrackExtensions:GetBoundObjectPropertyClass(EventKey) end
---@param InTrack UMovieSceneEventTrack
function UMovieSceneEventTrackExtensions:AddEventTriggerSection(InTrack) end
---@param InTrack UMovieSceneEventTrack
function UMovieSceneEventTrackExtensions:AddEventRepeaterSection(InTrack) end


---@class UMovieSceneFloatVectorTrackExtensions : UBlueprintFunctionLibrary
local UMovieSceneFloatVectorTrackExtensions = {}

---@param Track UMovieSceneFloatVectorTrack
---@param InNumChannelsUsed int32
function UMovieSceneFloatVectorTrackExtensions:SetNumChannelsUsed(Track, InNumChannelsUsed) end
---@param Track UMovieSceneFloatVectorTrack
function UMovieSceneFloatVectorTrackExtensions:GetNumChannelsUsed(Track) end


---@class UMovieSceneFolderExtensions : UBlueprintFunctionLibrary
local UMovieSceneFolderExtensions = {}

---@param Folder UMovieSceneFolder
---@param InFolderName FName
function UMovieSceneFolderExtensions:SetFolderName(Folder, InFolderName) end
---@param Folder UMovieSceneFolder
---@param InFolderColor FColor
function UMovieSceneFolderExtensions:SetFolderColor(Folder, InFolderColor) end
---@param Folder UMovieSceneFolder
---@param InTrack UMovieSceneTrack
function UMovieSceneFolderExtensions:RemoveChildTrack(Folder, InTrack) end
---@param Folder UMovieSceneFolder
---@param InObjectBinding FMovieSceneBindingProxy
function UMovieSceneFolderExtensions:RemoveChildObjectBinding(Folder, InObjectBinding) end
---@param TargetFolder UMovieSceneFolder
---@param FolderToRemove UMovieSceneFolder
function UMovieSceneFolderExtensions:RemoveChildFolder(TargetFolder, FolderToRemove) end
---@param Folder UMovieSceneFolder
function UMovieSceneFolderExtensions:GetFolderName(Folder) end
---@param Folder UMovieSceneFolder
function UMovieSceneFolderExtensions:GetFolderColor(Folder) end
---@param Folder UMovieSceneFolder
function UMovieSceneFolderExtensions:GetChildTracks(Folder) end
---@param Folder UMovieSceneFolder
function UMovieSceneFolderExtensions:GetChildObjectBindings(Folder) end
---@param Folder UMovieSceneFolder
function UMovieSceneFolderExtensions:GetChildFolders(Folder) end
---@param Folder UMovieSceneFolder
---@param InTrack UMovieSceneTrack
function UMovieSceneFolderExtensions:AddChildTrack(Folder, InTrack) end
---@param Folder UMovieSceneFolder
---@param InObjectBinding FMovieSceneBindingProxy
function UMovieSceneFolderExtensions:AddChildObjectBinding(Folder, InObjectBinding) end
---@param TargetFolder UMovieSceneFolder
---@param FolderToAdd UMovieSceneFolder
function UMovieSceneFolderExtensions:AddChildFolder(TargetFolder, FolderToAdd) end


---@class UMovieSceneMaterialTrackExtensions : UBlueprintFunctionLibrary
local UMovieSceneMaterialTrackExtensions = {}

---@param Track UMovieSceneComponentMaterialTrack
---@param MaterialInfo FComponentMaterialInfo
function UMovieSceneMaterialTrackExtensions:SetMaterialInfo(Track, MaterialInfo) end
---@param Track UMovieSceneComponentMaterialTrack
---@param MaterialIndex int32
function UMovieSceneMaterialTrackExtensions:SetMaterialIndex(Track, MaterialIndex) end
---@param Track UMovieSceneComponentMaterialTrack
function UMovieSceneMaterialTrackExtensions:GetMaterialInfo(Track) end
---@param Track UMovieSceneComponentMaterialTrack
function UMovieSceneMaterialTrackExtensions:GetMaterialIndex(Track) end


---@class UMovieScenePrimitiveMaterialTrackExtensions : UBlueprintFunctionLibrary
local UMovieScenePrimitiveMaterialTrackExtensions = {}

---@param Track UMovieScenePrimitiveMaterialTrack
---@param MaterialInfo FComponentMaterialInfo
function UMovieScenePrimitiveMaterialTrackExtensions:SetMaterialInfo(Track, MaterialInfo) end
---@param Track UMovieScenePrimitiveMaterialTrack
---@param MaterialIndex int32
function UMovieScenePrimitiveMaterialTrackExtensions:SetMaterialIndex(Track, MaterialIndex) end
---@param Track UMovieScenePrimitiveMaterialTrack
function UMovieScenePrimitiveMaterialTrackExtensions:GetMaterialInfo(Track) end
---@param Track UMovieScenePrimitiveMaterialTrack
function UMovieScenePrimitiveMaterialTrackExtensions:GetMaterialIndex(Track) end


---@class UMovieScenePropertyTrackExtensions : UBlueprintFunctionLibrary
local UMovieScenePropertyTrackExtensions = {}

---@param Track UMovieScenePropertyTrack
---@param InPropertyName FName
---@param InPropertyPath FString
function UMovieScenePropertyTrackExtensions:SetPropertyNameAndPath(Track, InPropertyName, InPropertyPath) end
---@param Track UMovieSceneObjectPropertyTrack
---@param PropertyClass UClass
---@param bInClassProperty boolean
function UMovieScenePropertyTrackExtensions:SetObjectPropertyClass(Track, PropertyClass, bInClassProperty) end
---@param Track UMovieSceneByteTrack
---@param InEnum UEnum
function UMovieScenePropertyTrackExtensions:SetByteTrackEnum(Track, InEnum) end
---@param Track UMovieScenePropertyTrack
function UMovieScenePropertyTrackExtensions:GetUniqueTrackName(Track) end
---@param Track UMovieScenePropertyTrack
function UMovieScenePropertyTrackExtensions:GetPropertyPath(Track) end
---@param Track UMovieScenePropertyTrack
function UMovieScenePropertyTrackExtensions:GetPropertyName(Track) end
---@param Track UMovieSceneObjectPropertyTrack
function UMovieScenePropertyTrackExtensions:GetObjectPropertyClass(Track) end
---@param Track UMovieSceneByteTrack
function UMovieScenePropertyTrackExtensions:GetByteTrackEnum(Track) end


---@class UMovieSceneScriptingActorReferenceChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingActorReferenceChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingActorReferenceChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InDefaultValue FMovieSceneObjectBindingID
function UMovieSceneScriptingActorReferenceChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingActorReferenceChannel:RemoveKey(Key) end
function UMovieSceneScriptingActorReferenceChannel:RemoveDefault() end
function UMovieSceneScriptingActorReferenceChannel:HasDefault() end
---@param Indices TArray<int32>
function UMovieSceneScriptingActorReferenceChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingActorReferenceChannel:GetKeys() end
function UMovieSceneScriptingActorReferenceChannel:GetDefault() end
---@param InTime FFrameNumber
---@param NewValue FMovieSceneObjectBindingID
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingActorReferenceChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit) end


---@class UMovieSceneScriptingActorReferenceKey : UMovieSceneScriptingKey
local UMovieSceneScriptingActorReferenceKey = {}

---@param InNewValue FMovieSceneObjectBindingID
function UMovieSceneScriptingActorReferenceKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingActorReferenceKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingActorReferenceKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingActorReferenceKey:GetTime(TimeUnit) end


---@class UMovieSceneScriptingActualFloatKey : UMovieSceneScriptingFloatKey
local UMovieSceneScriptingActualFloatKey = {}


---@class UMovieSceneScriptingBoolChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingBoolChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingBoolChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InDefaultValue boolean
function UMovieSceneScriptingBoolChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingBoolChannel:RemoveKey(Key) end
function UMovieSceneScriptingBoolChannel:RemoveDefault() end
function UMovieSceneScriptingBoolChannel:HasDefault() end
function UMovieSceneScriptingBoolChannel:GetNumKeys() end
---@param Indices TArray<int32>
function UMovieSceneScriptingBoolChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingBoolChannel:GetKeys() end
function UMovieSceneScriptingBoolChannel:GetDefault() end
---@param Range FSequencerScriptingRange
---@param FrameRate FFrameRate
function UMovieSceneScriptingBoolChannel:EvaluateKeys(Range, FrameRate) end
function UMovieSceneScriptingBoolChannel:ComputeEffectiveRange() end
---@param InTime FFrameNumber
---@param NewValue boolean
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingBoolChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit) end


---@class UMovieSceneScriptingBoolKey : UMovieSceneScriptingKey
local UMovieSceneScriptingBoolKey = {}

---@param InNewValue boolean
function UMovieSceneScriptingBoolKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingBoolKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingBoolKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingBoolKey:GetTime(TimeUnit) end


---@class UMovieSceneScriptingByteChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingByteChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingByteChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InDefaultValue uint8
function UMovieSceneScriptingByteChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingByteChannel:RemoveKey(Key) end
function UMovieSceneScriptingByteChannel:RemoveDefault() end
function UMovieSceneScriptingByteChannel:HasDefault() end
---@param Indices TArray<int32>
function UMovieSceneScriptingByteChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingByteChannel:GetKeys() end
function UMovieSceneScriptingByteChannel:GetDefault() end
---@param InTime FFrameNumber
---@param NewValue uint8
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
---@param InInterpolation EMovieSceneKeyInterpolation
function UMovieSceneScriptingByteChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit, InInterpolation) end


---@class UMovieSceneScriptingByteKey : UMovieSceneScriptingKey
local UMovieSceneScriptingByteKey = {}

---@param InNewValue uint8
function UMovieSceneScriptingByteKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingByteKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingByteKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingByteKey:GetTime(TimeUnit) end


---@class UMovieSceneScriptingChannel : UObject
---@field ChannelName FName
local UMovieSceneScriptingChannel = {}



---@class UMovieSceneScriptingDoubleAsFloatKey : UMovieSceneScriptingFloatKey
local UMovieSceneScriptingDoubleAsFloatKey = {}


---@class UMovieSceneScriptingDoubleChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingDoubleChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingDoubleChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InExtrapolation ERichCurveExtrapolation
function UMovieSceneScriptingDoubleChannel:SetPreInfinityExtrapolation(InExtrapolation) end
---@param InExtrapolation ERichCurveExtrapolation
function UMovieSceneScriptingDoubleChannel:SetPostInfinityExtrapolation(InExtrapolation) end
---@param InDefaultValue double
function UMovieSceneScriptingDoubleChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingDoubleChannel:RemoveKey(Key) end
function UMovieSceneScriptingDoubleChannel:RemoveDefault() end
function UMovieSceneScriptingDoubleChannel:HasDefault() end
function UMovieSceneScriptingDoubleChannel:GetPreInfinityExtrapolation() end
function UMovieSceneScriptingDoubleChannel:GetPostInfinityExtrapolation() end
function UMovieSceneScriptingDoubleChannel:GetNumKeys() end
---@param Indices TArray<int32>
function UMovieSceneScriptingDoubleChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingDoubleChannel:GetKeys() end
function UMovieSceneScriptingDoubleChannel:GetDefault() end
---@param Range FSequencerScriptingRange
---@param FrameRate FFrameRate
function UMovieSceneScriptingDoubleChannel:EvaluateKeys(Range, FrameRate) end
function UMovieSceneScriptingDoubleChannel:ComputeEffectiveRange() end
---@param InTime FFrameNumber
---@param NewValue double
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
---@param InInterpolation EMovieSceneKeyInterpolation
function UMovieSceneScriptingDoubleChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit, InInterpolation) end


---@class UMovieSceneScriptingDoubleKey : UMovieSceneScriptingKey
local UMovieSceneScriptingDoubleKey = {}

---@param InNewValue double
function UMovieSceneScriptingDoubleKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingDoubleKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
---@param InNewValue ERichCurveTangentWeightMode
function UMovieSceneScriptingDoubleKey:SetTangentWeightMode(InNewValue) end
---@param InNewValue ERichCurveTangentMode
function UMovieSceneScriptingDoubleKey:SetTangentMode(InNewValue) end
---@param InNewValue float
function UMovieSceneScriptingDoubleKey:SetLeaveTangentWeight(InNewValue) end
---@param InNewValue float
function UMovieSceneScriptingDoubleKey:SetLeaveTangent(InNewValue) end
---@param InNewValue ERichCurveInterpMode
function UMovieSceneScriptingDoubleKey:SetInterpolationMode(InNewValue) end
---@param InNewValue float
function UMovieSceneScriptingDoubleKey:SetArriveTangentWeight(InNewValue) end
---@param InNewValue float
function UMovieSceneScriptingDoubleKey:SetArriveTangent(InNewValue) end
function UMovieSceneScriptingDoubleKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingDoubleKey:GetTime(TimeUnit) end
function UMovieSceneScriptingDoubleKey:GetTangentWeightMode() end
function UMovieSceneScriptingDoubleKey:GetTangentMode() end
function UMovieSceneScriptingDoubleKey:GetLeaveTangentWeight() end
function UMovieSceneScriptingDoubleKey:GetLeaveTangent() end
function UMovieSceneScriptingDoubleKey:GetInterpolationMode() end
function UMovieSceneScriptingDoubleKey:GetArriveTangentWeight() end
function UMovieSceneScriptingDoubleKey:GetArriveTangent() end


---@class UMovieSceneScriptingEventChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingEventChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingEventChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingEventChannel:RemoveKey(Key) end
---@param Indices TArray<int32>
function UMovieSceneScriptingEventChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingEventChannel:GetKeys() end
---@param InTime FFrameNumber
---@param NewValue FMovieSceneEvent
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingEventChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit) end


---@class UMovieSceneScriptingEventKey : UMovieSceneScriptingKey
local UMovieSceneScriptingEventKey = {}

---@param InNewValue FMovieSceneEvent
function UMovieSceneScriptingEventKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingEventKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingEventKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingEventKey:GetTime(TimeUnit) end


---@class UMovieSceneScriptingFloatChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingFloatChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingFloatChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InExtrapolation ERichCurveExtrapolation
function UMovieSceneScriptingFloatChannel:SetPreInfinityExtrapolation(InExtrapolation) end
---@param InExtrapolation ERichCurveExtrapolation
function UMovieSceneScriptingFloatChannel:SetPostInfinityExtrapolation(InExtrapolation) end
---@param InDefaultValue float
function UMovieSceneScriptingFloatChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingFloatChannel:RemoveKey(Key) end
function UMovieSceneScriptingFloatChannel:RemoveDefault() end
function UMovieSceneScriptingFloatChannel:HasDefault() end
function UMovieSceneScriptingFloatChannel:GetPreInfinityExtrapolation() end
function UMovieSceneScriptingFloatChannel:GetPostInfinityExtrapolation() end
function UMovieSceneScriptingFloatChannel:GetNumKeys() end
---@param Indices TArray<int32>
function UMovieSceneScriptingFloatChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingFloatChannel:GetKeys() end
function UMovieSceneScriptingFloatChannel:GetDefault() end
---@param Range FSequencerScriptingRange
---@param FrameRate FFrameRate
function UMovieSceneScriptingFloatChannel:EvaluateKeys(Range, FrameRate) end
function UMovieSceneScriptingFloatChannel:ComputeEffectiveRange() end
---@param InTime FFrameNumber
---@param NewValue float
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
---@param InInterpolation EMovieSceneKeyInterpolation
function UMovieSceneScriptingFloatChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit, InInterpolation) end


---@class UMovieSceneScriptingFloatKey : UMovieSceneScriptingKey
local UMovieSceneScriptingFloatKey = {}

---@param InNewValue float
function UMovieSceneScriptingFloatKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingFloatKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
---@param InNewValue ERichCurveTangentWeightMode
function UMovieSceneScriptingFloatKey:SetTangentWeightMode(InNewValue) end
---@param InNewValue ERichCurveTangentMode
function UMovieSceneScriptingFloatKey:SetTangentMode(InNewValue) end
---@param InNewValue float
function UMovieSceneScriptingFloatKey:SetLeaveTangentWeight(InNewValue) end
---@param InNewValue float
function UMovieSceneScriptingFloatKey:SetLeaveTangent(InNewValue) end
---@param InNewValue ERichCurveInterpMode
function UMovieSceneScriptingFloatKey:SetInterpolationMode(InNewValue) end
---@param InNewValue float
function UMovieSceneScriptingFloatKey:SetArriveTangentWeight(InNewValue) end
---@param InNewValue float
function UMovieSceneScriptingFloatKey:SetArriveTangent(InNewValue) end
function UMovieSceneScriptingFloatKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingFloatKey:GetTime(TimeUnit) end
function UMovieSceneScriptingFloatKey:GetTangentWeightMode() end
function UMovieSceneScriptingFloatKey:GetTangentMode() end
function UMovieSceneScriptingFloatKey:GetLeaveTangentWeight() end
function UMovieSceneScriptingFloatKey:GetLeaveTangent() end
function UMovieSceneScriptingFloatKey:GetInterpolationMode() end
function UMovieSceneScriptingFloatKey:GetArriveTangentWeight() end
function UMovieSceneScriptingFloatKey:GetArriveTangent() end


---@class UMovieSceneScriptingIntegerChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingIntegerChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingIntegerChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param bInInterpolateLinearKeys boolean
function UMovieSceneScriptingIntegerChannel:SetInterpolateLinearKeys(bInInterpolateLinearKeys) end
---@param InDefaultValue int32
function UMovieSceneScriptingIntegerChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingIntegerChannel:RemoveKey(Key) end
function UMovieSceneScriptingIntegerChannel:RemoveDefault() end
function UMovieSceneScriptingIntegerChannel:HasDefault() end
function UMovieSceneScriptingIntegerChannel:GetNumKeys() end
---@param Indices TArray<int32>
function UMovieSceneScriptingIntegerChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingIntegerChannel:GetKeys() end
function UMovieSceneScriptingIntegerChannel:GetInterpolateLinearKeys() end
function UMovieSceneScriptingIntegerChannel:GetDefault() end
---@param Range FSequencerScriptingRange
---@param FrameRate FFrameRate
function UMovieSceneScriptingIntegerChannel:EvaluateKeys(Range, FrameRate) end
---@param InTime FFrameNumber
---@param NewValue int32
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingIntegerChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit) end


---@class UMovieSceneScriptingIntegerKey : UMovieSceneScriptingKey
local UMovieSceneScriptingIntegerKey = {}

---@param InNewValue int32
function UMovieSceneScriptingIntegerKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingIntegerKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingIntegerKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingIntegerKey:GetTime(TimeUnit) end


---@class UMovieSceneScriptingKey : UObject
local UMovieSceneScriptingKey = {}


---@class UMovieSceneScriptingObjectPathChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingObjectPathChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingObjectPathChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InDefaultValue UObject
function UMovieSceneScriptingObjectPathChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingObjectPathChannel:RemoveKey(Key) end
function UMovieSceneScriptingObjectPathChannel:RemoveDefault() end
function UMovieSceneScriptingObjectPathChannel:HasDefault() end
---@param Indices TArray<int32>
function UMovieSceneScriptingObjectPathChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingObjectPathChannel:GetKeys() end
function UMovieSceneScriptingObjectPathChannel:GetDefault() end
---@param InTime FFrameNumber
---@param NewValue UObject
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingObjectPathChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit) end


---@class UMovieSceneScriptingObjectPathKey : UMovieSceneScriptingKey
local UMovieSceneScriptingObjectPathKey = {}

---@param InNewValue UObject
function UMovieSceneScriptingObjectPathKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingObjectPathKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingObjectPathKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingObjectPathKey:GetTime(TimeUnit) end


---@class UMovieSceneScriptingParticleChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingParticleChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingParticleChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InDefaultValue EParticleKey
function UMovieSceneScriptingParticleChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingParticleChannel:RemoveKey(Key) end
function UMovieSceneScriptingParticleChannel:RemoveDefault() end
function UMovieSceneScriptingParticleChannel:HasDefault() end
function UMovieSceneScriptingParticleChannel:GetNumKeys() end
---@param Indices TArray<int32>
function UMovieSceneScriptingParticleChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingParticleChannel:GetKeys() end
function UMovieSceneScriptingParticleChannel:GetDefault() end
---@param Range FSequencerScriptingRange
---@param FrameRate FFrameRate
function UMovieSceneScriptingParticleChannel:EvaluateKeys(Range, FrameRate) end
function UMovieSceneScriptingParticleChannel:ComputeEffectiveRange() end
---@param InTime FFrameNumber
---@param NewParticleValue EParticleKey
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingParticleChannel:AddKey(InTime, NewParticleValue, SubFrame, TimeUnit) end


---@class UMovieSceneScriptingParticleKey : UMovieSceneScriptingKey
local UMovieSceneScriptingParticleKey = {}

---@param InNewValue EParticleKey
function UMovieSceneScriptingParticleKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingParticleKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingParticleKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingParticleKey:GetTime(TimeUnit) end


---@class UMovieSceneScriptingStringChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingStringChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingStringChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InDefaultValue FString
function UMovieSceneScriptingStringChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingStringChannel:RemoveKey(Key) end
function UMovieSceneScriptingStringChannel:RemoveDefault() end
function UMovieSceneScriptingStringChannel:HasDefault() end
---@param Indices TArray<int32>
function UMovieSceneScriptingStringChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingStringChannel:GetKeys() end
function UMovieSceneScriptingStringChannel:GetDefault() end
---@param InTime FFrameNumber
---@param NewValue FString
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingStringChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit) end


---@class UMovieSceneScriptingStringKey : UMovieSceneScriptingKey
local UMovieSceneScriptingStringKey = {}

---@param InNewValue FString
function UMovieSceneScriptingStringKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingStringKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingStringKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingStringKey:GetTime(TimeUnit) end


---@class UMovieSceneScriptingTextChannel : UMovieSceneScriptingChannel
local UMovieSceneScriptingTextChannel = {}

---@param OffsetFrame FFrameNumber
---@param Scale double
---@param PivotFrame FFrameNumber
---@param ScriptingRange FSequencerScriptingRange
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingTextChannel:Transform(OffsetFrame, Scale, PivotFrame, ScriptingRange, TimeUnit) end
---@param InDefaultValue FText
function UMovieSceneScriptingTextChannel:SetDefault(InDefaultValue) end
---@param Key UMovieSceneScriptingKey
function UMovieSceneScriptingTextChannel:RemoveKey(Key) end
function UMovieSceneScriptingTextChannel:RemoveDefault() end
function UMovieSceneScriptingTextChannel:HasDefault() end
---@param Indices TArray<int32>
function UMovieSceneScriptingTextChannel:GetKeysByIndex(Indices) end
function UMovieSceneScriptingTextChannel:GetKeys() end
function UMovieSceneScriptingTextChannel:GetDefault() end
---@param InTime FFrameNumber
---@param NewValue FText
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingTextChannel:AddKey(InTime, NewValue, SubFrame, TimeUnit) end


---@class UMovieSceneScriptingTextKey : UMovieSceneScriptingKey
local UMovieSceneScriptingTextKey = {}

---@param InNewValue FText
function UMovieSceneScriptingTextKey:SetValue(InNewValue) end
---@param NewFrameNumber FFrameNumber
---@param SubFrame float
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingTextKey:SetTime(NewFrameNumber, SubFrame, TimeUnit) end
function UMovieSceneScriptingTextKey:GetValue() end
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneScriptingTextKey:GetTime(TimeUnit) end


---@class UMovieSceneSectionEasingExtensions : UBlueprintFunctionLibrary
local UMovieSceneSectionEasingExtensions = {}

---@param Section UMovieSceneSection
---@param InDuration int32
function UMovieSceneSectionEasingExtensions:SetEaseOutDuration(Section, InDuration) end
---@param Section UMovieSceneSection
---@param InDuration int32
function UMovieSceneSectionEasingExtensions:SetEaseInDuration(Section, InDuration) end
---@param Section UMovieSceneSection
function UMovieSceneSectionEasingExtensions:GetEaseOutDuration(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionEasingExtensions:GetEaseInDuration(Section) end


---@class UMovieSceneSectionExtensions : UBlueprintFunctionLibrary
local UMovieSceneSectionExtensions = {}

---@param Section UMovieSceneSection
---@param StartTime float
function UMovieSceneSectionExtensions:SetStartFrameSeconds(Section, StartTime) end
---@param Section UMovieSceneSection
---@param bIsBounded boolean
function UMovieSceneSectionExtensions:SetStartFrameBounded(Section, bIsBounded) end
---@param Section UMovieSceneSection
---@param StartFrame int32
function UMovieSceneSectionExtensions:SetStartFrame(Section, StartFrame) end
---@param Section UMovieSceneSection
---@param StartTime float
---@param EndTime float
function UMovieSceneSectionExtensions:SetRangeSeconds(Section, StartTime, EndTime) end
---@param Section UMovieSceneSection
---@param StartFrame int32
---@param EndFrame int32
function UMovieSceneSectionExtensions:SetRange(Section, StartFrame, EndFrame) end
---@param Section UMovieSceneSection
---@param EndTime float
function UMovieSceneSectionExtensions:SetEndFrameSeconds(Section, EndTime) end
---@param Section UMovieSceneSection
---@param bIsBounded boolean
function UMovieSceneSectionExtensions:SetEndFrameBounded(Section, bIsBounded) end
---@param Section UMovieSceneSection
---@param EndFrame int32
function UMovieSceneSectionExtensions:SetEndFrame(Section, EndFrame) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:HasStartFrame(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:HasEndFrame(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetStartFrameSeconds(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetStartFrame(Section) end
---@param Section UMovieSceneSubSection
---@param InFrame int32
---@param ParentSequence UMovieSceneSequence
function UMovieSceneSectionExtensions:GetParentSequenceFrame(Section, InFrame, ParentSequence) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetEndFrameSeconds(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetEndFrame(Section) end
---@param Section UMovieSceneSection
---@param ChannelType TSubclassOf<UMovieSceneScriptingChannel>
function UMovieSceneSectionExtensions:GetChannelsByType(Section, ChannelType) end
---@param Section UMovieSceneSection
---@param ChannelName FName
function UMovieSceneSectionExtensions:GetChannel(Section, ChannelName) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetAutoSizeStartFrameSeconds(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetAutoSizeStartFrame(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetAutoSizeHasStartFrame(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetAutoSizeHasEndFrame(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetAutoSizeEndFrameSeconds(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetAutoSizeEndFrame(Section) end
---@param Section UMovieSceneSection
function UMovieSceneSectionExtensions:GetAllChannels(Section) end


---@class UMovieSceneSequenceExtensions : UBlueprintFunctionLibrary
local UMovieSceneSequenceExtensions = {}

---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:SortMarkedFrames(Sequence) end
---@param InSequence UMovieSceneSequence
---@param StartTimeInSeconds double
function UMovieSceneSequenceExtensions:SetWorkRangeStart(InSequence, StartTimeInSeconds) end
---@param InSequence UMovieSceneSequence
---@param EndTimeInSeconds double
function UMovieSceneSequenceExtensions:SetWorkRangeEnd(InSequence, EndTimeInSeconds) end
---@param InSequence UMovieSceneSequence
---@param StartTimeInSeconds double
function UMovieSceneSequenceExtensions:SetViewRangeStart(InSequence, StartTimeInSeconds) end
---@param InSequence UMovieSceneSequence
---@param EndTimeInSeconds double
function UMovieSceneSequenceExtensions:SetViewRangeEnd(InSequence, EndTimeInSeconds) end
---@param Sequence UMovieSceneSequence
---@param TickResolution FFrameRate
function UMovieSceneSequenceExtensions:SetTickResolutionDirectly(Sequence, TickResolution) end
---@param Sequence UMovieSceneSequence
---@param TickResolution FFrameRate
function UMovieSceneSequenceExtensions:SetTickResolution(Sequence, TickResolution) end
---@param Sequence UMovieSceneSequence
---@param bInReadOnly boolean
function UMovieSceneSequenceExtensions:SetReadOnly(Sequence, bInReadOnly) end
---@param Sequence UMovieSceneSequence
---@param StartTime float
function UMovieSceneSequenceExtensions:SetPlaybackStartSeconds(Sequence, StartTime) end
---@param Sequence UMovieSceneSequence
---@param StartFrame int32
function UMovieSceneSequenceExtensions:SetPlaybackStart(Sequence, StartFrame) end
---@param Sequence UMovieSceneSequence
---@param bInLocked boolean
function UMovieSceneSequenceExtensions:SetPlaybackRangeLocked(Sequence, bInLocked) end
---@param Sequence UMovieSceneSequence
---@param EndTime float
function UMovieSceneSequenceExtensions:SetPlaybackEndSeconds(Sequence, EndTime) end
---@param Sequence UMovieSceneSequence
---@param EndFrame int32
function UMovieSceneSequenceExtensions:SetPlaybackEnd(Sequence, EndFrame) end
---@param Sequence UMovieSceneSequence
---@param bInLocked boolean
function UMovieSceneSequenceExtensions:SetMarkedFramesLocked(Sequence, bInLocked) end
---@param Sequence UMovieSceneSequence
---@param InMarkIndex int32
---@param InFrameNumber FFrameNumber
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneSequenceExtensions:SetMarkedFrameInSequence(Sequence, InMarkIndex, InFrameNumber, TimeUnit) end
---@param Sequence UMovieSceneSequence
---@param InMarkIndex int32
---@param InFrameNumber FFrameNumber
function UMovieSceneSequenceExtensions:SetMarkedFrame(Sequence, InMarkIndex, InFrameNumber) end
---@param InSequence UMovieSceneSequence
---@param InEvaluationType EMovieSceneEvaluationType
function UMovieSceneSequenceExtensions:SetEvaluationType(InSequence, InEvaluationType) end
---@param Sequence UMovieSceneSequence
---@param DisplayRate FFrameRate
function UMovieSceneSequenceExtensions:SetDisplayRate(Sequence, DisplayRate) end
---@param InSequence UMovieSceneSequence
---@param InClockSource EUpdateClockSource
function UMovieSceneSequenceExtensions:SetClockSource(InSequence, InClockSource) end
---@param RootSequence UMovieSceneSequence
---@param InObjectBindingID FMovieSceneObjectBindingID
function UMovieSceneSequenceExtensions:ResolveBindingID(RootSequence, InObjectBindingID) end
---@param Sequence UMovieSceneSequence
---@param Track UMovieSceneTrack
function UMovieSceneSequenceExtensions:RemoveTrack(Sequence, Track) end
---@param Sequence UMovieSceneSequence
---@param Folder UMovieSceneFolder
function UMovieSceneSequenceExtensions:RemoveRootFolderFromSequence(Sequence, Folder) end
---@param Sequence UMovieSceneSequence
---@param StartTime float
---@param Duration float
function UMovieSceneSequenceExtensions:MakeRangeSeconds(Sequence, StartTime, Duration) end
---@param Sequence UMovieSceneSequence
---@param StartFrame int32
---@param Duration int32
function UMovieSceneSequenceExtensions:MakeRange(Sequence, StartFrame, Duration) end
---@param Sequence UMovieSceneSequence
---@param InBinding FMovieSceneBindingProxy
---@param Context UObject
function UMovieSceneSequenceExtensions:LocateBoundObjects(Sequence, InBinding, Context) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:IsReadOnly(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:IsPlaybackRangeLocked(Sequence) end
---@param InSequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetWorkRangeStart(InSequence) end
---@param InSequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetWorkRangeEnd(InSequence) end
---@param InSequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetViewRangeStart(InSequence) end
---@param InSequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetViewRangeEnd(InSequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetTracks(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetTickResolution(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetSpawnables(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetRootFoldersInSequence(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetPossessables(Sequence) end
---@param RootSequence UMovieSceneSequence
---@param DestinationSequence UMovieSceneSequence
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneSequenceExtensions:GetPortableBindingID(RootSequence, DestinationSequence, InBinding) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetPlaybackStartSeconds(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetPlaybackStart(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetPlaybackRange(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetPlaybackEndSeconds(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetPlaybackEnd(Sequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetMovieScene(Sequence) end
---@param Sequence UMovieSceneSequence
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneSequenceExtensions:GetMarkedFramesFromSequence(Sequence, TimeUnit) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetMarkedFrames(Sequence) end
---@param InSequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetEvaluationType(InSequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetDisplayRate(Sequence) end
---@param InSequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetCustomClock(InSequence) end
---@param InSequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetClockSource(InSequence) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:GetBindings(Sequence) end
---@param Sequence UMovieSceneSequence
---@param InBinding FMovieSceneBindingProxy
function UMovieSceneSequenceExtensions:GetBindingID(Sequence, InBinding) end
---@param Sequence UMovieSceneSequence
---@param TrackType TSubclassOf<UMovieSceneTrack>
function UMovieSceneSequenceExtensions:FindTracksByType(Sequence, TrackType) end
---@param Sequence UMovieSceneSequence
---@param TrackType TSubclassOf<UMovieSceneTrack>
function UMovieSceneSequenceExtensions:FindTracksByExactType(Sequence, TrackType) end
---@param Sequence UMovieSceneSequence
---@param InFrameNumber FFrameNumber
---@param bForward boolean
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneSequenceExtensions:FindNextMarkedFrameInSequence(Sequence, InFrameNumber, bForward, TimeUnit) end
---@param Sequence UMovieSceneSequence
---@param InFrameNumber FFrameNumber
---@param bForward boolean
function UMovieSceneSequenceExtensions:FindNextMarkedFrame(Sequence, InFrameNumber, bForward) end
---@param Sequence UMovieSceneSequence
---@param InLabel FString
function UMovieSceneSequenceExtensions:FindMarkedFrameByLabel(Sequence, InLabel) end
---@param Sequence UMovieSceneSequence
---@param InFrameNumber FFrameNumber
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneSequenceExtensions:FindMarkedFrameByFrameNumberInSequence(Sequence, InFrameNumber, TimeUnit) end
---@param Sequence UMovieSceneSequence
---@param InFrameNumber FFrameNumber
function UMovieSceneSequenceExtensions:FindMarkedFrameByFrameNumber(Sequence, InFrameNumber) end
---@param Sequence UMovieSceneSequence
---@param Name FString
function UMovieSceneSequenceExtensions:FindBindingByName(Sequence, Name) end
---@param Sequence UMovieSceneSequence
---@param BindingID FGuid
function UMovieSceneSequenceExtensions:FindBindingById(Sequence, BindingID) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:DeleteMarkedFrames(Sequence) end
---@param Sequence UMovieSceneSequence
---@param DeleteIndex int32
function UMovieSceneSequenceExtensions:DeleteMarkedFrame(Sequence, DeleteIndex) end
---@param Sequence UMovieSceneSequence
function UMovieSceneSequenceExtensions:AreMarkedFramesLocked(Sequence) end
---@param Sequence UMovieSceneSequence
---@param TrackType TSubclassOf<UMovieSceneTrack>
function UMovieSceneSequenceExtensions:AddTrack(Sequence, TrackType) end
---@param Sequence UMovieSceneSequence
---@param ObjectToSpawn UObject
function UMovieSceneSequenceExtensions:AddSpawnableFromInstance(Sequence, ObjectToSpawn) end
---@param Sequence UMovieSceneSequence
---@param ClassToSpawn UClass
function UMovieSceneSequenceExtensions:AddSpawnableFromClass(Sequence, ClassToSpawn) end
---@param Sequence UMovieSceneSequence
---@param NewFolderName FString
function UMovieSceneSequenceExtensions:AddRootFolderToSequence(Sequence, NewFolderName) end
---@param Sequence UMovieSceneSequence
---@param ObjectToPossess UObject
function UMovieSceneSequenceExtensions:AddPossessable(Sequence, ObjectToPossess) end
---@param Sequence UMovieSceneSequence
---@param InMarkedFrame FMovieSceneMarkedFrame
---@param TimeUnit EMovieSceneTimeUnit
function UMovieSceneSequenceExtensions:AddMarkedFrameToSequence(Sequence, InMarkedFrame, TimeUnit) end
---@param Sequence UMovieSceneSequence
---@param InMarkedFrame FMovieSceneMarkedFrame
function UMovieSceneSequenceExtensions:AddMarkedFrame(Sequence, InMarkedFrame) end


---@class UMovieSceneTimeWarpExtensions : UBlueprintFunctionLibrary
local UMovieSceneTimeWarpExtensions = {}

---@param TimeWarp FMovieSceneTimeWarpVariant
function UMovieSceneTimeWarpExtensions:ToFixedPlayRate(TimeWarp) end
---@param TimeWarp FMovieSceneTimeWarpVariant
---@param FixedPlayRate double
function UMovieSceneTimeWarpExtensions:SetFixedPlayRate(TimeWarp, FixedPlayRate) end
---@param FixedPlayRate double
function UMovieSceneTimeWarpExtensions:MakeTimeWarp(FixedPlayRate) end
---@param TimeWarp FMovieSceneTimeWarpVariant
function UMovieSceneTimeWarpExtensions:Conv_TimeWarpVariantToPlayRate(TimeWarp) end
---@param ConstantPlayRate double
function UMovieSceneTimeWarpExtensions:Conv_PlayRateToTimeWarpVariant(ConstantPlayRate) end
---@param TimeWarp FMovieSceneTimeWarpVariant
---@param FixedPlayRate double
function UMovieSceneTimeWarpExtensions:BreakTimeWarp(TimeWarp, FixedPlayRate) end


---@class UMovieSceneTrackExtensions : UBlueprintFunctionLibrary
local UMovieSceneTrackExtensions = {}

---@param Track UMovieSceneTrack
---@param InName FText
---@param RowIndex int32
function UMovieSceneTrackExtensions:SetTrackRowDisplayName(Track, InName, RowIndex) end
---@param Track UMovieSceneTrack
---@param SortingOrder int32
function UMovieSceneTrackExtensions:SetSortingOrder(Track, SortingOrder) end
---@param Track UMovieSceneTrack
---@param Section UMovieSceneSection
function UMovieSceneTrackExtensions:SetSectionToKey(Track, Section) end
---@param Track UMovieSceneTrack
---@param InName FText
function UMovieSceneTrackExtensions:SetDisplayName(Track, InName) end
---@param Track UMovieSceneTrack
---@param ColorTint FColor
function UMovieSceneTrackExtensions:SetColorTint(Track, ColorTint) end
---@param Track UMovieSceneTrack
---@param Section UMovieSceneSection
function UMovieSceneTrackExtensions:RemoveSection(Track, Section) end
---@param Track UMovieSceneTrack
---@param RowIndex int32
function UMovieSceneTrackExtensions:GetTrackRowDisplayName(Track, RowIndex) end
---@param Track UMovieSceneTrack
function UMovieSceneTrackExtensions:GetSortingOrder(Track) end
---@param Track UMovieSceneTrack
function UMovieSceneTrackExtensions:GetSectionToKey(Track) end
---@param Track UMovieSceneTrack
function UMovieSceneTrackExtensions:GetSections(Track) end
---@param Track UMovieSceneTrack
function UMovieSceneTrackExtensions:GetDisplayName(Track) end
---@param Track UMovieSceneTrack
function UMovieSceneTrackExtensions:GetColorTint(Track) end
---@param Track UMovieSceneTrack
function UMovieSceneTrackExtensions:AddSection(Track) end


---@class USequencerScriptingRangeExtensions : UBlueprintFunctionLibrary
local USequencerScriptingRangeExtensions = {}

---@param Range FSequencerScriptingRange
---@param Start float
function USequencerScriptingRangeExtensions:SetStartSeconds(Range, Start) end
---@param Range FSequencerScriptingRange
---@param Start int32
function USequencerScriptingRangeExtensions:SetStartFrame(Range, Start) end
---@param Range FSequencerScriptingRange
---@param End float
function USequencerScriptingRangeExtensions:SetEndSeconds(Range, End) end
---@param Range FSequencerScriptingRange
---@param End int32
function USequencerScriptingRangeExtensions:SetEndFrame(Range, End) end
---@param Range FSequencerScriptingRange
function USequencerScriptingRangeExtensions:RemoveStart(Range) end
---@param Range FSequencerScriptingRange
function USequencerScriptingRangeExtensions:RemoveEnd(Range) end
---@param Range FSequencerScriptingRange
function USequencerScriptingRangeExtensions:HasStart(Range) end
---@param Range FSequencerScriptingRange
function USequencerScriptingRangeExtensions:HasEnd(Range) end
---@param Range FSequencerScriptingRange
function USequencerScriptingRangeExtensions:GetStartSeconds(Range) end
---@param Range FSequencerScriptingRange
function USequencerScriptingRangeExtensions:GetStartFrame(Range) end
---@param Range FSequencerScriptingRange
function USequencerScriptingRangeExtensions:GetEndSeconds(Range) end
---@param Range FSequencerScriptingRange
function USequencerScriptingRangeExtensions:GetEndFrame(Range) end


