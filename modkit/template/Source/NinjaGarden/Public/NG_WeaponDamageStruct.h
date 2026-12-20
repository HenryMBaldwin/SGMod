#pragma once
#include "CoreMinimal.h"
#include "NG_WeaponDamageScaling.h"
#include "NG_WeaponDamageStruct.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_WeaponDamageStruct {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WeaponDamageScaling PhysicalScaling;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WeaponDamageScaling BlightScaling;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WeaponDamageScaling SoulScaling;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WeaponDamageScaling SanguineScaling;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WeaponDamageScaling FireScaling;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WeaponDamageScaling LightningScaling;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WeaponDamageScaling FatigueScaling;
    
    FNG_WeaponDamageStruct();
};

