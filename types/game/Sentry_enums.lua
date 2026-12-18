---@enum ESentryAndroidCrashBackend
local ESentryAndroidCrashBackend = {
    NdkSignalHandler = 0,
    TombstoneOnly = 1,
    TombstoneMergedWithNdk = 2,
    ESentryAndroidCrashBackend_MAX = 3,
}

---@enum ESentryCliLogLevel
local ESentryCliLogLevel = {
    Trace = 0,
    Debug = 1,
    Info = 2,
    Warn = 3,
    Error = 4,
    ESentryCliLogLevel_MAX = 5,
}

---@enum ESentryCrashReporterCacheKeep
local ESentryCrashReporterCacheKeep = {
    Default = 0,
    None = 1,
    Offline = 2,
    Always = 3,
    ESentryCrashReporterCacheKeep_MAX = 4,
}

---@enum ESentryCrashReportingMode
local ESentryCrashReportingMode = {
    Minidump = 0,
    NativeStackwalking = 1,
    NativeStackwalkingWithMinidump = 2,
    ESentryCrashReportingMode_MAX = 3,
}

---@enum ESentryCrashedLastRun
local ESentryCrashedLastRun = {
    NotEvaluated = 0,
    NotCrashed = 1,
    Crashed = 2,
    ESentryCrashedLastRun_MAX = 3,
}

---@enum ESentryDatabaseLocation
local ESentryDatabaseLocation = {
    ProjectDirectory = 0,
    ProjectUserDirectory = 1,
    ESentryDatabaseLocation_MAX = 2,
}

---@enum ESentryLevel
local ESentryLevel = {
    Debug = 0,
    Info = 1,
    Warning = 2,
    Error = 3,
    Fatal = 4,
    ESentryLevel_MAX = 5,
}

---@enum ESentryMetricType
local ESentryMetricType = {
    Unknown = 0,
    Counter = 1,
    Gauge = 2,
    Distribution = 3,
    ESentryMetricType_MAX = 4,
}

---@enum ESentryMinidumpMode
local ESentryMinidumpMode = {
    StackOnly = 0,
    Smart = 1,
    Full = 2,
    ESentryMinidumpMode_MAX = 3,
}

---@enum ESentryTracesSamplingType
local ESentryTracesSamplingType = {
    UniformSampleRate = 0,
    TracesSampler = 1,
    ESentryTracesSamplingType_MAX = 2,
}

---@enum ESentryUnit
local ESentryUnit = {
    None = 0,
    Nanosecond = 1,
    Microsecond = 2,
    Millisecond = 3,
    Second = 4,
    Minute = 5,
    Hour = 6,
    Day = 7,
    Week = 8,
    Bit = 9,
    Byte = 10,
    Kilobyte = 11,
    Kibibyte = 12,
    Megabyte = 13,
    Mebibyte = 14,
    Gigabyte = 15,
    Gibibyte = 16,
    Terabyte = 17,
    Tebibyte = 18,
    Petabyte = 19,
    Pebibyte = 20,
    Exabyte = 21,
    Exbibyte = 22,
    Ratio = 23,
    Percent = 24,
    ESentryUnit_MAX = 25,
}

---@enum ESentryVariantType
local ESentryVariantType = {
    Empty = 0,
    Integer = 1,
    Float = 2,
    Bool = 3,
    String = 4,
    Array = 5,
    Map = 6,
    ESentryVariantType_MAX = 7,
}

---@enum EUserConsent
local EUserConsent = {
    Revoked = 0,
    Given = 1,
    Unknown = 2,
    EUserConsent_MAX = 3,
}

