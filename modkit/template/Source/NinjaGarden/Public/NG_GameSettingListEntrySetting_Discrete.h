#pragma once
#include "CoreMinimal.h"
#include "GameSettingListEntry_Setting.h"
#include "OnRefreshedDelegate.h"
#include "NG_GameSettingListEntrySetting_Discrete.generated.h"

class UGameSettingRotator;
class UGameSettingValueDiscrete;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_GameSettingListEntrySetting_Discrete : public UGameSettingListEntry_Setting {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnRefreshed OnRefreshed;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingValueDiscrete* DiscreteSetting;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UGameSettingRotator* Rotator_SettingValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FText> Options;
    
public:
    UNG_GameSettingListEntrySetting_Discrete();

    UFUNCTION(BlueprintCallable)
    void SetSelectedOptionIndex(int32 Index);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSelectedOptionIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<FText> GetOptions() const;
    
};

