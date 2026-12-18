---@meta

---@class UMoviePipelineBurnInSetting : UMoviePipelineRenderPass
---@field BurnInClass FSoftClassPath
---@field bCompositeOntoFinalImage boolean
---@field RenderTarget UTextureRenderTarget2D
---@field BurnInWidgetInstances TArray<UMoviePipelineBurnInWidget>
local UMoviePipelineBurnInSetting = {}



---@class UMoviePipelineBurnInWidget : UUserWidget
local UMoviePipelineBurnInWidget = {}

---@param ForPipeline UMoviePipeline
function UMoviePipelineBurnInWidget:OnOutputFrameStarted(ForPipeline) end


---@class UMoviePipelineConsoleVariableSetting : UMoviePipelineSetting
---@field ConsoleVariablePresets TArray<TScriptInterface<IMovieSceneConsoleVariableTrackInterface>>
---@field StartConsoleCommands TArray<FString>
---@field EndConsoleCommands TArray<FString>
---@field CVars TArray<FMoviePipelineConsoleVariableEntry>
local UMoviePipelineConsoleVariableSetting = {}

---@param Name FString
---@param bIsEnabled boolean
function UMoviePipelineConsoleVariableSetting:UpdateConsoleVariableEnableState(Name, bIsEnabled) end
---@param Name FString
---@param bRemoveAllInstances boolean
function UMoviePipelineConsoleVariableSetting:RemoveConsoleVariable(Name, bRemoveAllInstances) end
function UMoviePipelineConsoleVariableSetting:GetConsoleVariables() end
---@param Name FString
---@param Value float
function UMoviePipelineConsoleVariableSetting:AddOrUpdateConsoleVariable(Name, Value) end
---@param Name FString
---@param Value float
function UMoviePipelineConsoleVariableSetting:AddConsoleVariable(Name, Value) end


---@class UMoviePipelineWidgetRenderer : UMoviePipelineRenderPass
---@field bCompositeOntoFinalImage boolean
---@field RenderTarget UTextureRenderTarget2D
local UMoviePipelineWidgetRenderer = {}



