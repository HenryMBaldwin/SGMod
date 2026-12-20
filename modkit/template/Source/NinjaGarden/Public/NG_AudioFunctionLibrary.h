#pragma once
#include "CoreMinimal.h"
#include "AudioParameter.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "NG_AudioFunctionLibrary.generated.h"

class AActor;
class UObject;
class USoundAttenuation;
class USoundBase;
class USoundConcurrency;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AudioFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_AudioFunctionLibrary();

private:
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void PlaySoundAtLocationWithParameters(const UObject* WorldContextObject, USoundBase* Sound, FVector Location, FRotator Rotation, const TArray<FAudioParameter>& InitialParams, float VolumeMultiplier, float PitchMultiplier, float StartTime, USoundAttenuation* AttenuationSettings, USoundConcurrency* ConcurrencySettings, const AActor* OwningActor);
    
    UFUNCTION(BlueprintCallable)
    static TSoftObjectPtr<USoundBase> GetSoftSoundRefFromPath(const FString& SoftObjectPath);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FName GetRemotelyControlledAudioParameterName();
    
};

