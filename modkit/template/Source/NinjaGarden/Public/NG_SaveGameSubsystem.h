#pragma once
#include "CoreMinimal.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "NG_SaveGameSubsystem.generated.h"

class UNG_SaveFormat_Base;

UCLASS(Blueprintable, Config=Engine)
class NINJAGARDEN_API UNG_SaveGameSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString PlatformSaveFolder;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AutoSaveInterval;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<int32, UNG_SaveFormat_Base*> ActiveSaves;
    
public:
    UNG_SaveGameSubsystem();

};

