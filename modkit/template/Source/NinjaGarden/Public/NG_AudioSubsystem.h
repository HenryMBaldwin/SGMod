#pragma once
#include "CoreMinimal.h"
#include "Subsystems/WorldSubsystem.h"
#include "NG_AudioSubsystem.generated.h"

class USoundControlBusMix;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AudioSubsystem : public UWorldSubsystem {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    USoundControlBusMix* DefaultBaseMix;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    USoundControlBusMix* UserMix;
    
public:
    UNG_AudioSubsystem();

};

