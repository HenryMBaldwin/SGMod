---@enum ETakeRecorderMode
local ETakeRecorderMode = {
    RecordNewSequence = 0,
    RecordIntoSequence = 1,
    ETakeRecorderMode_MAX = 2,
}

---@enum ETakeRecorderPanelMode
local ETakeRecorderPanelMode = {
    NewRecording = 0,
    RecordingInto = 1,
    EditingPreset = 2,
    ReviewingRecording = 3,
    ETakeRecorderPanelMode_MAX = 4,
}

---@enum ETakeRecorderState
local ETakeRecorderState = {
    PreInitialization = 0,
    CountingDown = 1,
    PreRecord = 2,
    TickingAfterPre = 3,
    Started = 4,
    Stopped = 5,
    Cancelled = 6,
    ETakeRecorderState_MAX = 7,
}

