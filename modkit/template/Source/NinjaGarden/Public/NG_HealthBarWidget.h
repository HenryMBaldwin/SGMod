#pragma once
#include "CoreMinimal.h"
#include "GenericTeamAgentInterface.h"
#include "CommonUserWidget.h"
#include "NG_DamageEvent.h"
#include "NG_HealthBarWidget.generated.h"

class ANG_Character;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_HealthBarWidget : public UCommonUserWidget {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TEnumAsByte<ETeamAttitude::Type> AttitudeTowardsPlayer;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HitDamageEventUpdateFrequency;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DotDamageEventUpdateFrequency;
    
public:
    UNG_HealthBarWidget();

protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnAttitudeChanged(ETeamAttitude::Type OldAttitude, ETeamAttitude::Type NewAttitude);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void Init(ANG_Character* Character);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void DamageReceived(FNG_DamageEvent DamageDealt);
    
};

