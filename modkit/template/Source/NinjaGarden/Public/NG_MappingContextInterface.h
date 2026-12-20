#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "EnhancedInputSubsystemInterface.h"
#include "NG_MappingContextInterface.generated.h"

class UInputMappingContext;

UINTERFACE(BlueprintType, meta=(CannotImplementInterfaceInBlueprint))
class NINJAGARDEN_API UNG_MappingContextInterface : public UInterface {
    GENERATED_BODY()
};

class NINJAGARDEN_API ING_MappingContextInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    virtual void RemoveMappingContext(const UInputMappingContext* MappingContext, const FModifyContextOptions& Options) PURE_VIRTUAL(RemoveMappingContext,);
    
    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    virtual void AddMappingContext(const UInputMappingContext* MappingContext, int32 Priority, const FModifyContextOptions& Options) PURE_VIRTUAL(AddMappingContext,);
    
};

