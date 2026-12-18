---@meta

---@class FScriptingCommand
local FScriptingCommand = {}


---@class FScriptingCommandInfo
---@field ContextName FName
---@field Set FName
---@field Name FName
---@field Label FText
---@field Description FText
---@field InputChord FInputChord
local FScriptingCommandInfo = {}



---@class FScriptingCommandSet
local FScriptingCommandSet = {}


---@class FScriptingCommandsContext
local FScriptingCommandsContext = {}


---@class UUICommandsScriptingSubsystem : UEngineSubsystem
local UUICommandsScriptingSubsystem = {}

---@param SetName FName
function UUICommandsScriptingSubsystem:UnregisterCommandSet(SetName) end
---@param CommandInfo FScriptingCommandInfo
function UUICommandsScriptingSubsystem:UnregisterCommand(CommandInfo) end
function UUICommandsScriptingSubsystem:UnregisterAllSets() end
---@param SetName FName
---@param bShouldExecuteCommands boolean
function UUICommandsScriptingSubsystem:SetCanSetExecuteCommands(SetName, bShouldExecuteCommands) end
---@param bShouldExecuteCommands boolean
function UUICommandsScriptingSubsystem:SetCanExecuteCommands(bShouldExecuteCommands) end
---@param SetName FName
function UUICommandsScriptingSubsystem:RegisterCommandSet(SetName) end
---@param CommandInfo FScriptingCommandInfo
---@param OnExecuteCommand FRegisterCommandCheckedOnExecuteCommand
---@param OnCanExecuteCommand FRegisterCommandCheckedOnCanExecuteCommand
---@param bOverrideExisting boolean
function UUICommandsScriptingSubsystem:RegisterCommandChecked(CommandInfo, OnExecuteCommand, OnCanExecuteCommand, bOverrideExisting) end
---@param CommandInfo FScriptingCommandInfo
---@param OnExecuteCommand FRegisterCommandOnExecuteCommand
---@param bOverrideExisting boolean
function UUICommandsScriptingSubsystem:RegisterCommand(CommandInfo, OnExecuteCommand, bOverrideExisting) end
---@param ContextName FName
---@param InputChord FInputChord
function UUICommandsScriptingSubsystem:IsInputChordMapped(ContextName, InputChord) end
---@param ContextName FName
function UUICommandsScriptingSubsystem:IsContextRegistered(ContextName) end
---@param SetName FName
function UUICommandsScriptingSubsystem:IsCommandSetRegistered(SetName) end
---@param CommandInfo FScriptingCommandInfo
---@param bCheckInputChord boolean
function UUICommandsScriptingSubsystem:IsCommandRegistered(CommandInfo, bCheckInputChord) end
---@param OnExecuteAction FHandleExecuteActionOnExecuteAction
---@param CommandInfo FScriptingCommandInfo
function UUICommandsScriptingSubsystem:HandleExecuteAction(OnExecuteAction, CommandInfo) end
---@param OnCanExecuteAction FHandleCanExecuteActionOnCanExecuteAction
---@param CommandInfo FScriptingCommandInfo
function UUICommandsScriptingSubsystem:HandleCanExecuteAction(OnCanExecuteAction, CommandInfo) end
function UUICommandsScriptingSubsystem:GetRegisteredCommands() end
---@param ContextName FName
function UUICommandsScriptingSubsystem:GetBindingCountForContext(ContextName) end
function UUICommandsScriptingSubsystem:GetAvailableContexts() end
---@param SetName FName
function UUICommandsScriptingSubsystem:DefaultCanExecuteAction(SetName) end
---@param SetName FName
function UUICommandsScriptingSubsystem:CanSetExecuteCommands(SetName) end
function UUICommandsScriptingSubsystem:CanExecuteCommands() end


