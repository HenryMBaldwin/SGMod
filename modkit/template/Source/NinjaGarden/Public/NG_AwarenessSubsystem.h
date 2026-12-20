#pragma once
#include "CoreMinimal.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "NG_AwarenessSubsystem.generated.h"

class UNG_AwarenessAsset;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AwarenessSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UNG_AwarenessAsset*> Awareness_Always;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UNG_AwarenessAsset*> Awareness_Majin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UNG_AwarenessAsset*> Awareness_Attaresh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UNG_AwarenessAsset*> Awareness_Keeper;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_AwarenessAsset* Awareness_ExtraCurse;
    
    UNG_AwarenessSubsystem();

    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static bool AwarenessIsActive(const UObject* WorldContextObject, UNG_AwarenessAsset* Awareness);
    
};

