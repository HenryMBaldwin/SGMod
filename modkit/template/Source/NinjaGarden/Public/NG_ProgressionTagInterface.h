#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "NG_ProgressionTagInterface.generated.h"

UINTERFACE(BlueprintType, meta=(CannotImplementInterfaceInBlueprint))
class NINJAGARDEN_API UNG_ProgressionTagInterface : public UInterface {
    GENERATED_BODY()
};

class NINJAGARDEN_API ING_ProgressionTagInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable)
    virtual bool HasMatchingProgressionTag(FGameplayTag TagToCheck, int32 Count) const PURE_VIRTUAL(HasMatchingProgressionTag, return false;);
    
    UFUNCTION(BlueprintCallable)
    virtual bool HasAnyMatchingProgressionTags(const FGameplayTagContainer& TagContainer, int32 Count) const PURE_VIRTUAL(HasAnyMatchingProgressionTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    virtual bool HasAllMatchingProgressionTags(const FGameplayTagContainer& TagContainer, int32 Count) const PURE_VIRTUAL(HasAllMatchingProgressionTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    virtual void GetOwnedProgressionTags(FGameplayTagContainer& TagContainer) const PURE_VIRTUAL(GetOwnedProgressionTags,);
    
    UFUNCTION(BlueprintCallable)
    virtual bool GetOwnedProgressionCount(FGameplayTag TagToCheck, int32& Count) const PURE_VIRTUAL(GetOwnedProgressionCount, return false;);
    
};

