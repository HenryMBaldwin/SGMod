---@enum EMovieGraphAspectRatioAdaptBehavior
local EMovieGraphAspectRatioAdaptBehavior = {
    Disabled = 0,
    Automatic = 1,
    ScaleToWidth = 2,
    ScaleToHeight = 3,
    EMovieGraphAspectRatioAdaptBehavior_MAX = 4,
}

---@enum EMovieGraphBranchRestriction
local EMovieGraphBranchRestriction = {
    Any = 0,
    Globals = 1,
    RenderLayer = 2,
    EMovieGraphBranchRestriction_MAX = 3,
}

---@enum EMovieGraphConditionGroupOpType
local EMovieGraphConditionGroupOpType = {
    Add = 0,
    Subtract = 1,
    And = 2,
    EMovieGraphConditionGroupOpType_MAX = 3,
}

---@enum EMovieGraphConditionGroupQueryOpType
local EMovieGraphConditionGroupQueryOpType = {
    Add = 0,
    Subtract = 1,
    And = 2,
    EMovieGraphConditionGroupQueryOpType_MAX = 3,
}

---@enum EMovieGraphContainerType
local EMovieGraphContainerType = {
    None = 0,
    Array = 1,
    Set = 2,
    Map = 3,
    Count = 4,
    EMovieGraphContainerType_MAX = 5,
}

---@enum EMovieGraphDirectoryOpenBehavior
local EMovieGraphDirectoryOpenBehavior = {
    OpenDirectoryForFirstJob = 0,
    OpenDirectoryForAllJobs = 1,
    EMovieGraphDirectoryOpenBehavior_MAX = 2,
}

---@enum EMovieGraphExecuteScriptMode
local EMovieGraphExecuteScriptMode = {
    EditorOnly = 0,
    EditorAndRuntime = 1,
    Count = 2,
    EMovieGraphExecuteScriptMode_MAX = 3,
}

---@enum EMovieGraphFrameRangeNotation
local EMovieGraphFrameRangeNotation = {
    HashWithStartEndFrame = 0,
    Hash = 1,
    DollarF = 2,
    StartFrame = 3,
    EMovieGraphFrameRangeNotation_MAX = 4,
}

---@enum EMovieGraphImageSequencePlaybackRange
local EMovieGraphImageSequencePlaybackRange = {
    FirstFrameOnly = 0,
    FullRange = 1,
    EMovieGraphImageSequencePlaybackRange_MAX = 2,
}

---@enum EMovieGraphJobPlaybackRange
local EMovieGraphJobPlaybackRange = {
    FirstJobOnly = 0,
    AllJobs = 1,
    EMovieGraphJobPlaybackRange_MAX = 2,
}

---@enum EMovieGraphLightModifierIntensityMethod
local EMovieGraphLightModifierIntensityMethod = {
    PointRectSpot = 0,
    PerLightActor = 1,
    EMovieGraphLightModifierIntensityMethod_MAX = 2,
}

---@enum EMovieGraphOutputTypePlayback
local EMovieGraphOutputTypePlayback = {
    UsePriorityOrder = 0,
    PlayAllOutputTypes = 1,
    EMovieGraphOutputTypePlayback_MAX = 2,
}

---@enum EMovieGraphPinQueryRequirement
local EMovieGraphPinQueryRequirement = {
    BuiltIn = 0,
    Dynamic = 1,
    BuiltInOrDynamic = 2,
    EMovieGraphPinQueryRequirement_MAX = 3,
}

---@enum EMovieGraphPlaybackMethod
local EMovieGraphPlaybackMethod = {
    OperatingSystem = 0,
    CustomViewer = 1,
    EMovieGraphPlaybackMethod_MAX = 2,
}

---@enum EMovieGraphQuickRenderButtonMode
local EMovieGraphQuickRenderButtonMode = {
    NormalMovieRenderQueue = 0,
    QuickRender = 1,
    EMovieGraphQuickRenderButtonMode_MAX = 2,
}

---@enum EMovieGraphQuickRenderFrameRangeType
local EMovieGraphQuickRenderFrameRangeType = {
    PlaybackRange = 0,
    SelectionRange = 1,
    Custom = 2,
    EMovieGraphQuickRenderFrameRangeType_MAX = 3,
}

---@enum EMovieGraphQuickRenderMode
local EMovieGraphQuickRenderMode = {
    CurrentSequence = 0,
    UseViewportCameraInSequence = 1,
    CurrentViewport = 2,
    SelectedCameras = 3,
    EMovieGraphQuickRenderMode_MAX = 4,
}

---@enum EMovieGraphQuickRenderViewportLookFlags
local EMovieGraphQuickRenderViewportLookFlags = {
    None = 0,
    Ocio = 1,
    ShowFlags = 2,
    ViewMode = 4,
    Visibility = 8,
    EditorOnlyActors = 16,
    EMovieGraphQuickRenderViewportLookFlags_MAX = 32,
}

---@enum EMovieGraphRenderLayerPlaybackRange
local EMovieGraphRenderLayerPlaybackRange = {
    FirstRenderLayerOnly = 0,
    AllRenderLayers = 1,
    EMovieGraphRenderLayerPlaybackRange_MAX = 2,
}

---@enum EMovieGraphScalabilityQualityLevel
local EMovieGraphScalabilityQualityLevel = {
    Low = 0,
    Medium = 1,
    High = 2,
    Epic = 3,
    Cinematic = 4,
    EMovieGraphScalabilityQualityLevel_MAX = 5,
}

---@enum EMovieGraphSequenceRangeType
local EMovieGraphSequenceRangeType = {
    SequenceDefault = 0,
    Custom = 1,
    EMovieGraphSequenceRangeType_MAX = 2,
}

---@enum EMovieGraphValueType
local EMovieGraphValueType = {
    None = 0,
    Bool = 1,
    Byte = 2,
    Int32 = 3,
    Int64 = 4,
    Float = 5,
    Double = 6,
    Name = 7,
    String = 8,
    Text = 9,
    Enum = 10,
    Struct = 11,
    Object = 12,
    SoftObject = 13,
    Class = 14,
    SoftClass = 15,
    Int8 = 16,
    Int16 = 17,
    UInt16 = 18,
    UInt32 = 19,
    UInt64 = 20,
    Count = 21,
    EMovieGraphValueType_MAX = 22,
}

---@enum EMoviePipelineBasicDenoiserType
local EMoviePipelineBasicDenoiserType = {
    Spatial = 0,
    Temporal = 1,
    EMoviePipelineBasicDenoiserType_MAX = 2,
}

---@enum EMoviePipelineConfigMode
local EMoviePipelineConfigMode = {
    Preset = 0,
    Graph = 1,
    Basic = 2,
    EMoviePipelineConfigMode_MAX = 3,
}

---@enum EMoviePipelineDefaultConfigType
local EMoviePipelineDefaultConfigType = {
    Basic = 0,
    MovieRenderGraph = 1,
    LegacyPreset = 2,
    EMoviePipelineDefaultConfigType_MAX = 3,
}

---@enum EMoviePipelineEncodeQuality
local EMoviePipelineEncodeQuality = {
    Low = 0,
    Medium = 1,
    High = 2,
    Epic = 3,
    EMoviePipelineEncodeQuality_MAX = 4,
}

---@enum EMoviePipelinePanoramicFilterType
local EMoviePipelinePanoramicFilterType = {
    Bilinear = 0,
    Catmull = 1,
    Mitchell = 2,
    EMoviePipelinePanoramicFilterType_MAX = 3,
}

---@enum EMoviePipelinePostRenderActionType
local EMoviePipelinePostRenderActionType = {
    DoNothing = 0,
    PlayRenderOutput = 1,
    OpenOutputDirectory = 2,
    EMoviePipelinePostRenderActionType_MAX = 3,
}

---@enum EMoviePipelineShutterTiming
local EMoviePipelineShutterTiming = {
    FrameOpen = 0,
    FrameCenter = 1,
    FrameClose = 2,
    EMoviePipelineShutterTiming_MAX = 3,
}

---@enum EMoviePipelineTextureStreamingMethod
local EMoviePipelineTextureStreamingMethod = {
    None = 0,
    Disabled = 1,
    FullyLoad = 2,
    EMoviePipelineTextureStreamingMethod_MAX = 3,
}

---@enum EMovieRenderPipelineState
local EMovieRenderPipelineState = {
    Uninitialized = 0,
    ProducingFrames = 1,
    Finalize = 2,
    Export = 3,
    Finished = 4,
    EMovieRenderPipelineState_MAX = 5,
}

---@enum EMovieRenderShotState
local EMovieRenderShotState = {
    Uninitialized = 0,
    WarmingUp = 1,
    MotionBlur = 2,
    Rendering = 3,
    CoolingDown = 4,
    Finished = 5,
    EMovieRenderShotState_MAX = 6,
}

---@enum FCPXMLExportDataSource
local FCPXMLExportDataSource = {
    OutputMetadata = 0,
    SequenceData = 1,
    FCPXMLExportDataSource_MAX = 2,
}

