#pragma once
#include "CoreMinimal.h"
#include "NG_GameState.h"
#include "NG_OnSelectedMapIndexChangedDelegate.h"
#include "NG_Hub_GameState.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Hub_GameState : public ANG_GameState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    bool IsPostRun;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    bool Victory;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnSelectedMapIndexChanged OnSelectedMapIndexChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_SelectedMapIndex, meta=(AllowPrivateAccess=true))
    int32 SelectedIndex;
    
    ANG_Hub_GameState(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    void SetSelectedMapIndex(int32 InSelectedIndex);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_SelectedMapIndex();
    
};

