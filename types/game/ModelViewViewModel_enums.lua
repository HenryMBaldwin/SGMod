---@enum EMVVMBindingMode
local EMVVMBindingMode = {
    OneTimeToDestination = 0,
    OneWayToDestination = 1,
    TwoWay = 2,
    OneTimeToSource = 3,
    OneWayToSource = 4,
    EMVVMBindingMode_MAX = 5,
}

---@enum EMVVMConditionOperation
local EMVVMConditionOperation = {
    Equal = 0,
    NotEqual = 1,
    MoreThan = 2,
    MoreThanOrEqual = 3,
    LessThan = 4,
    LessThanOrEqual = 5,
    BetweenInclusive = 6,
    BetweenExclusive = 7,
    EMVVMConditionOperation_MAX = 8,
}

---@enum EMVVMExecutionMode
local EMVVMExecutionMode = {
    Immediate = 0,
    Delayed = 1,
    Tick = 2,
    DelayedWhenSharedElseImmediate = 3,
    EMVVMExecutionMode_MAX = 4,
}

