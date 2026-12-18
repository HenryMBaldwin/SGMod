---@meta

---@class UW_Conversation_Choice_Requirement_C : UCommonUserWidget
---@field Text UCommonTextBlock
---@field LazyIcon UCommonLazyImage
---@field Required int32
---@field AttributeComp UNG_PlayerAttributeComponent
---@field Tag FGameplayTag
---@field ASC UNG_AbilitySystemComponent
local UW_Conversation_Choice_Requirement_C = {}

---@param Tag FGameplayTag
---@param Required int32
---@param FullfillsRequirements boolean
function UW_Conversation_Choice_Requirement_C:InitRequirement(Tag, Required, FullfillsRequirements) end


