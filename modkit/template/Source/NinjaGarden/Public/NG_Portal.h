#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "GameplayTagContainer.h"
#include "NG_Interactable_Actor.h"
#include "NG_Portal.generated.h"

UCLASS(Abstract, Blueprintable)
class NINJAGARDEN_API ANG_Portal : public AActor, public ING_Interactable_Actor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer GameplayTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_IsEnabled, meta=(AllowPrivateAccess=true))
    bool IsEnabled;
    
    ANG_Portal(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    void SetIsEnabled(bool InIsEnabled);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_IsEnabled(bool OldIsEnabled);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnIsEnabledChanged(bool NewIsEnabled);
    

    // Fix for true pure virtual functions not being implemented
};

