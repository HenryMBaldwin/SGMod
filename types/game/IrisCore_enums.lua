---@enum EDataStreamSendStatus
local EDataStreamSendStatus = {
    Pause = 0,
    Send = 1,
    EDataStreamSendStatus_MAX = 2,
}

---@enum EIrisAsyncLoadingPriority
local EIrisAsyncLoadingPriority = {
    Default = 0,
    High = 1,
    VeryHigh = 2,
    Max = 2,
    Invalid = 3,
}

---@enum ENetObjectCountLimiterMode
local ENetObjectCountLimiterMode = {
    RoundRobin = 0,
    Fill = 1,
    ENetObjectCountLimiterMode_MAX = 2,
}

