---@meta

---@class FEscalationState : FStateStruct
---@field bLogEscalate boolean
---@field bDormant boolean
---@field CooloffTime int16
---@field AutoEscalateTime int16
---@field HighestTimePeriod int8
---@field AllTimePeriods TArray<int8>
local FEscalationState = {}



---@class FFastArraySerializer
---@field IDCounter int32
---@field ArrayReplicationKey int32
---@field DeltaFlags EFastArraySerializerDeltaFlags
local FFastArraySerializer = {}



---@class FFastArraySerializerItem
---@field ReplicationID int32
---@field ReplicationKey int32
---@field MostRecentArrayReplicationKey int32
local FFastArraySerializerItem = {}



---@class FNetAnalyticsDataConfig
---@field DataName FName
---@field bEnabled boolean
local FNetAnalyticsDataConfig = {}



---@class FNetFaultState : FEscalationState
---@field bCloseConnection boolean
---@field EscalateQuotaFaultsPerPeriod int16
---@field EscalateQuotaFaultPercentPerPeriod int8
---@field DescalateQuotaFaultsPerPeriod int16
---@field DescalateQuotaFaultPercentPerPeriod int8
---@field EscalateQuotaTimePeriod int8
local FNetFaultState = {}



---@class FRPCAnalyticsThreshold
---@field RPC FName
---@field CountPerSec int32
---@field TimePerSec double
local FRPCAnalyticsThreshold = {}



---@class FRPCDoSState
---@field bLogEscalate boolean
---@field bSendEscalateAnalytics boolean
---@field bKickPlayer boolean
---@field bTrackRecentRPCs boolean
---@field EscalateQuotaRPCsPerFrame int16
---@field EscalateTimeQuotaMSPerFrame int16
---@field EscalateQuotaRPCsPerPeriod int16
---@field EscalateTimeQuotaMSPerPeriod int16
---@field EscalateQuotaTimePeriod int8
---@field EscalationCountTolerance int8
---@field EscalationTimeToleranceMS int16
---@field RPCRepeatLimitPerPeriod int16
---@field RPCRepeatLimitMSPerPeriod int16
---@field RPCRepeatLimitTimePeriod int8
---@field CooloffTime int16
---@field AutoEscalateTime int16
local FRPCDoSState = {}



---@class FRPCDoSStateConfig : FRPCDoSState
local FRPCDoSStateConfig = {}


---@class FStateStruct
---@field StateName FString
local FStateStruct = {}



---@class UEscalationManagerConfig : UStatePerObjectConfig
---@field EscalationSeverity TArray<FString>
local UEscalationManagerConfig = {}



---@class UNetAnalyticsAggregatorConfig : UObject
---@field NetAnalyticsData TArray<FNetAnalyticsDataConfig>
local UNetAnalyticsAggregatorConfig = {}



---@class URPCDoSDetectionConfig : UObject
---@field bRPCDoSDetection boolean
---@field bRPCDoSAnalytics boolean
---@field HitchTimeQuotaMS int32
---@field HitchSuspendDetectionTimeMS int32
---@field DetectionSeverity TArray<FString>
---@field InitialConnectToleranceMS int32
---@field RPCBlockAllowlist TArray<FName>
---@field RPCAnalyticsThresholds TArray<FRPCAnalyticsThreshold>
---@field RPCAnalyticsOverrideChance double
local URPCDoSDetectionConfig = {}



---@class UStatePerObjectConfig : UObject
---@field PerObjectConfigSection FString
---@field bEnabled boolean
local UStatePerObjectConfig = {}



