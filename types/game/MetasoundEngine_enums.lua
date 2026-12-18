---@enum EMetaSoundBuilderResult
local EMetaSoundBuilderResult = {
    Succeeded = 0,
    Failed = 1,
    EMetaSoundBuilderResult_MAX = 2,
}

---@enum EMetaSoundMessageLevel
local EMetaSoundMessageLevel = {
    Error = 0,
    Warning = 1,
    Info = 2,
    EMetaSoundMessageLevel_MAX = 3,
}

---@enum EMetaSoundOutputAudioFormat
local EMetaSoundOutputAudioFormat = {
    Mono = 0,
    Stereo = 1,
    Quad = 2,
    FiveDotOne = 3,
    SevenDotOne = 4,
    ChannelAgnostic = 5,
    COUNT = 6,
    EMetaSoundOutputAudioFormat_MAX = 7,
}

