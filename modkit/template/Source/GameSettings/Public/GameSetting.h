#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "GameplayTagContainer.h"
#include "Binding/VisibilityBinding.h"
#include "GameSetting.generated.h"

class UGameSetting;
class UGameSettingRegistry;
class ULocalPlayer;

UCLASS(Abstract, Blueprintable)
class GAMESETTINGS_API UGameSetting : public UObject {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    ULocalPlayer* LocalPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UGameSetting* SettingParent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UGameSettingRegistry* OwningRegistry;
    
public:
    UGameSetting();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText GetWarningRichText() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayTagContainer GetTags() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText GetDynamicDetails() const;
    
    UFUNCTION(BlueprintCallable)
    ESlateVisibility GetDisplayNameVisibility();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText GetDisplayName() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FName GetDevName() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText GetDescriptionRichText() const;
    
};

