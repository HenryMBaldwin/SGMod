#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "GameplayTagContainer.h"
#include "NG_ReadyUpGateHandle.h"
#include "Templates/SubclassOf.h"
#include "NG_VideoPlayer.generated.h"

class ULocalPlayer;
class UNG_VideoPlayerWidget;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_VideoPlayer : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString MediaURL;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UNG_VideoPlayerWidget> VideoWidgetClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UNG_VideoPlayerWidget* VideoPlayerWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGateHandle ReadyUpGate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_Aborted, meta=(AllowPrivateAccess=true))
    bool VideoAborted;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<ULocalPlayer> Player;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag WidgetLayer;
    
    ANG_VideoPlayer(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    void StartVideo(ULocalPlayer* InPlayer, FGameplayTag InWidgetLayer, FNG_ReadyUpGateHandle InReadyUpGate);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Aborted();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnVideoStarted();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_OnVideoCompleted();
    
    UFUNCTION(BlueprintCallable)
    void HandleVideoReachedEnd();
    
    UFUNCTION(BlueprintCallable)
    void HandleVideoPlaybackSuspended();
    
    UFUNCTION(BlueprintCallable)
    void HandleVideoOpened(const FString& OpenedUrl);
    
    UFUNCTION(BlueprintCallable)
    void HandleVideoClosed();
    
    UFUNCTION(BlueprintCallable)
    void HandleGateFinished(FNG_ReadyUpGateHandle Gate);
    
    UFUNCTION(BlueprintCallable)
    void DeInitialize();
    
};

