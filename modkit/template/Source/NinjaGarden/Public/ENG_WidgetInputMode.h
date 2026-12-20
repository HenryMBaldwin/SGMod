#pragma once
#include "CoreMinimal.h"
#include "ENG_WidgetInputMode.generated.h"

UENUM(BlueprintType)
enum class ENG_WidgetInputMode : uint8 {
    Default,
    GameAndMenu,
    Game,
    Menu,
};

