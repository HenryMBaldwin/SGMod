#pragma once
#include "CoreMinimal.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "NG_RootViewportLayoutInfo.h"
#include "NG_GameUIManagerSubsystem.generated.h"

class UNG_UISettings;

UCLASS(Blueprintable, Config=Game)
class NINJAGARDEN_API UNG_GameUIManagerSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<FNG_RootViewportLayoutInfo> RootViewportLayouts;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_UISettings* Settings;
    
public:
    UNG_GameUIManagerSubsystem();

};

