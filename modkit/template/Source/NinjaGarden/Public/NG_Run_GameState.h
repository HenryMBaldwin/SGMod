#pragma once
#include "CoreMinimal.h"
#include "ENG_VictoryState.h"
#include "NG_GameState.h"
#include "NG_LoadingProcessInterface.h"
#include "NG_OnRunInfoChangedDelegate.h"
#include "NG_RunInfo.h"
#include "NG_Run_GameState.generated.h"

class ANiagaraActor;
class UNiagaraSystem;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Run_GameState : public ANG_GameState, public ING_LoadingProcessInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsLoadingLevel;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnRunInfoChanged OnRunInfoChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_OnRunInfoChanged, meta=(AllowPrivateAccess=true))
    FNG_RunInfo RunInfo;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    ANiagaraActor* NiagaraChaosInterfaceActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNiagaraSystem* NiagaraChaosInterfaceSystem;
    
public:
    ANG_Run_GameState(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    void OnRep_OnRunInfoChanged(FNG_RunInfo OldRunInfo);
    
    UFUNCTION(BlueprintCallable)
    void OnLevelShown();
    
    UFUNCTION(BlueprintCallable)
    void OnLevelHidden();
    
    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void Multicast_RunEnded(ENG_VictoryState VictoryState);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void K2_HandleRunInfoChanged(FNG_RunInfo OldRunInfo, FNG_RunInfo NewRunInfo);
    

    // Fix for true pure virtual functions not being implemented
};

