#pragma once
#include "CoreMinimal.h"
#include "Engine/HitResult.h"
#include "Abilities/GameplayAbilityTargetTypes.h"
#include "GameplayAbilityTargetData_WeaponHit.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FGameplayAbilityTargetData_WeaponHit : public FGameplayAbilityTargetData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FHitResult HitResult;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool InitialHit;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, NotReplicated, meta=(AllowPrivateAccess=true))
    bool bHitReplaced;
    
    FGameplayAbilityTargetData_WeaponHit();
};

