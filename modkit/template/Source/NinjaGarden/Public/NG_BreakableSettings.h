#pragma once
#include "CoreMinimal.h"
#include "Engine/DeveloperSettings.h"
#include "Templates/SubclassOf.h"
#include "NG_BreakableSettings.generated.h"

class ANG_PooledFieldSystemActor;

UCLASS(Blueprintable, DefaultConfig, Config=Game)
class NINJAGARDEN_API UNG_BreakableSettings : public UDeveloperSettings {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<ANG_PooledFieldSystemActor> ColliderClass;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PoolSize;
    
public:
    UNG_BreakableSettings();

};

