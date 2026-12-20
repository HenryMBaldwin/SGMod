#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Components/ActorComponent.h"
#include "NG_LevelLoadingData.h"
#include "NG_WindData.h"
#include "NG_GlobalWindComponent.generated.h"

class UMaterialParameterCollection;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_GlobalWindComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMaterialParameterCollection* WindMaterialCollection;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WindData WindData;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WindData WindDataOverride;
    
public:
    UNG_GlobalWindComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetWindData(FNG_WindData NewWindData, bool DisableOverride);
    
    UFUNCTION(BlueprintCallable)
    void SetOverrideWindData(FNG_WindData NewOverrideWindData);
    
    UFUNCTION(BlueprintCallable)
    void ResetWindData();
    
    UFUNCTION(BlueprintCallable)
    void OnLevelLoaded(FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetWindForce() const;
    
    UFUNCTION(BlueprintCallable)
    FNG_WindData GetWindData();
    
};

