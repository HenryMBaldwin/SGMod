---@meta

---@class ALevelVariantSetsActor : AActor
---@field LevelVariantSets FSoftObjectPath
---@field DirectorInstances TMap<UClass, ULevelVariantSetsFunctionDirector>
local ALevelVariantSetsActor = {}

---@param VariantSetName FString
---@param VariantName FString
function ALevelVariantSetsActor:SwitchOnVariantByName(VariantSetName, VariantName) end
---@param VariantSetIndex int32
---@param VariantIndex int32
function ALevelVariantSetsActor:SwitchOnVariantByIndex(VariantSetIndex, VariantIndex) end
---@param InVariantSets ULevelVariantSets
function ALevelVariantSetsActor:SetLevelVariantSets(InVariantSets) end
---@param bLoad boolean
function ALevelVariantSetsActor:GetLevelVariantSets(bLoad) end


---@class ASwitchActor : AActor
---@field SceneComponent USceneComponent
---@field LastSelectedOption int32
local ASwitchActor = {}

---@param OptionIndex int32
function ASwitchActor:SelectOption(OptionIndex) end
function ASwitchActor:GetSelectedOption() end
function ASwitchActor:GetOptions() end


---@class FCapturedPropSegment
---@field PropertyName FString
---@field PropertyIndex int32
---@field ComponentName FString
local FCapturedPropSegment = {}



---@class FFunctionCaller
---@field FunctionName FName
---@field FunctionArguments TMap<FName, FString>
local FFunctionCaller = {}



---@class FVariantDependency
---@field VariantSet TSoftObjectPtr<UVariantSet>
---@field Variant TSoftObjectPtr<UVariant>
---@field bEnabled boolean
local FVariantDependency = {}



---@class ULevelVariantSets : UObject
---@field DirectorClass UClass
---@field VariantSets TArray<UVariantSet>
local ULevelVariantSets = {}

---@param VariantSetName FString
function ULevelVariantSets:GetVariantSetIndex(VariantSetName) end
---@param VariantSetName FString
function ULevelVariantSets:GetVariantSetByName(VariantSetName) end
---@param VariantSetIndex int32
function ULevelVariantSets:GetVariantSet(VariantSetIndex) end
function ULevelVariantSets:GetNumVariantSets() end


---@class ULevelVariantSetsFunctionDirector : UObject
local ULevelVariantSetsFunctionDirector = {}


---@class UPropertyValue : UObject
---@field Properties TArray<TFieldPath<FProperty>>
---@field PropertyIndices TArray<int32>
---@field CapturedPropSegments TArray<FCapturedPropSegment>
---@field FullDisplayString FString
---@field PropertySetterName FName
---@field PropertySetterParameterDefaults TMap<FString, FString>
---@field bHasRecordedData boolean
---@field LeafPropertyClass UClass
---@field ValueBytes TArray<uint8>
---@field PropCategory EPropertyValueCategory
local UPropertyValue = {}

function UPropertyValue:HasRecordedData() end
function UPropertyValue:GetPropertyTooltip() end
function UPropertyValue:GetFullDisplayString() end


---@class UPropertyValueColor : UPropertyValue
local UPropertyValueColor = {}


---@class UPropertyValueMaterial : UPropertyValue
local UPropertyValueMaterial = {}


---@class UPropertyValueOption : UPropertyValue
local UPropertyValueOption = {}


---@class UPropertyValueSoftObject : UPropertyValue
local UPropertyValueSoftObject = {}


---@class UPropertyValueTransform : UPropertyValue
local UPropertyValueTransform = {}


---@class UPropertyValueVisibility : UPropertyValue
local UPropertyValueVisibility = {}


---@class UVariant : UObject
---@field Dependencies TArray<FVariantDependency>
---@field DisplayText FText
---@field ObjectBindings TArray<UVariantObjectBinding>
---@field Thumbnail UTexture2D
local UVariant = {}

function UVariant:SwitchOn() end
---@param NewThumbnail UTexture2D
function UVariant:SetThumbnailFromTexture(NewThumbnail) end
---@param ObjectThumbnail UObject
function UVariant:SetThumbnailFromObject(ObjectThumbnail) end
---@param FilePath FString
function UVariant:SetThumbnailFromFile(FilePath) end
function UVariant:SetThumbnailFromEditorViewport() end
---@param WorldContextObject UObject
---@param CameraTransform FTransform
---@param FOVDegrees float
---@param MinZ float
---@param Gamma float
function UVariant:SetThumbnailFromCamera(WorldContextObject, CameraTransform, FOVDegrees, MinZ, Gamma) end
---@param NewDisplayText FText
function UVariant:SetDisplayText(NewDisplayText) end
---@param Index int32
---@param Dependency FVariantDependency
function UVariant:SetDependency(Index, Dependency) end
function UVariant:IsActive() end
function UVariant:GetThumbnail() end
function UVariant:GetParent() end
function UVariant:GetNumDependencies() end
function UVariant:GetNumActors() end
function UVariant:GetDisplayText() end
---@param LevelVariantSets ULevelVariantSets
---@param bOnlyEnabledDependencies boolean
function UVariant:GetDependents(LevelVariantSets, bOnlyEnabledDependencies) end
---@param Index int32
function UVariant:GetDependency(Index) end
---@param ActorIndex int32
function UVariant:GetActor(ActorIndex) end
---@param Index int32
function UVariant:DeleteDependency(Index) end
---@param Dependency FVariantDependency
function UVariant:AddDependency(Dependency) end


---@class UVariantObjectBinding : UObject
---@field CachedActorLabel FString
---@field ObjectPtr FSoftObjectPath
---@field LazyObjectPtr TLazyObjectPtr<UObject>
---@field CapturedProperties TArray<UPropertyValue>
---@field FunctionCallers TArray<FFunctionCaller>
local UVariantObjectBinding = {}



---@class UVariantSet : UObject
---@field DisplayText FText
---@field bExpanded boolean
---@field Variants TArray<UVariant>
---@field Thumbnail UTexture2D
local UVariantSet = {}

---@param NewThumbnail UTexture2D
function UVariantSet:SetThumbnailFromTexture(NewThumbnail) end
---@param ObjectThumbnail UObject
function UVariantSet:SetThumbnailFromObject(ObjectThumbnail) end
---@param FilePath FString
function UVariantSet:SetThumbnailFromFile(FilePath) end
function UVariantSet:SetThumbnailFromEditorViewport() end
---@param WorldContextObject UObject
---@param CameraTransform FTransform
---@param FOVDegrees float
---@param MinZ float
---@param Gamma float
function UVariantSet:SetThumbnailFromCamera(WorldContextObject, CameraTransform, FOVDegrees, MinZ, Gamma) end
---@param NewDisplayText FText
function UVariantSet:SetDisplayText(NewDisplayText) end
---@param VariantName FString
function UVariantSet:GetVariantIndexByName(VariantName) end
---@param Var UVariant
function UVariantSet:GetVariantIndex(Var) end
---@param VariantName FString
function UVariantSet:GetVariantByName(VariantName) end
---@param VariantIndex int32
function UVariantSet:GetVariant(VariantIndex) end
function UVariantSet:GetThumbnail() end
function UVariantSet:GetParent() end
function UVariantSet:GetNumVariants() end
function UVariantSet:GetDisplayText() end


