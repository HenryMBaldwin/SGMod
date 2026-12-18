---@meta

---@class FAutomaticBreadcrumbs
---@field bOnMapLoadingStarted boolean
---@field bOnMapLoaded boolean
---@field bOnGameStateClassChanged boolean
---@field bOnGameSessionIDChanged boolean
---@field bOnUserActivityStringChanged boolean
local FAutomaticBreadcrumbs = {}



---@class FAutomaticBreadcrumbsForLogs
---@field bOnFatalLog boolean
---@field bOnErrorLog boolean
---@field bOnWarningLog boolean
---@field bOnInfoLog boolean
---@field bOnDebugLog boolean
local FAutomaticBreadcrumbsForLogs = {}



---@class FEnableBuildConfigurations
---@field bEnableDebug boolean
---@field bEnableDebugGame boolean
---@field bEnableDevelopment boolean
---@field bEnableTest boolean
---@field bEnableShipping boolean
local FEnableBuildConfigurations = {}



---@class FEnableBuildTargets
---@field bEnableClient boolean
---@field bEnableGame boolean
---@field bEnableEditor boolean
---@field bEnableServer boolean
---@field bEnableProgram boolean
local FEnableBuildTargets = {}



---@class FSentryCrashReporterAppearance
---@field bOverrideWindowTitle boolean
---@field WindowTitle FString
---@field bOverrideHeaderText boolean
---@field HeaderText FString
---@field bOverrideHeaderDescription boolean
---@field HeaderDescription FString
---@field bOverrideSubmitButtonLabel boolean
---@field SubmitButtonLabel FString
---@field bOverrideCancelButtonLabel boolean
---@field CancelButtonLabel FString
---@field bOverrideAccentColor boolean
---@field AccentColor FColor
---@field bWindowClosable boolean
---@field CacheKeep ESentryCrashReporterCacheKeep
---@field Imagery FSentryCrashReporterImagery
local FSentryCrashReporterAppearance = {}



---@class FSentryCrashReporterImagery
---@field bOverrideAppLogo boolean
local FSentryCrashReporterImagery = {}



---@class FSentryReplayInfo
---@field ReplayId FString
---@field ReplayType FString
---@field SegmentID int32
---@field StartTimestampSec double
---@field EndTimestampSec double
---@field Width int32
---@field Height int32
---@field DurationMs int64
---@field SizeBytes int64
---@field FrameCount int32
---@field FrameRate int32
local FSentryReplayInfo = {}



---@class FSentrySessionReplayOptions
---@field FragmentSeconds float
---@field RotationIntervalSeconds float
---@field FrameRate int32
---@field BitrateKbps int32
local FSentrySessionReplayOptions = {}



---@class FSentryTransactionOptions
---@field CustomSamplingContext TMap<FString, FSentryVariant>
---@field BindToScope boolean
local FSentryTransactionOptions = {}



---@class FSentryUnit
local FSentryUnit = {}


---@class FSentryVariant
local FSentryVariant = {}


---@class FStructuredLoggingLevels
---@field bOnFatalLog boolean
---@field bOnErrorLog boolean
---@field bOnWarningLog boolean
---@field bOnInfoLog boolean
---@field bOnDebugLog boolean
local FStructuredLoggingLevels = {}



---@class FTagsPromotion
---@field bPromoteBuildConfiguration boolean
---@field bPromoteTargetType boolean
---@field bPromoteEngineMode boolean
---@field bPromoteIsGame boolean
---@field bPromoteIsStandalone boolean
---@field bPromoteIsUnattended boolean
local FTagsPromotion = {}



---@class USentryAttachment : UObject
local USentryAttachment = {}

---@param Path FString
---@param Filename FString
---@param ContentType FString
function USentryAttachment:InitializeWithPath(Path, Filename, ContentType) end
---@param Data TArray<uint8>
---@param Filename FString
---@param ContentType FString
function USentryAttachment:InitializeWithData(Data, Filename, ContentType) end
function USentryAttachment:GetPath() end
function USentryAttachment:GetFilename() end
function USentryAttachment:GetData() end
function USentryAttachment:GetContentType() end


---@class USentryBeforeBreadcrumbHandler : UObject
local USentryBeforeBreadcrumbHandler = {}

---@param Breadcrumb USentryBreadcrumb
---@param Hint USentryHint
function USentryBeforeBreadcrumbHandler:HandleBeforeBreadcrumb(Breadcrumb, Hint) end


---@class USentryBeforeLogHandler : UObject
local USentryBeforeLogHandler = {}

---@param LogData USentryLog
function USentryBeforeLogHandler:HandleBeforeLog(LogData) end


---@class USentryBeforeMetricHandler : UObject
local USentryBeforeMetricHandler = {}

---@param Metric USentryMetric
function USentryBeforeMetricHandler:HandleBeforeMetric(Metric) end


---@class USentryBeforeSendHandler : UObject
local USentryBeforeSendHandler = {}

---@param Event USentryEvent
---@param Hint USentryHint
function USentryBeforeSendHandler:HandleBeforeSend(Event, Hint) end


---@class USentryBreadcrumb : UObject
local USentryBreadcrumb = {}

---@param Type FString
function USentryBreadcrumb:SetType(Type) end
---@param Message FString
function USentryBreadcrumb:SetMessage(Message) end
---@param Level ESentryLevel
function USentryBreadcrumb:SetLevel(Level) end
---@param Data TMap<FString, FSentryVariant>
function USentryBreadcrumb:SetData(Data) end
---@param Category FString
function USentryBreadcrumb:SetCategory(Category) end
function USentryBreadcrumb:Initialize() end
function USentryBreadcrumb:GetType() end
function USentryBreadcrumb:GetMessage() end
function USentryBreadcrumb:GetLevel() end
function USentryBreadcrumb:GetData() end
function USentryBreadcrumb:GetCategory() end


---@class USentryEvent : UObject
local USentryEvent = {}

---@param Key FString
---@param Value FString
function USentryEvent:TryGetTag(Key, Value) end
---@param Key FString
---@param Value FSentryVariant
function USentryEvent:TryGetExtra(Key, Value) end
---@param Key FString
---@param Value TMap<FString, FSentryVariant>
function USentryEvent:TryGetContext(Key, Value) end
---@param Tags TMap<FString, FString>
function USentryEvent:SetTags(Tags) end
---@param Key FString
---@param Value FString
function USentryEvent:SetTag(Key, Value) end
---@param Message FString
function USentryEvent:SetMessage(Message) end
---@param Level ESentryLevel
function USentryEvent:SetLevel(Level) end
---@param Fingerprint TArray<FString>
function USentryEvent:SetFingerprint(Fingerprint) end
---@param Extras TMap<FString, FSentryVariant>
function USentryEvent:SetExtras(Extras) end
---@param Key FString
---@param Value FSentryVariant
function USentryEvent:SetExtra(Key, Value) end
---@param Key FString
---@param Values TMap<FString, FSentryVariant>
function USentryEvent:SetContext(Key, Values) end
---@param Key FString
function USentryEvent:RemoveTag(Key) end
---@param Key FString
function USentryEvent:RemoveExtra(Key) end
---@param Key FString
function USentryEvent:RemoveContext(Key) end
function USentryEvent:IsCrash() end
function USentryEvent:IsAnr() end
function USentryEvent:Initialize() end
function USentryEvent:GetTags() end
---@param Key FString
function USentryEvent:GetTag(Key) end
function USentryEvent:GetMessage() end
function USentryEvent:GetLevel() end
function USentryEvent:GetId() end
function USentryEvent:GetFingerprint() end
function USentryEvent:GetExtras() end
---@param Key FString
function USentryEvent:GetExtra(Key) end
---@param Key FString
function USentryEvent:GetContext(Key) end


---@class USentryFeedback : UObject
local USentryFeedback = {}

---@param Name FString
function USentryFeedback:SetName(Name) end
---@param Email FString
function USentryFeedback:SetContactEmail(Email) end
---@param EventId FString
function USentryFeedback:SetAssociatedEvent(EventId) end
---@param Message FString
function USentryFeedback:Initialize(Message) end
function USentryFeedback:GetName() end
function USentryFeedback:GetMessage() end
function USentryFeedback:GetContactEmail() end
function USentryFeedback:GetAssociatedEvent() end
---@param Attachment USentryAttachment
function USentryFeedback:AddAttachment(Attachment) end


---@class USentryHint : UObject
local USentryHint = {}

function USentryHint:Initialize() end
---@param Attachment USentryAttachment
function USentryHint:AddAttachment(Attachment) end


---@class USentryLibrary : UBlueprintFunctionLibrary
local USentryLibrary = {}

---@param Email FString
---@param ID FString
---@param UserName FString
---@param IpAddress FString
---@param Data TMap<FString, FString>
function USentryLibrary:CreateSentryUser(Email, ID, UserName, IpAddress, Data) end
---@param Name FString
---@param Operation FString
function USentryLibrary:CreateSentryTransactionContext(Name, Operation) end
---@param Message FString
---@param Name FString
---@param Email FString
---@param EventId FString
function USentryLibrary:CreateSentryFeedback(Message, Name, Email, EventId) end
---@param Message FString
---@param Level ESentryLevel
function USentryLibrary:CreateSentryEvent(Message, Level) end
---@param Message FString
---@param Type FString
---@param Category FString
---@param Data TMap<FString, FSentryVariant>
---@param Level ESentryLevel
function USentryLibrary:CreateSentryBreadcrumb(Message, Type, Category, Data, Level) end
---@param Path FString
---@param Filename FString
---@param ContentType FString
function USentryLibrary:CreateSentryAttachmentWithPath(Path, Filename, ContentType) end
---@param Data TArray<uint8>
---@param Filename FString
---@param ContentType FString
function USentryLibrary:CreateSentryAttachmentWithData(Data, Filename, ContentType) end


---@class USentryLog : UObject
---@field Body FString
---@field Level ESentryLevel
local USentryLog = {}

---@param Key FString
---@param Value FSentryVariant
function USentryLog:TryGetAttribute(Key, Value) end
---@param Level ESentryLevel
function USentryLog:SetLevel(Level) end
---@param Body FString
function USentryLog:SetBody(Body) end
---@param Key FString
---@param Value FSentryVariant
function USentryLog:SetAttribute(Key, Value) end
---@param Key FString
function USentryLog:RemoveAttribute(Key) end
function USentryLog:Initialize() end
function USentryLog:GetLevel() end
function USentryLog:GetBody() end
---@param Key FString
function USentryLog:GetAttribute(Key) end
---@param Attributes TMap<FString, FSentryVariant>
function USentryLog:AddAttributes(Attributes) end


---@class USentryMetric : UObject
local USentryMetric = {}

---@param Key FString
---@param Value FSentryVariant
function USentryMetric:TryGetAttribute(Key, Value) end
---@param Value float
function USentryMetric:SetValue(Value) end
---@param Unit FSentryUnit
function USentryMetric:SetUnit(Unit) end
---@param Type ESentryMetricType
function USentryMetric:SetType(Type) end
---@param Name FString
function USentryMetric:SetName(Name) end
---@param Key FString
---@param Value FSentryVariant
function USentryMetric:SetAttribute(Key, Value) end
---@param Key FString
function USentryMetric:RemoveAttribute(Key) end
function USentryMetric:Initialize() end
function USentryMetric:GetValue() end
function USentryMetric:GetUnit() end
function USentryMetric:GetType() end
function USentryMetric:GetName() end
---@param Key FString
function USentryMetric:GetAttribute(Key) end
---@param Attributes TMap<FString, FSentryVariant>
function USentryMetric:AddAttributes(Attributes) end


---@class USentrySamplingContext : UObject
local USentrySamplingContext = {}

function USentrySamplingContext:GetTransactionContext() end
function USentrySamplingContext:GetCustomSamplingContext() end


---@class USentryScope : UObject
local USentryScope = {}

---@param Key FString
---@param Value FString
function USentryScope:TryGetTag(Key, Value) end
---@param Key FString
---@param Value FSentryVariant
function USentryScope:TryGetExtra(Key, Value) end
---@param Key FString
---@param Value TMap<FString, FSentryVariant>
function USentryScope:TryGetContext(Key, Value) end
---@param Tags TMap<FString, FString>
function USentryScope:SetTags(Tags) end
---@param Key FString
---@param Value FString
function USentryScope:SetTag(Key, Value) end
---@param Level ESentryLevel
function USentryScope:SetLevel(Level) end
---@param Fingerprint TArray<FString>
function USentryScope:SetFingerprint(Fingerprint) end
---@param Extras TMap<FString, FSentryVariant>
function USentryScope:SetExtras(Extras) end
---@param Key FString
---@param Value FSentryVariant
function USentryScope:SetExtra(Key, Value) end
---@param Key FString
---@param Values TMap<FString, FSentryVariant>
function USentryScope:SetContext(Key, Values) end
---@param Key FString
function USentryScope:RemoveTag(Key) end
---@param Key FString
function USentryScope:RemoveExtra(Key) end
---@param Key FString
function USentryScope:RemoveContext(Key) end
function USentryScope:Initialize() end
function USentryScope:GetTags() end
---@param Key FString
function USentryScope:GetTag(Key) end
function USentryScope:GetLevel() end
function USentryScope:GetFingerprint() end
function USentryScope:GetExtras() end
---@param Key FString
function USentryScope:GetExtra(Key) end
---@param Key FString
function USentryScope:GetContext(Key) end
function USentryScope:ClearBreadcrumbs() end
function USentryScope:ClearAttachments() end
function USentryScope:Clear() end
---@param Breadcrumb USentryBreadcrumb
function USentryScope:AddBreadcrumb(Breadcrumb) end
---@param Attachment USentryAttachment
function USentryScope:AddAttachment(Attachment) end


---@class USentrySettings : UObject
---@field InitAutomatically boolean
---@field Dsn FString
---@field Debug boolean
---@field Environment FString
---@field Dist FString
---@field SampleRate float
---@field EnableAutoLogAttachment boolean
---@field AttachStacktrace boolean
---@field SendDefaultPii boolean
---@field AttachScreenshot boolean
---@field EnableOutOfProcessScreenshots boolean
---@field AttachGpuDump boolean
---@field MaxAttachmentSize int32
---@field EnableLargeAttachments boolean
---@field EnableStructuredLogging boolean
---@field StructuredLoggingCategories TArray<FString>
---@field StructuredLoggingLevels FStructuredLoggingLevels
---@field bSendBreadcrumbsWithStructuredLogging boolean
---@field EnableMetrics boolean
---@field EnableAutoFrameTimeMetrics boolean
---@field FrameTimeSampleInterval int32
---@field EnableAutoGameStatsMetrics boolean
---@field GameStatsSampleInterval int32
---@field EnableAutoGCMetrics boolean
---@field EnableAutoNetworkMetrics boolean
---@field NetworkMetricsSampleInterval int32
---@field MaxBreadcrumbs int32
---@field AutomaticBreadcrumbs FAutomaticBreadcrumbs
---@field AutomaticBreadcrumbsForLogs FAutomaticBreadcrumbsForLogs
---@field EnableAutoSessionTracking boolean
---@field SessionTimeout int32
---@field OverrideReleaseName boolean
---@field Release FString
---@field BeforeSendHandler TSubclassOf<USentryBeforeSendHandler>
---@field BeforeBreadcrumbHandler TSubclassOf<USentryBeforeBreadcrumbHandler>
---@field BeforeLogHandler TSubclassOf<USentryBeforeLogHandler>
---@field BeforeMetricHandler TSubclassOf<USentryBeforeMetricHandler>
---@field EnableAutoCrashCapturing boolean
---@field UseProxy boolean
---@field ProxyUrl FString
---@field DatabaseLocation ESentryDatabaseLocation
---@field UseNativeBackend boolean
---@field MinidumpMode ESentryMinidumpMode
---@field CrashReportingMode ESentryCrashReportingMode
---@field CrashpadWaitForUpload boolean
---@field EnableOnCrashLogging boolean
---@field ShutdownTimeout int32
---@field EnableExternalCrashReporter boolean
---@field CrashReporterAppearance FSentryCrashReporterAppearance
---@field EnableHangTracking boolean
---@field HangTimeoutDuration float
---@field UseNativeHangTracking boolean
---@field AttachSessionReplay boolean
---@field SessionReplayDurationMs uint32
---@field SessionReplayOptions FSentrySessionReplayOptions
---@field EnableOfflineCaching boolean
---@field CacheMaxItems int32
---@field CacheMaxSize int32
---@field CacheMaxAge int32
---@field InAppInclude TArray<FString>
---@field InAppExclude TArray<FString>
---@field EnableAppNotRespondingTracking boolean
---@field AppNotRespondingTimeout float
---@field AndroidCrashBackend ESentryAndroidCrashBackend
---@field EnableTracing boolean
---@field SamplingType ESentryTracesSamplingType
---@field TracesSampleRate float
---@field TracesSampler TSubclassOf<USentryTraceSampler>
---@field EditorDsn FString
---@field TagsPromotion FTagsPromotion
---@field EnableBuildConfigurations FEnableBuildConfigurations
---@field EnableBuildTargets FEnableBuildTargets
---@field EnableForPromotedBuildsOnly boolean
---@field UploadSymbolsAutomatically boolean
---@field ProjectName FString
---@field OrgName FString
---@field AuthToken FString
---@field IncludeSources boolean
---@field DiagnosticLevel ESentryCliLogLevel
---@field UseLegacyGradlePlugin boolean
---@field CrashReporterUrl FString
---@field EnableCrashReporterContextPropagation boolean
---@field bRequireUserConsent boolean
---@field bDefaultUserConsentGiven boolean
local USentrySettings = {}



---@class USentrySpan : UObject
local USentrySpan = {}

---@param Operation FString
---@param Description FString
---@param Timestamp int64
---@param BindToScope boolean
function USentrySpan:StartChildWithTimestamp(Operation, Description, Timestamp, BindToScope) end
---@param Operation FString
---@param Description FString
---@param BindToScope boolean
function USentrySpan:StartChild(Operation, Description, BindToScope) end
---@param Key FString
---@param Value FString
function USentrySpan:SetTag(Key, Value) end
---@param Key FString
---@param Values TMap<FString, FSentryVariant>
function USentrySpan:SetData(Key, Values) end
---@param Key FString
function USentrySpan:RemoveTag(Key) end
---@param Key FString
function USentrySpan:RemoveData(Key) end
function USentrySpan:IsFinished() end
---@param Name FString
---@param Value FString
function USentrySpan:GetTrace(Name, Value) end
---@param Timestamp int64
function USentrySpan:FinishWithTimestamp(Timestamp) end
function USentrySpan:Finish() end


---@class USentrySubsystem : UEngineSubsystem
---@field BeforeSendHandler USentryBeforeSendHandler
---@field BeforeBreadcrumbHandler USentryBeforeBreadcrumbHandler
---@field BeforeLogHandler USentryBeforeLogHandler
---@field BeforeMetricHandler USentryBeforeMetricHandler
---@field TraceSampler USentryTraceSampler
local USentrySubsystem = {}

---@param Context USentryTransactionContext
---@param Timestamp int64
---@param BindToScope boolean
function USentrySubsystem:StartTransactionWithContextAndTimestamp(Context, Timestamp, BindToScope) end
---@param Context USentryTransactionContext
---@param Options FSentryTransactionOptions
function USentrySubsystem:StartTransactionWithContextAndOptions(Context, Options) end
---@param Context USentryTransactionContext
---@param BindToScope boolean
function USentrySubsystem:StartTransactionWithContext(Context, BindToScope) end
---@param Name FString
---@param Operation FString
---@param BindToScope boolean
function USentrySubsystem:StartTransaction(Name, Operation, BindToScope) end
function USentrySubsystem:StartSession() end
---@param User USentryUser
function USentrySubsystem:SetUser(User) end
---@param Key FString
---@param Value FString
function USentrySubsystem:SetTag(Key, Value) end
---@param Release FString
function USentrySubsystem:SetRelease(Release) end
---@param Level ESentryLevel
function USentrySubsystem:SetLevel(Level) end
---@param Environment FString
function USentrySubsystem:SetEnvironment(Environment) end
---@param Key FString
---@param Values TMap<FString, FSentryVariant>
function USentrySubsystem:SetContext(Key, Values) end
---@param Key FString
---@param Value FSentryVariant
function USentrySubsystem:SetAttribute(Key, Value) end
function USentrySubsystem:RevokeUserConsent() end
function USentrySubsystem:RemoveUser() end
---@param Key FString
function USentrySubsystem:RemoveTag(Key) end
---@param Key FString
function USentrySubsystem:RemoveAttribute(Key) end
---@param Message FString
---@param Attributes TMap<FString, FSentryVariant>
---@param Category FString
function USentrySubsystem:LogWarningWithAttributes(Message, Attributes, Category) end
---@param Message FString
---@param Category FString
function USentrySubsystem:LogWarning(Message, Category) end
---@param Message FString
---@param Attributes TMap<FString, FSentryVariant>
---@param Category FString
function USentrySubsystem:LogInfoWithAttributes(Message, Attributes, Category) end
---@param Message FString
---@param Category FString
function USentrySubsystem:LogInfo(Message, Category) end
---@param Message FString
---@param Attributes TMap<FString, FSentryVariant>
---@param Category FString
function USentrySubsystem:LogFatalWithAttributes(Message, Attributes, Category) end
---@param Message FString
---@param Category FString
function USentrySubsystem:LogFatal(Message, Category) end
---@param Message FString
---@param Attributes TMap<FString, FSentryVariant>
---@param Category FString
function USentrySubsystem:LogErrorWithAttributes(Message, Attributes, Category) end
---@param Message FString
---@param Category FString
function USentrySubsystem:LogError(Message, Category) end
---@param Message FString
---@param Attributes TMap<FString, FSentryVariant>
---@param Category FString
function USentrySubsystem:LogDebugWithAttributes(Message, Attributes, Category) end
---@param Message FString
---@param Category FString
function USentrySubsystem:LogDebug(Message, Category) end
function USentrySubsystem:IsUserConsentRequired() end
function USentrySubsystem:IsSupportedForCurrentSettings() end
function USentrySubsystem:IsEnabled() end
function USentrySubsystem:IsCrashedLastRun() end
---@param OnConfigureSettings FInitializeWithSettingsOnConfigureSettings
function USentrySubsystem:InitializeWithSettings(OnConfigureSettings) end
function USentrySubsystem:Initialize() end
function USentrySubsystem:GiveUserConsent() end
function USentrySubsystem:GetUserConsent() end
function USentrySubsystem:EndSession() end
---@param SentryTrace FString
---@param BaggageHeaders TArray<FString>
function USentrySubsystem:ContinueTrace(SentryTrace, BaggageHeaders) end
function USentrySubsystem:Close() end
function USentrySubsystem:ClearBreadcrumbs() end
function USentrySubsystem:ClearAttachments() end
---@param Message FString
---@param OnConfigureScope FCaptureMessageWithScopeOnConfigureScope
---@param Level ESentryLevel
function USentrySubsystem:CaptureMessageWithScope(Message, OnConfigureScope, Level) end
---@param Message FString
---@param Level ESentryLevel
function USentrySubsystem:CaptureMessage(Message, Level) end
---@param Message FString
---@param Name FString
---@param Email FString
---@param EventId FString
function USentrySubsystem:CaptureFeedbackWithParams(Message, Name, Email, EventId) end
---@param Feedback USentryFeedback
function USentrySubsystem:CaptureFeedback(Feedback) end
---@param Event USentryEvent
---@param OnConfigureScope FCaptureEventWithScopeOnConfigureScope
function USentrySubsystem:CaptureEventWithScope(Event, OnConfigureScope) end
---@param Event USentryEvent
function USentrySubsystem:CaptureEvent(Event) end
---@param Key FString
---@param Value float
---@param Unit FSentryUnit
---@param Attributes TMap<FString, FSentryVariant>
function USentrySubsystem:AddGaugeWithAttributes(Key, Value, Unit, Attributes) end
---@param Key FString
---@param Value float
---@param Unit FSentryUnit
function USentrySubsystem:AddGauge(Key, Value, Unit) end
---@param Key FString
---@param Value float
---@param Unit FSentryUnit
---@param Attributes TMap<FString, FSentryVariant>
function USentrySubsystem:AddDistributionWithAttributes(Key, Value, Unit, Attributes) end
---@param Key FString
---@param Value float
---@param Unit FSentryUnit
function USentrySubsystem:AddDistribution(Key, Value, Unit) end
---@param Key FString
---@param Value int32
---@param Attributes TMap<FString, FSentryVariant>
function USentrySubsystem:AddCountWithAttributes(Key, Value, Attributes) end
---@param Key FString
---@param Value int32
function USentrySubsystem:AddCount(Key, Value) end
---@param Message FString
---@param Category FString
---@param Type FString
---@param Data TMap<FString, FSentryVariant>
---@param Level ESentryLevel
function USentrySubsystem:AddBreadcrumbWithParams(Message, Category, Type, Data, Level) end
---@param Breadcrumb USentryBreadcrumb
function USentrySubsystem:AddBreadcrumb(Breadcrumb) end
---@param Attachment USentryAttachment
function USentrySubsystem:AddAttachment(Attachment) end


---@class USentryTraceSampler : UObject
local USentryTraceSampler = {}

---@param samplingContext USentrySamplingContext
---@param samplingValue float
function USentryTraceSampler:Sample(samplingContext, samplingValue) end


---@class USentryTransaction : UObject
local USentryTransaction = {}

---@param Operation FString
---@param Description FString
---@param Timestamp int64
---@param BindToScope boolean
function USentryTransaction:StartChildSpanWithTimestamp(Operation, Description, Timestamp, BindToScope) end
---@param Operation FString
---@param Description FString
---@param BindToScope boolean
function USentryTransaction:StartChildSpan(Operation, Description, BindToScope) end
---@param Key FString
---@param Value FString
function USentryTransaction:SetTag(Key, Value) end
---@param Name FString
function USentryTransaction:SetName(Name) end
---@param Key FString
---@param Values TMap<FString, FSentryVariant>
function USentryTransaction:SetData(Key, Values) end
---@param Key FString
function USentryTransaction:RemoveTag(Key) end
---@param Key FString
function USentryTransaction:RemoveData(Key) end
function USentryTransaction:IsFinished() end
---@param Name FString
---@param Value FString
function USentryTransaction:GetTrace(Name, Value) end
---@param Timestamp int64
function USentryTransaction:FinishWithTimestamp(Timestamp) end
function USentryTransaction:Finish() end


---@class USentryTransactionContext : UObject
local USentryTransactionContext = {}

---@param Name FString
---@param Operation FString
function USentryTransactionContext:Initialize(Name, Operation) end
function USentryTransactionContext:GetOperation() end
function USentryTransactionContext:GetName() end


---@class USentryUnitHelper : UBlueprintFunctionLibrary
local USentryUnitHelper = {}

---@param Unit FSentryUnit
function USentryUnitHelper:ToString(Unit) end
---@param Unit ESentryUnit
function USentryUnitHelper:MakeSentryUnit(Unit) end
---@param Unit FString
function USentryUnitHelper:MakeSentryCustomUnit(Unit) end


---@class USentryUser : UObject
local USentryUser = {}

---@param UserName FString
function USentryUser:SetUsername(UserName) end
---@param IpAddress FString
function USentryUser:SetIpAddress(IpAddress) end
---@param ID FString
function USentryUser:SetId(ID) end
---@param Email FString
function USentryUser:SetEmail(Email) end
---@param Data TMap<FString, FString>
function USentryUser:SetData(Data) end
function USentryUser:GetUsername() end
function USentryUser:GetIpAddress() end
function USentryUser:GetId() end
function USentryUser:GetEmail() end
function USentryUser:GetData() end


---@class USentryVariantHelper : UBlueprintFunctionLibrary
local USentryVariantHelper = {}

---@param Variant FSentryVariant
---@param Value FString
function USentryVariantHelper:TryGetString(Variant, Value) end
---@param Variant FSentryVariant
---@param Value TMap<FString, FSentryVariant>
function USentryVariantHelper:TryGetMap(Variant, Value) end
---@param Variant FSentryVariant
---@param Value int32
function USentryVariantHelper:TryGetInteger(Variant, Value) end
---@param Variant FSentryVariant
---@param Value float
function USentryVariantHelper:TryGetFloat(Variant, Value) end
---@param Variant FSentryVariant
---@param Value boolean
function USentryVariantHelper:TryGetBool(Variant, Value) end
---@param Variant FSentryVariant
---@param Value TArray<FSentryVariant>
function USentryVariantHelper:TryGetArray(Variant, Value) end
---@param Value FString
function USentryVariantHelper:MakeSentryVariantFromString(Value) end
---@param Value TMap<FString, FSentryVariant>
function USentryVariantHelper:MakeSentryVariantFromMap(Value) end
---@param Value int32
function USentryVariantHelper:MakeSentryVariantFromInteger(Value) end
---@param Value float
function USentryVariantHelper:MakeSentryVariantFromFloat(Value) end
---@param Value boolean
function USentryVariantHelper:MakeSentryVariantFromBool(Value) end
---@param Value TArray<FSentryVariant>
function USentryVariantHelper:MakeSentryVariantFromArray(Value) end
---@param Variant FSentryVariant
function USentryVariantHelper:GetType(Variant) end
---@param Variant FSentryVariant
function USentryVariantHelper:GetString(Variant) end
---@param Variant FSentryVariant
function USentryVariantHelper:GetMap(Variant) end
---@param Variant FSentryVariant
function USentryVariantHelper:GetInteger(Variant) end
---@param Variant FSentryVariant
function USentryVariantHelper:GetFloat(Variant) end
---@param Variant FSentryVariant
function USentryVariantHelper:GetBool(Variant) end
---@param Variant FSentryVariant
function USentryVariantHelper:GetArray(Variant) end
---@param Value FString
function USentryVariantHelper:Conv_StringToFSentryVariant(Value) end
---@param Value TMap<FString, FSentryVariant>
function USentryVariantHelper:Conv_MapToFSentryVariant(Value) end
---@param Value int32
function USentryVariantHelper:Conv_IntToFSentryVariant(Value) end
---@param Value float
function USentryVariantHelper:Conv_FloatToFSentryVariant(Value) end
---@param Value boolean
function USentryVariantHelper:Conv_BoolToFSentryVariant(Value) end
---@param Value TArray<FSentryVariant>
function USentryVariantHelper:Conv_ArrayToFSentryVariant(Value) end


