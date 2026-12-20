#pragma once
#include "CoreMinimal.h"
#include "ENG_InputDisplayName.generated.h"

UENUM(BlueprintType)
enum class ENG_InputDisplayName : uint8 {
    MoveForward,
    MoveBack,
    MoveLeft,
    MoveRight,
    Jump,
    Roll,
    Sprint,
    SuperSprint,
    Primary,
    Secondary,
    Special,
    Block,
    Heal,
    TargetLock,
    TargetSwitch,
    TargetSwitchLeft,
    TargetSwitchRight,
    Ping,
    Emotes,
    CharacterScreen,
    Relic,
    Interact,
    RollSprint,
    Move,
    Look,
};

