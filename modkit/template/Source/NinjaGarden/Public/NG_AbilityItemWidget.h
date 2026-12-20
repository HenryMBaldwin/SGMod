#pragma once
#include "CoreMinimal.h"
#include "CommonUserWidget.h"
#include "GameplayTagContainer.h"
#include "Binding/VisibilityBinding.h"
#include "NG_AbilityItemWidget.generated.h"

class UCommonTextBlock;
class UNG_GameplayAbility;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_AbilityItemWidget : public UCommonUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonTextBlock* CooldownText;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonTextBlock* CurrentChargesText;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag AbilityTag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MaxCharges;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 CurrentCharges;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float NormalizedCooldown;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CooldownRemaining;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FullCooldown;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool ShowCooldown;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_GameplayAbility* AbilityInstance;
    
    UNG_AbilityItemWidget();

    UFUNCTION(BlueprintCallable)
    void UpdateShowCooldown(bool InShowCooldown);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNumericVisibilityChanged(ESlateVisibility eVisibility);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNumericChanged(int32 Numeric);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnAbilityUpdated();
    
    UFUNCTION(BlueprintCallable)
    void Init();
    
    UFUNCTION(BlueprintCallable)
    void HandleCooldownTagChanged(const FGameplayTag GameplayTag, int32 Count);
    
    UFUNCTION(BlueprintCallable)
    void HandleAbilityChanged(UNG_GameplayAbility* Ability);
    
};

