#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "Abilities/Tasks/AbilityTask_NetworkSyncPoint.h"
#include "NG_Interactable_Actor.generated.h"

class ANG_Character;
class ANG_Player_Character;
class UNG_ItemAsset;
class UPrimitiveComponent;

UINTERFACE(Blueprintable)
class NINJAGARDEN_API UNG_Interactable_Actor : public UInterface {
    GENERATED_BODY()
};

class NINJAGARDEN_API ING_Interactable_Actor : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void UnregisterInteracter(UPrimitiveComponent* InteractionComponent, ANG_Character* InteractingActor);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void RegisterInteracter(UPrimitiveComponent* InteractionComponent, ANG_Character* InteractingActor);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void PreInteract(ANG_Character* InteractingActor, UPrimitiveComponent* InteractionComponent);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void PostInteract(ANG_Character* InteractingActor, UPrimitiveComponent* InteractionComponent);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsAvailableForInteraction(ANG_Player_Character* SourcePlayer, UPrimitiveComponent* InteractionComponent) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void InteractableCancelInteraction(UPrimitiveComponent* InteractionComponent);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GetPreInteractSyncType(bool& bShouldSync, EAbilityTaskNetSyncType& Type, UPrimitiveComponent* InteractionComponent) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GetPostInteractSyncType(bool& bShouldSync, EAbilityTaskNetSyncType& Type, UPrimitiveComponent* InteractionComponent) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GetInteractionInfo(UPrimitiveComponent* InteractionComponent, ANG_Player_Character* SourcePlayer, float& Duration, FText& Text, FText& Description, UNG_ItemAsset*& ItemAsset, int32& Level) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void CancelInteraction(UPrimitiveComponent* InteractionComponent);
    
};

