---@meta

---@class UNamingTokensEditableText : UMultiLineEditableText
---@field FilterArgs FNamingTokenFilterArgs
---@field NamespaceSuggestionPriority TArray<FString>
---@field bEnableSuggestionDropdown boolean
---@field bFullyQualifyFilteredNamespaces boolean
---@field bIsMultiline boolean
---@field bDisplayTokenIcon boolean
---@field bDisplayErrorMessage boolean
---@field bDisplayBorderImage boolean
---@field ArgumentStyle FTextBlockStyle
---@field BackgroundColor FSlateColor
---@field bCanDisplayResolvedText boolean
---@field bShowUnknownTokenWarning boolean
---@field bShowUnsetTokenWarning boolean
---@field OnPreEvaluateNamingTokens FNamingTokensEditableTextOnPreEvaluateNamingTokens
---@field Contexts TArray<UObject>
local UNamingTokensEditableText = {}

---@param InWidgetStyle FTextBlockStyle
function UNamingTokensEditableText:SetWidgetArgumentStyle(InWidgetStyle) end
---@param bValue boolean
function UNamingTokensEditableText:SetShowUnsetTokenWarning(bValue) end
---@param bValue boolean
function UNamingTokensEditableText:SetShowUnknownTokenWarning(bValue) end
---@param bValue boolean
function UNamingTokensEditableText:SetDisplayTokenIcon(bValue) end
---@param bValue boolean
function UNamingTokensEditableText:SetDisplayErrorMessage(bValue) end
---@param bValue boolean
function UNamingTokensEditableText:SetDisplayBorderImage(bValue) end
---@param InContexts TArray<UObject>
function UNamingTokensEditableText:SetContexts(InContexts) end
---@param bValue boolean
function UNamingTokensEditableText:SetCanDisplayResolvedText(bValue) end
---@param InColor FSlateColor
function UNamingTokensEditableText:SetBackgroundColor(InColor) end
function UNamingTokensEditableText:OnPreEvaluateNamingTokens__DelegateSignature() end
function UNamingTokensEditableText:GetTokenizedText() end
function UNamingTokensEditableText:GetShowUnsetTokenWarning() end
function UNamingTokensEditableText:GetShowUnknownTokenWarning() end
function UNamingTokensEditableText:GetResolvedText() end
function UNamingTokensEditableText:GetDisplayTokenIcon() end
function UNamingTokensEditableText:GetDisplayErrorMessage() end
function UNamingTokensEditableText:GetDisplayBorderImage() end
function UNamingTokensEditableText:GetCanDisplayResolvedText() end


