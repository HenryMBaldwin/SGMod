---@enum ERecordingMode
local ERecordingMode = {
    Invalid = 0,
    Live = 1,
    File = 2,
    ERecordingMode_MAX = 3,
}

---@enum ERemoteSessionAttributes
local ERemoteSessionAttributes = {
    None = 0,
    SupportsDataChannelChange = 1,
    CanExpire = 2,
    IsMultiSessionWrapper = 4,
    ERemoteSessionAttributes_MAX = 5,
}

---@enum ERemoteSessionReadyState
local ERemoteSessionReadyState = {
    Ready = 0,
    Busy = 1,
    ERemoteSessionReadyState_MAX = 2,
}

---@enum ETraceTransportMode
local ETraceTransportMode = {
    Invalid = 0,
    FileSystem = 1,
    TraceServer = 2,
    Direct = 3,
    Relay = 4,
    ETraceTransportMode_MAX = 5,
}

