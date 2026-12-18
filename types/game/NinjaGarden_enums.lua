---@enum ECustomMovementMode
local ECustomMovementMode = {
    MOVE_Sliding = 0,
    MOVE_MAX = 1,
}

---@enum EForceFeedbackStrength
local EForceFeedbackStrength = {
    Light = 0,
    Medium = 1,
    Heavy = 2,
    EForceFeedbackStrength_MAX = 3,
}

---@enum EItemRarity
local EItemRarity = {
    Common = 0,
    Rare = 1,
    Legendary = 2,
    EItemRarity_MAX = 3,
}

---@enum ELocalMultiplayerInteractionMode
local ELocalMultiplayerInteractionMode = {
    PrimaryOnly = 0,
    SingleToggle = 1,
    Simultaneous = 2,
    ELocalMultiplayerInteractionMode_MAX = 3,
}

---@enum ENG_AbilityActivationPolicy
local ENG_AbilityActivationPolicy = {
    OnInputTriggered = 0,
    WhileInputActive = 1,
    WhenGranted = 2,
    OnlyPassiveActivation = 3,
    ENG_MAX = 4,
}

---@enum ENG_AbilityType
local ENG_AbilityType = {
    NONE = 0,
    Primary = 1,
    Secondary = 2,
    Special = 3,
    Utility = 4,
    ENG_MAX = 5,
}

---@enum ENG_AntiAliasingMethod
local ENG_AntiAliasingMethod = {
    None = 0,
    FXAA = 1,
    TAA = 2,
    TSR = 4,
    ENG_MAX = 5,
}

---@enum ENG_CardinalDirection
local ENG_CardinalDirection = {
    Forward = 0,
    Backward = 1,
    Left = 2,
    Right = 3,
    ENG_MAX = 4,
}

---@enum ENG_ChallengeRoomSize
local ENG_ChallengeRoomSize = {
    Small = 0,
    Medium = 1,
    Large = 2,
    ENG_MAX = 3,
}

---@enum ENG_CommitOrEnd
local ENG_CommitOrEnd = {
    Committed = 0,
    Ended = 1,
    ENG_MAX = 2,
}

---@enum ENG_DamageScaling
local ENG_DamageScaling = {
    None = 0,
    C = 1,
    B = 2,
    A = 3,
    S = 4,
    SS = 5,
    ENG_MAX = 6,
}

---@enum ENG_DeathState
local ENG_DeathState = {
    Alive = 0,
    Death_Downed = 1,
    Death_Dying = 2,
    Death_Dead = 3,
    ENG_MAX = 4,
}

---@enum ENG_DebugSettingType
local ENG_DebugSettingType = {
    Float = 0,
    Bool = 1,
    Int = 2,
    String = 3,
    ENG_MAX = 4,
}

---@enum ENG_DialogResult
local ENG_DialogResult = {
    Confirmed = 0,
    Declined = 1,
    Cancelled = 2,
    Killed = 3,
    Unknown = 4,
    ENG_MAX = 5,
}

---@enum ENG_Difficulty
local ENG_Difficulty = {
    Easy = 0,
    Normal = 1,
    Hard = 2,
    ENG_MAX = 3,
}

---@enum ENG_Domain
local ENG_Domain = {
    Majin = 0,
    Attaresh = 1,
    Neutral = 2,
    Debug = 255,
    ENG_MAX = 256,
}

---@enum ENG_FootstepType
local ENG_FootstepType = {
    None = 0,
    Right = 1,
    Left = 2,
    ENG_MAX = 3,
}

---@enum ENG_FramePacingMode
local ENG_FramePacingMode = {
    DesktopStyle = 0,
    ConsoleStyle = 1,
    ENG_MAX = 2,
}

---@enum ENG_InputCategory
local ENG_InputCategory = {
    Movement = 0,
    Abilities = 1,
    Misc = 2,
    ENG_MAX = 3,
}

---@enum ENG_InputDisplayName
local ENG_InputDisplayName = {
    MoveForward = 0,
    MoveBack = 1,
    MoveLeft = 2,
    MoveRight = 3,
    Jump = 4,
    Roll = 5,
    Sprint = 6,
    SuperSprint = 7,
    Primary = 8,
    Secondary = 9,
    Special = 10,
    Block = 11,
    Heal = 12,
    TargetLock = 13,
    TargetSwitch = 14,
    TargetSwitchLeft = 15,
    TargetSwitchRight = 16,
    Ping = 17,
    Emotes = 18,
    CharacterScreen = 19,
    Relic = 20,
    Interact = 21,
    RollSprint = 22,
    Move = 23,
    Look = 24,
    ENG_MAX = 25,
}

---@enum ENG_IsValid
local ENG_IsValid = {
    Valid = 0,
    NotValid = 1,
    ENG_MAX = 2,
}

---@enum ENG_LevelType
local ENG_LevelType = {
    Default = 0,
    Event = 1,
    Special = 2,
    ENG_MAX = 3,
}

---@enum ENG_MeshDeathState
local ENG_MeshDeathState = {
    None = 0,
    DeathPose = 1,
    Ragdoll_DeathImpulse = 2,
    Ragdoll = 3,
    ENG_MAX = 4,
}

---@enum ENG_MessageMatch
local ENG_MessageMatch = {
    ExactMatch = 0,
    PartialMatch = 1,
    ENG_MAX = 2,
}

---@enum ENG_MoveToFailure
local ENG_MoveToFailure = {
    NoValidPath = 0,
    TimedOut = 1,
    ENG_MAX = 2,
}

---@enum ENG_NumericCompare
local ENG_NumericCompare = {
    Less = 0,
    LessOrEqual = 1,
    Equal = 2,
    NotEqual = 3,
    GreaterOrEqual = 4,
    Greater = 5,
    MAX = 6,
}

---@enum ENG_PlayerColor
local ENG_PlayerColor = {
    White = 0,
    Blue = 1,
    Red = 2,
    Green = 3,
    Gray = 4,
    Peach = 5,
    Brown = 6,
    Teal = 7,
    Black = 8,
    Purple = 9,
    Turquoise = 10,
    Orange = 11,
    Pink = 12,
    Yellow = 13,
    Indigo = 14,
    Burgundy = 15,
    ENG_MAX = 16,
}

---@enum ENG_RagdollImpulse
local ENG_RagdollImpulse = {
    None = 0,
    DeathImpulse = 1,
    ActorVelocity = 2,
    Custom = 3,
    ENG_MAX = 4,
}

---@enum ENG_RunState
local ENG_RunState = {
    WaitingToStart = 0,
    InProgress = 1,
    Ending = 2,
    Finished = 3,
    ENG_MAX = 4,
}

---@enum ENG_SaveGameFileVersion
local ENG_SaveGameFileVersion = {
    Invalid = 0,
    One = 1,
    Two = 2,
    Three = 3,
    Four = 4,
    VersionPlusOne = 5,
    Latest = 4,
    ENG_MAX = 6,
}

---@enum ENG_StateSelectVisibility
local ENG_StateSelectVisibility = {
    Ignore = 0,
    InLineOfSight = 1,
    NotInLineOfSight = 2,
    ENG_MAX = 3,
}

---@enum ENG_TeamId
local ENG_TeamId = {
    Players = 0,
    PlayersPVP = 1,
    FactionlessNeutral = 10,
    FactionlessFriendly = 13,
    Majin = 11,
    Attaresh = 12,
    Neutral = 50,
    FreeForAll = 100,
    NoTeamId = 255,
    ENG_MAX = 256,
}

---@enum ENG_VictoryState
local ENG_VictoryState = {
    Undecided = 0,
    Victory = 1,
    Loss = 2,
    ManuallyExited = 3,
    ENG_MAX = 4,
}

---@enum ENG_WidgetInputMode
local ENG_WidgetInputMode = {
    Default = 0,
    GameAndMenu = 1,
    Game = 2,
    Menu = 3,
    ENG_MAX = 4,
}

---@enum EN_AbilityTaskNetSyncType
local EN_AbilityTaskNetSyncType = {
    BothWait = 0,
    OnlyServerWait = 1,
    OnlyClientWait = 2,
    None = 3,
    EN_MAX = 4,
}

---@enum ETargetableDirection
local ETargetableDirection = {
    All = 0,
    Left = 1,
    Right = 2,
    ETargetableDirection_MAX = 3,
}

---@enum EWeaponAbilityType
local EWeaponAbilityType = {
    None = 0,
    Primary = 1,
    Secondary = 2,
    Special = 3,
    Utility = 4,
    heal = 5,
    Defensive = 6,
    EWeaponAbilityType_MAX = 7,
}

