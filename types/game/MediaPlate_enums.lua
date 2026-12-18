---@enum EMediaPlateEventState
local EMediaPlateEventState = {
    Play = 0,
    Open = 1,
    Close = 2,
    Pause = 3,
    Reverse = 4,
    Forward = 5,
    Rewind = 6,
    Next = 7,
    Previous = 8,
    PlayReverse = 9,
    JumpToEnd = 10,
    StepForward = 11,
    StepBackward = 12,
    MAX = 13,
}

---@enum EMediaPlateResourceType
local EMediaPlateResourceType = {
    Playlist = 0,
    External = 1,
    Asset = 2,
    EMediaPlateResourceType_MAX = 3,
}

