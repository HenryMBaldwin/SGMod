---@meta

---@class FMoviePipelinePostProcessPass
---@field bEnabled boolean
---@field Name FString
---@field Material TSoftObjectPtr<UMaterialInterface>
---@field bHighPrecisionOutput boolean
---@field bUseLosslessCompression boolean
local FMoviePipelinePostProcessPass = {}



---@class UMovieGraphDeferredPanoramicNode : UMovieGraphImagePassBaseNode
---@field bOverride_NumHorizontalSteps boolean
---@field bOverride_NumVerticalSteps boolean
---@field bOverride_bFollowCameraOrientation boolean
---@field bOverride_bAllocateHistoryPerPane boolean
---@field bOverride_bPageToSystemMemory boolean
---@field bOverride_SpatialSampleCount boolean
---@field bOverride_AntiAliasingMethod boolean
---@field bOverride_Filter boolean
---@field bOverride_bDisableToneCurve boolean
---@field bOverride_bAllowOCIO boolean
---@field bOverride_ViewModeIndex boolean
---@field bOverride_bWriteAllSamples boolean
---@field NumHorizontalSteps int32
---@field NumVerticalSteps int32
---@field bFollowCameraOrientation boolean
---@field bAllocateHistoryPerPane boolean
---@field bPageToSystemMemory boolean
---@field SpatialSampleCount int32
---@field AntiAliasingMethod EAntiAliasingMethod
---@field Filter EMoviePipelinePanoramicFilterType
---@field bWriteAllSamples boolean
---@field bDisableToneCurve boolean
---@field bAllowOCIO boolean
---@field ViewModeIndex EViewModeIndex
local UMovieGraphDeferredPanoramicNode = {}



---@class UMovieGraphDeferredRenderPassNode : UMovieGraphImagePassBaseNode
---@field bOverride_SpatialSampleCount boolean
---@field bOverride_AntiAliasingMethod boolean
---@field bOverride_bDisableToneCurve boolean
---@field bOverride_bAllowOCIO boolean
---@field bOverride_ViewModeIndex boolean
---@field bOverride_bWriteAllSamples boolean
---@field bOverride_bIncludeBeautyRenderInOutput boolean
---@field bOverride_PPMFileNameFormat boolean
---@field bOverride_AdditionalPostProcessMaterials boolean
---@field bOverride_bEnableHighResolutionTiling boolean
---@field bOverride_TileCount boolean
---@field bOverride_OverlapPercentage boolean
---@field bOverride_bAllocateHistoryPerTile boolean
---@field bOverride_bPageToSystemMemory boolean
---@field SpatialSampleCount int32
---@field AntiAliasingMethod EAntiAliasingMethod
---@field bWriteAllSamples boolean
---@field bDisableToneCurve boolean
---@field bAllowOCIO boolean
---@field ViewModeIndex EViewModeIndex
---@field bIncludeBeautyRenderInOutput boolean
---@field PPMFileNameFormat FString
---@field AdditionalPostProcessMaterials TArray<FMoviePipelinePostProcessPass>
---@field bEnableHighResolutionTiling boolean
---@field TileCount int32
---@field OverlapPercentage float
---@field bAllocateHistoryPerTile boolean
---@field bPageToSystemMemory boolean
local UMovieGraphDeferredRenderPassNode = {}



---@class UMovieGraphImagePassBaseNode : UMovieGraphRenderPassNode
---@field bOverride_ShowFlags boolean
---@field ShowFlags UMovieGraphShowFlags
local UMovieGraphImagePassBaseNode = {}



---@class UMovieGraphImageSequenceOutputNode : UMovieGraphFileOutputNode
---@field bOverride_OCIOConfiguration boolean
---@field bOverride_OCIOContext boolean
---@field OCIOConfiguration FOpenColorIODisplayConfiguration
---@field OCIOContext TMap<FString, FString>
local UMovieGraphImageSequenceOutputNode = {}



---@class UMovieGraphImageSequenceOutputNode_BMP : UMovieGraphImageSequenceOutputNode
---@field bOverride_bEnableBurnIn boolean
---@field bOverride_BurnInClass boolean
---@field bOverride_bCompositeOntoFinalImage boolean
---@field bOverride_BurnInFileNameFormat boolean
---@field bEnableBurnIn boolean
---@field BurnInClass FSoftClassPath
---@field bCompositeOntoFinalImage boolean
---@field BurnInFileNameFormat FString
local UMovieGraphImageSequenceOutputNode_BMP = {}



---@class UMovieGraphImageSequenceOutputNode_EXR : UMovieGraphImageSequenceOutputNode
---@field bOverride_Compression boolean
---@field bOverride_CompressionLevel boolean
---@field bOverride_LosslessCompression boolean
---@field bOverride_bEnableBurnIn boolean
---@field bOverride_BurnInClass boolean
---@field bOverride_bCompositeOntoFinalImage boolean
---@field bOverride_BurnInFileNameFormat boolean
---@field Compression EEXRCompressionFormat
---@field CompressionLevel int32
---@field LosslessCompression EEXRCompressionFormat
---@field bEnableBurnIn boolean
---@field BurnInClass FSoftClassPath
---@field bCompositeOntoFinalImage boolean
---@field BurnInFileNameFormat FString
local UMovieGraphImageSequenceOutputNode_EXR = {}



---@class UMovieGraphImageSequenceOutputNode_JPG : UMovieGraphImageSequenceOutputNode
---@field bOverride_bEnableBurnIn boolean
---@field bOverride_BurnInClass boolean
---@field bOverride_bCompositeOntoFinalImage boolean
---@field bOverride_BurnInFileNameFormat boolean
---@field bEnableBurnIn boolean
---@field BurnInClass FSoftClassPath
---@field bCompositeOntoFinalImage boolean
---@field BurnInFileNameFormat FString
local UMovieGraphImageSequenceOutputNode_JPG = {}



---@class UMovieGraphImageSequenceOutputNode_MultiLayerEXR : UMovieGraphImageSequenceOutputNode_EXR
---@field bOverride_bMultiPart boolean
---@field bOverride_BurnInLayerNameFormat boolean
---@field bMultipart boolean
---@field BurnInLayerNameFormat FString
local UMovieGraphImageSequenceOutputNode_MultiLayerEXR = {}



---@class UMovieGraphImageSequenceOutputNode_PNG : UMovieGraphImageSequenceOutputNode
---@field bOverride_bEnableBurnIn boolean
---@field bOverride_BurnInClass boolean
---@field bOverride_bCompositeOntoFinalImage boolean
---@field bOverride_BurnInFileNameFormat boolean
---@field bEnableBurnIn boolean
---@field BurnInClass FSoftClassPath
---@field bCompositeOntoFinalImage boolean
---@field BurnInFileNameFormat FString
local UMovieGraphImageSequenceOutputNode_PNG = {}



---@class UMovieGraphPathTracerRenderPassNode : UMovieGraphImagePassBaseNode
---@field bOverride_SpatialSampleCount boolean
---@field bOverride_SeedOffset boolean
---@field bOverride_bEnableReferenceMotionBlur boolean
---@field bOverride_bEnableDenoiser boolean
---@field bOverride_DenoiserType boolean
---@field bOverride_FrameCount boolean
---@field bOverride_bDisableToneCurve boolean
---@field bOverride_bAllowOCIO boolean
---@field bOverride_bLightingComponents_IncludeEmissive boolean
---@field bOverride_bLightingComponents_IncludeDiffuse boolean
---@field bOverride_bLightingComponents_IncludeIndirectDiffuse boolean
---@field bOverride_bLightingComponents_IncludeSpecular boolean
---@field bOverride_bLightingComponents_IncludeIndirectSpecular boolean
---@field bOverride_bLightingComponents_IncludeVolume boolean
---@field bOverride_bLightingComponents_IncludeIndirectVolume boolean
---@field bOverride_bWriteAllSamples boolean
---@field bOverride_bIncludeBeautyRenderInOutput boolean
---@field bOverride_PPMFileNameFormat boolean
---@field bOverride_AdditionalPostProcessMaterials boolean
---@field bOverride_bEnableHighResolutionTiling boolean
---@field bOverride_TileCount boolean
---@field bOverride_OverlapPercentage boolean
---@field bOverride_bAllocateHistoryPerTile boolean
---@field bOverride_bPageToSystemMemory boolean
---@field SpatialSampleCount int32
---@field SeedOffset int32
---@field bEnableReferenceMotionBlur boolean
---@field bEnableDenoiser boolean
---@field DenoiserType EMovieGraphPathTracerDenoiserType
---@field FrameCount int32
---@field bWriteAllSamples boolean
---@field bDisableToneCurve boolean
---@field bAllowOCIO boolean
---@field bLightingComponents_IncludeEmissive boolean
---@field bLightingComponents_IncludeDiffuse boolean
---@field bLightingComponents_IncludeIndirectDiffuse boolean
---@field bLightingComponents_IncludeSpecular boolean
---@field bLightingComponents_IncludeIndirectSpecular boolean
---@field bLightingComponents_IncludeVolume boolean
---@field bLightingComponents_IncludeIndirectVolume boolean
---@field bIncludeBeautyRenderInOutput boolean
---@field PPMFileNameFormat FString
---@field AdditionalPostProcessMaterials TArray<FMoviePipelinePostProcessPass>
---@field bEnableHighResolutionTiling boolean
---@field TileCount int32
---@field OverlapPercentage float
---@field bAllocateHistoryPerTile boolean
---@field bPageToSystemMemory boolean
local UMovieGraphPathTracerRenderPassNode = {}



---@class UMoviePipelineDeferredPassBase : UMoviePipelineImagePassBase
---@field bAccumulatorIncludesAlpha boolean
---@field bDisableMultisampleEffects boolean
---@field AdditionalPostProcessMaterials TArray<FMoviePipelinePostProcessPass>
---@field bRenderMainPass boolean
---@field bAddDefaultLayer boolean
---@field ActorLayers TArray<FActorLayer>
---@field DataLayers TArray<FSoftObjectPath>
---@field ActivePostProcessMaterials TArray<UMaterialInterface>
---@field ActiveHighPrecisionPostProcessMaterials TSet<UMaterialInterface>
---@field StencilLayerMaterial UMaterialInterface
local UMoviePipelineDeferredPassBase = {}



---@class UMoviePipelineDeferredPass_DetailLighting : UMoviePipelineDeferredPassBase
local UMoviePipelineDeferredPass_DetailLighting = {}


---@class UMoviePipelineDeferredPass_LightingOnly : UMoviePipelineDeferredPassBase
local UMoviePipelineDeferredPass_LightingOnly = {}


---@class UMoviePipelineDeferredPass_PathTracer : UMoviePipelineDeferredPassBase
---@field bReferenceMotionBlur boolean
local UMoviePipelineDeferredPass_PathTracer = {}



---@class UMoviePipelineDeferredPass_ReflectionsOnly : UMoviePipelineDeferredPassBase
local UMoviePipelineDeferredPass_ReflectionsOnly = {}


---@class UMoviePipelineDeferredPass_Unlit : UMoviePipelineDeferredPassBase
local UMoviePipelineDeferredPass_Unlit = {}


---@class UMoviePipelineImagePassBase : UMoviePipelineRenderPass
local UMoviePipelineImagePassBase = {}


---@class UMoviePipelineImageSequenceOutputBase : UMoviePipelineOutputBase
local UMoviePipelineImageSequenceOutputBase = {}


---@class UMoviePipelineImageSequenceOutput_BMP : UMoviePipelineImageSequenceOutputBase
local UMoviePipelineImageSequenceOutput_BMP = {}


---@class UMoviePipelineImageSequenceOutput_EXR : UMoviePipelineImageSequenceOutputBase
---@field Compression EEXRCompressionFormat
---@field bMultilayer boolean
---@field bMultipart boolean
local UMoviePipelineImageSequenceOutput_EXR = {}



---@class UMoviePipelineImageSequenceOutput_JPG : UMoviePipelineImageSequenceOutputBase
local UMoviePipelineImageSequenceOutput_JPG = {}


---@class UMoviePipelineImageSequenceOutput_PNG : UMoviePipelineImageSequenceOutputBase
---@field bWriteAlpha boolean
local UMoviePipelineImageSequenceOutput_PNG = {}



---@class UMoviePipelineWaveOutput : UMoviePipelineOutputBase
---@field FileNameFormatOverride FString
local UMoviePipelineWaveOutput = {}



