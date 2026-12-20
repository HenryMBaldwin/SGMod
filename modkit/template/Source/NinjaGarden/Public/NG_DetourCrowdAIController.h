#pragma once
#include "CoreMinimal.h"
#include "AIController.h"
#include "GenericTeamAgentInterface.h"
#include "NG_AbilitySystemInterface.h"
#include "NG_TeamId.h"
#include "OnTeamIndexChangedDelegateDelegate.h"
#include "NG_DetourCrowdAIController.generated.h"

class AActor;
class UNG_AbilitySystemComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_DetourCrowdAIController : public AAIController, public ING_AbilitySystemInterface {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnTeamIndexChangedDelegate OnTeamChangedDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_TeamId MyTeamID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_TeamId DefaultTeamID;
    
public:
    ANG_DetourCrowdAIController(const FObjectInitializer& ObjectInitializer);


    // Fix for true pure virtual functions not being implemented
    UFUNCTION(BlueprintCallable)
    void SetTeamId(const FNG_TeamId& TeamID) override PURE_VIRTUAL(SetTeamId,);
    
    UFUNCTION(BlueprintCallable)
    FNG_TeamId GetTeamId() const override PURE_VIRTUAL(GetTeamId, return FNG_TeamId{};);
    
    UFUNCTION(BlueprintCallable)
    TEnumAsByte<ETeamAttitude::Type> GetDefaultAttitudeTowardsPlayers() const override PURE_VIRTUAL(GetDefaultAttitudeTowardsPlayers, return ETeamAttitude::Friendly;);
    
    UFUNCTION(BlueprintCallable)
    TEnumAsByte<ETeamAttitude::Type> GetAttitudeTowards(const AActor* Other) const override PURE_VIRTUAL(GetAttitudeTowards, return ETeamAttitude::Friendly;);
    
    UFUNCTION(BlueprintCallable)
    UNG_AbilitySystemComponent* GetAbilitySystemComponent() const override PURE_VIRTUAL(GetAbilitySystemComponent, return NULL;);
    
};

