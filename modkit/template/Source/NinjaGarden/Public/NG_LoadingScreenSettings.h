#pragma once
#include "CoreMinimal.h"
#include "UObject/SoftObjectPath.h"
#include "Engine/DeveloperSettingsBackedByCVars.h"
#include "NG_LoadingScreenTipItem.h"
#include "NG_LoadingScreenSettings.generated.h"

UCLASS(Blueprintable, DefaultConfig, Config=Game)
class NINJAGARDEN_API UNG_LoadingScreenSettings : public UDeveloperSettingsBackedByCVars {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftClassPath LoadingScreenWidget;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftClassPath LevelLoadingScreenWidget;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LoadingScreenZOrder;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HoldLoadingScreenAdditionalSecs;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LoadingScreenHeartbeatHangDuration;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bShowLoadingScreenInEditor;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_LoadingScreenTipItem> Tips;
    
    UNG_LoadingScreenSettings();

    UFUNCTION(BlueprintCallable)
    static float GetHoldLoadingScreenAdditionalSecs();
    
    UFUNCTION(BlueprintCallable)
    static TArray<FNG_LoadingScreenTipItem> GetFilteredLoadingScreenTips();
    
};

