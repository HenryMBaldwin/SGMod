#pragma once
#include "CoreMinimal.h"
#include "ENG_RagdollImpulse.generated.h"

UENUM(BlueprintType)
enum class ENG_RagdollImpulse : uint8 {
    None,
    DeathImpulse,
    ActorVelocity,
    Custom,
};

