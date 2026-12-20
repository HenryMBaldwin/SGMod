#pragma once
#include "CoreMinimal.h"
#include "ENG_MeshDeathState.generated.h"

UENUM(BlueprintType)
enum class ENG_MeshDeathState : uint8 {
    None,
    DeathPose,
    Ragdoll_DeathImpulse,
    Ragdoll,
};

