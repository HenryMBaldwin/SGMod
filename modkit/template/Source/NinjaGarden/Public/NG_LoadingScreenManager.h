#pragma once
#include "CoreMinimal.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "NG_OnLoadingScreenVisibilityChangedDelegate.h"
#include "NG_LoadingScreenManager.generated.h"

class UNG_LevelLoadingScreenWidget;
class UNG_LoadingScreenSettings;
class UNG_LoadingScreenWidget;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_LoadingScreenManager : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnLoadingScreenVisibilityChanged LoadingScreenVisibilityChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCurrentlyShowingLoadingScreen;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_LoadingScreenSettings* Settings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_LoadingScreenWidget* LoadingScreenWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_LevelLoadingScreenWidget* LevelLoadingScreenWidget;
    
public:
    UNG_LoadingScreenManager();

};

