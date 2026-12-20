#pragma once
#include "CoreMinimal.h"
#include "GenericTeamAgentInterface.h"
#include "AbilitySystemInterface.h"
#include "NG_TeamId.h"
#include "NG_AbilitySystemComponent.h"
#include "NG_AbilitySystemInterface.generated.h"

class AActor;
class UNG_AbilitySystemComponent;

UINTERFACE(BlueprintType, meta=(CannotImplementInterfaceInBlueprint))
class NINJAGARDEN_API UNG_AbilitySystemInterface : public UAbilitySystemInterface {
    GENERATED_BODY()
};

class NINJAGARDEN_API ING_AbilitySystemInterface : public IAbilitySystemInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable)
    virtual void SetTeamId(const FNG_TeamId& TeamID) PURE_VIRTUAL(SetTeamId,);
    
    UFUNCTION(BlueprintCallable)
    virtual FNG_TeamId GetTeamId() const PURE_VIRTUAL(GetTeamId, return FNG_TeamId{};);
    
    UFUNCTION(BlueprintCallable)
    virtual TEnumAsByte<ETeamAttitude::Type> GetDefaultAttitudeTowardsPlayers() const PURE_VIRTUAL(GetDefaultAttitudeTowardsPlayers, return ETeamAttitude::Friendly;);
    
    UFUNCTION(BlueprintCallable)
    virtual TEnumAsByte<ETeamAttitude::Type> GetAttitudeTowards(const AActor* Other) const PURE_VIRTUAL(GetAttitudeTowards, return ETeamAttitude::Friendly;);
    
    UFUNCTION(BlueprintCallable)
    virtual UNG_AbilitySystemComponent* GetAbilitySystemComponent() const PURE_VIRTUAL(GetAbilitySystemComponent, return NULL;);
    
};

