#pragma once
#include "CoreMinimal.h"
#include "GameplayEffectComponent.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "NG_WeaponTrailGameplayCueComponent.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class NINJAGARDEN_API UNG_WeaponTrailGameplayCueComponent : public UGameplayEffectComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag Tag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer RequireTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer IgnoreTags;
    
    UNG_WeaponTrailGameplayCueComponent();

};

