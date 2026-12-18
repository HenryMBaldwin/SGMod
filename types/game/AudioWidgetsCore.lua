---@meta

---@class FAudioMeterChannelInfo
---@field MeterValue float
---@field PeakValue float
---@field ClippingValue float
---@field MeterValueBarStart TOptional<float>
local FAudioMeterChannelInfo = {}



---@class FAudioMeterDefaultColorWidgetStyle : FSlateWidgetStyle
---@field MeterBackgroundColor FLinearColor
---@field MeterValueColor FLinearColor
---@field MeterPeakColor FLinearColor
---@field MeterClippingColor FLinearColor
---@field MeterScaleColor FLinearColor
---@field MeterScaleLabelColor FLinearColor
local FAudioMeterDefaultColorWidgetStyle = {}



---@class FAudioMeterWidgetStyle : FSlateWidgetStyle
---@field MeterValueImage FSlateBrush
---@field BackgroundImage FSlateBrush
---@field MeterBackgroundImage FSlateBrush
---@field MeterValueBackgroundImage FSlateBrush
---@field MeterPeakImage FSlateBrush
---@field MeterClippingImage FSlateBrush
---@field MeterSize FVector2D
---@field MeterPadding FVector2D
---@field MeterValuePadding float
---@field PeakValueWidth float
---@field ClippingValueWidth float
---@field ValueRangeDb FVector2D
---@field bShowScale boolean
---@field bScaleSide boolean
---@field ScaleHashOffset float
---@field ScaleHashWidth float
---@field ScaleHashHeight float
---@field DecibelsPerHash int32
---@field Font FSlateFontInfo
local FAudioMeterWidgetStyle = {}



---@class FLoudnessMeterDisplayOptions
---@field bShowValue boolean
---@field bShowMeter boolean
---@field bHoldMaxForValue boolean
---@field bHoldMaxForMeter boolean
---@field Color FLinearColor
local FLoudnessMeterDisplayOptions = {}



---@class FLoudnessMeterSettings
---@field ConfigVersion int32
---@field LoudnessScaleRange int32
---@field LoudnessScaleOffset int32
---@field LoudnessScaleTarget int32
---@field TruePeakLimit float
---@field TargetColor FLinearColor
---@field bUseRelativeLoudnessScale boolean
---@field bDisplayAnalysisTimer boolean
---@field LongTermLoudness FLoudnessMeterDisplayOptions
---@field ShortTermLoudness FLoudnessMeterDisplayOptions
---@field MomentaryLoudness FLoudnessMeterDisplayOptions
---@field LoudnessRange FLoudnessMeterDisplayOptions
---@field TruePeak FLoudnessMeterDisplayOptions
---@field ValuesOrderingPermutation uint64
---@field MetersOrderingPermutation uint64
local FLoudnessMeterSettings = {}



