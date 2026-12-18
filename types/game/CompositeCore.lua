---@meta

---@class UCompositeCorePluginSettings : UDeveloperSettings
---@field bApplyPreExposure boolean
---@field DisabledPrimitiveClasses TArray<FSoftClassPath>
---@field AllowedComponentClasses TArray<FSoftClassPath>
---@field SceneViewExtensionPriority int32
local UCompositeCorePluginSettings = {}



---@class UCompositeCoreSubsystem : UTickableWorldSubsystem
local UCompositeCoreSubsystem = {}

---@param InPrimitiveComponent UPrimitiveComponent
---@param HoldoutManagement ECompositeCoreHoldoutManagement
function UCompositeCoreSubsystem:UnregisterPrimitive(InPrimitiveComponent, HoldoutManagement) end
---@param InPrimitiveComponent UPrimitiveComponent
---@param HoldoutManagement ECompositeCoreHoldoutManagement
function UCompositeCoreSubsystem:RegisterPrimitive(InPrimitiveComponent, HoldoutManagement) end


---@class UHoldoutCompositeComponent : USceneComponent
---@field bIsEnabled boolean
local UHoldoutCompositeComponent = {}

---@param bInEnabled boolean
function UHoldoutCompositeComponent:SetEnabled(bInEnabled) end
function UHoldoutCompositeComponent:IsEnabled() end


