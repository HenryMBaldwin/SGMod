---@enum EConversationChoiceType
local EConversationChoiceType = {
    ServerOnly = 0,
    UserChoiceAvailable = 1,
    UserChoiceUnavailable = 2,
    EConversationChoiceType_MAX = 3,
}

---@enum EConversationNodeBranchOrder
local EConversationNodeBranchOrder = {
    Random = 0,
    LeftToRight = 1,
    RightToLeft = 2,
    EConversationNodeBranchOrder_MAX = 3,
}

---@enum EConversationRequirementResult
local EConversationRequirementResult = {
    Passed = 0,
    FailedButVisible = 1,
    FailedAndHidden = 2,
    EConversationRequirementResult_MAX = 3,
}

---@enum EConversationTaskResultType
local EConversationTaskResultType = {
    Invalid = 0,
    AbortConversation = 1,
    AdvanceConversation = 2,
    AdvanceConversationWithChoice = 3,
    PauseConversationAndSendClientChoices = 4,
    ReturnToLastClientChoice = 5,
    ReturnToCurrentClientChoice = 6,
    ReturnToConversationStart = 7,
    EConversationTaskResultType_MAX = 8,
}

