#pragma once
#include "CoreMinimal.h"
#include "Engine/DeveloperSettings.h"
#include "NG_EnemySettings.generated.h"

class ANG_EnemyManager;

UCLASS(Blueprintable, DefaultConfig, Config=Game)
class NINJAGARDEN_API UNG_EnemySettings : public UDeveloperSettings {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<ANG_EnemyManager> EnemyManagerSoftPtr;
    
    UNG_EnemySettings();

};

