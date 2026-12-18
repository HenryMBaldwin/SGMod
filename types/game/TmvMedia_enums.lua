---@enum ETmvMediaEncoderColorMatrix
local ETmvMediaEncoderColorMatrix = {
    None = 0,
    Identity = 1,
    Rec601 = 2,
    Rec709 = 3,
    Rec2020 = 4,
    ETmvMediaEncoderColorMatrix_MAX = 5,
}

---@enum ETmvMediaEncoderColorMatrixRange
local ETmvMediaEncoderColorMatrixRange = {
    Limited = 0,
    Full = 1,
    ETmvMediaEncoderColorMatrixRange_MAX = 2,
}

---@enum ETmvMediaEncoderEncoding
local ETmvMediaEncoderEncoding = {
    None = 0,
    Linear = 1,
    sRGB = 2,
    ST2084 = 3,
    SLog3 = 12,
    HLG = 17,
    ETmvMediaEncoderEncoding_MAX = 18,
}

---@enum ETmvMediaEncoderReferenceWhite
local ETmvMediaEncoderReferenceWhite = {
    None = 0,
    DisableNormalization = 1,
    BT2408 = 2,
    BT1886 = 3,
    Max = 4,
}

---@enum ETmvMediaTranscodeInputSource
local ETmvMediaTranscodeInputSource = {
    File = 0,
    MediaSource = 1,
    ETmvMediaTranscodeInputSource_MAX = 2,
}

---@enum ETmvMediaTranscodeJobStopReason
local ETmvMediaTranscodeJobStopReason = {
    None = 0,
    Completed = 1,
    Cancelled = 2,
    Discarded = 3,
    ETmvMediaTranscodeJobStopReason_MAX = 4,
}

---@enum ETmvMediaTranscodeOutputFormat
local ETmvMediaTranscodeOutputFormat = {
    FileSequence = 0,
    Container = 1,
    ETmvMediaTranscodeOutputFormat_MAX = 2,
}

