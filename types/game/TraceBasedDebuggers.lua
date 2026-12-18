---@meta

---@class FFullSessionInfoRequestMessage
local FFullSessionInfoRequestMessage = {}


---@class FFullSessionInfoResponseMessage
---@field InstanceID FGuid
---@field DebuggerId FGuid
---@field DebuggerSpecificData TArray<FInstancedStruct>
---@field RecordingRequesterId FGuid
local FFullSessionInfoResponseMessage = {}



---@class FRecordingStatusMessage
---@field InstanceID FGuid
---@field DebuggerId FGuid
---@field RequesterId FGuid
---@field ElapsedTime float
---@field BufferedDataBytesSize int64
local FRecordingStatusMessage = {}



---@class FRelayConnectionInfo
---@field Address FString
---@field Port uint16
---@field CertificateAuthority TArray<uint8>
local FRelayConnectionInfo = {}



---@class FSessionPing
---@field ControllerInstanceId FGuid
local FSessionPing = {}



---@class FSessionPong
---@field InstanceID FGuid
---@field SessionId FGuid
---@field SessionName FString
---@field BuildTargetType uint8
local FSessionPong = {}



---@class FStartRecordingCommandMessage
---@field InstanceID FGuid
---@field Target FString
---@field RecordingMode ERecordingMode
---@field TransportMode ETraceTransportMode
local FStartRecordingCommandMessage = {}



---@class FStopRecordingCommandMessage
local FStopRecordingCommandMessage = {}


---@class FTraceConnectionDetails
---@field TraceGuid FGuid
---@field SessionGuid FGuid
---@field TraceTarget FString
---@field Port uint16
---@field TransportMode ETraceTransportMode
---@field CertAuth TArray<uint8>
---@field bIsValid boolean
local FTraceConnectionDetails = {}



---@class FTraceConnectionDetailsMessage
---@field InstanceID FGuid
---@field TraceDetails FTraceConnectionDetails
local FTraceConnectionDetailsMessage = {}



