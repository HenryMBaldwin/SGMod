#pragma once
#include "CoreMinimal.h"
#include "GameFramework/SpectatorPawn.h"
#include "NG_PawnMovementInterface.h"
#include "NG_Spectator.generated.h"

class UCineCameraComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Spectator : public ASpectatorPawn, public ING_PawnMovementInterface {
    GENERATED_BODY()
public:
    ANG_Spectator(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool ToggleFilmGrain(UCineCameraComponent* CineCamera);
    
    UFUNCTION(BlueprintCallable)
    void TakeScreenshotSpectator();
    
    UFUNCTION(BlueprintCallable)
    void StartScreenshotSession();
    
    UFUNCTION(BlueprintCallable)
    void SetMotionBlur(float BlurIntensity, UCineCameraComponent* CineCamera);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetHideHUD(bool InIsHidden);
    
    UFUNCTION(BlueprintCallable)
    void SetFilmGrain(float GrainIntensity, UCineCameraComponent* CineCamera);
    
    UFUNCTION(BlueprintCallable)
    void SetDoFRadius(float Radius, UCineCameraComponent* CineCamera);
    
    UFUNCTION(BlueprintCallable)
    void SetDoFDistance(float Distance, UCineCameraComponent* CineCamera);
    

    // Fix for true pure virtual functions not being implemented
};

