---@enum EConstantQFFTSizeEnum
local EConstantQFFTSizeEnum = {
    Min = 0,
    XXSmall = 1,
    XSmall = 2,
    Small = 3,
    Medium = 4,
    Large = 5,
    XLarge = 6,
    XXLarge = 7,
    Max = 8,
}

---@enum EConstantQNormalizationEnum
local EConstantQNormalizationEnum = {
    EqualEuclideanNorm = 0,
    EqualEnergy = 1,
    EqualAmplitude = 2,
    EConstantQNormalizationEnum_MAX = 3,
}

---@enum ELoudnessCurveTypeEnum
local ELoudnessCurveTypeEnum = {
    A = 0,
    B = 1,
    C = 2,
    D = 3,
    K = 4,
    None = 5,
    ELoudnessCurveTypeEnum_MAX = 6,
}

---@enum ELoudnessNRTCurveTypeEnum
local ELoudnessNRTCurveTypeEnum = {
    A = 0,
    B = 1,
    C = 2,
    D = 3,
    K = 4,
    None = 5,
    ELoudnessNRTCurveTypeEnum_MAX = 6,
}

---@enum EMeterPeakType
local EMeterPeakType = {
    MeanSquared = 0,
    RootMeanSquared = 1,
    Peak = 2,
    TruePeak = 3,
    Count = 4,
    EMeterPeakType_MAX = 5,
}

