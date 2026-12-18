---@enum EApvMediaBand
local EApvMediaBand = {
    Band0 = 0,
    Band1 = 1,
    Band2 = 2,
    Band3 = 3,
    EApvMediaBand_MAX = 4,
}

---@enum EApvMediaBitDepth
local EApvMediaBitDepth = {
    BitDepth_10 = 10,
    BitDepth_12 = 12,
    BitDepth_MAX = 13,
}

---@enum EApvMediaChromaFormat
local EApvMediaChromaFormat = {
    YCbCr400 = 0,
    YCbCr422 = 2,
    YCbCr444 = 3,
    YCbCrA4444 = 4,
    YCbCr422_P2 = 5,
    EApvMediaChromaFormat_MAX = 6,
}

---@enum EApvMediaColorMatrix
local EApvMediaColorMatrix = {
    Gbr = 0,
    Bt709 = 1,
    Unspecified = 2,
    Reserved3 = 3,
    Fcc = 4,
    Bt470bg = 5,
    Smpte170m = 6,
    Smpte240m = 7,
    Ycgco = 8,
    Bt2020nc = 9,
    Bt2020c = 10,
    Smpte2085 = 11,
    Chroma_derived_nc = 12,
    Chroma_derived_c = 13,
    Ictcp = 14,
    EApvMediaColorMatrix_MAX = 15,
}

---@enum EApvMediaColorMatrixRange
local EApvMediaColorMatrixRange = {
    Limited = 0,
    Full = 1,
    EApvMediaColorMatrixRange_MAX = 2,
}

---@enum EApvMediaColorSpace
local EApvMediaColorSpace = {
    Reserved0 = 0,
    Bt709 = 1,
    Unspecified = 2,
    Reserved3 = 3,
    Bt470m = 4,
    Bt470bg = 5,
    Smpte170m = 6,
    Smpte240m = 7,
    Film = 8,
    Bt2020 = 9,
    Smpte428 = 10,
    Smpte431 = 11,
    Smpte432 = 12,
    EApvMediaColorSpace_MAX = 13,
}

---@enum EApvMediaColorTransfer
local EApvMediaColorTransfer = {
    Reserved0 = 0,
    Bt709 = 1,
    Unspecified = 2,
    Reserved3 = 3,
    Bt470M = 4,
    Bt470BG = 5,
    Smpte170m = 6,
    Smpte240m = 7,
    Linear = 8,
    Log100 = 9,
    Log316 = 10,
    Iec61966_2_4 = 11,
    Bt1361e = 12,
    Iec61966_2_1 = 13,
    Bt2020_10 = 14,
    Bt2020_12 = 15,
    Smpte2084 = 16,
    Smpte428 = 17,
    Arib_std_b67 = 18,
    EApvMediaColorTransfer_MAX = 19,
}

---@enum EApvMediaPreset
local EApvMediaPreset = {
    Fastest = 0,
    Fast = 1,
    Medium = 2,
    Slow = 3,
    Placebo = 4,
    EApvMediaPreset_MAX = 5,
}

---@enum EApvMediaProfile
local EApvMediaProfile = {
    YCbCr422_10 = 0,
    YCbCr422_12 = 1,
    YCbCr444_10 = 2,
    YCbCr444_12 = 3,
    YCbCr4444_10 = 4,
    YCbCr4444_12 = 5,
    YCbCr400_10 = 6,
    EApvMediaProfile_MAX = 7,
}

