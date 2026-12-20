#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "AbilitySystemInterface.h"
#include "GameplayTagContainer.h"
#include "NG_OnCurseAddedDelegate.h"
#include "NG_OnCurseRemovedDelegate.h"
#include "Templates/SubclassOf.h"
#include "NG_CurseManager.generated.h"

class ANG_CurseManager;
class UAbilitySystemComponent;
class UNG_AbilitySystemComponent;
class UNG_CorruptionCard;
class UNG_CurseAsset;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_CurseManager : public AActor, public IAbilitySystemInterface {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnCurseAdded OnCurseAdded;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnCurseRemoved OnCurseRemoved;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, ReplicatedUsing=OnRep_ActiveCurses, meta=(AllowPrivateAccess=true))
    TArray<UNG_CurseAsset*> ReplicatedActiveCurses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<UNG_CurseAsset*, UNG_CorruptionCard*> ActiveCurses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<UNG_CurseAsset*, TSubclassOf<UNG_CorruptionCard>> PreLoadingCurses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_AbilitySystemComponent* AbilitySystemComponent;
    
public:
    ANG_CurseManager(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

private:
    UFUNCTION(BlueprintCallable)
    void OnRep_ActiveCurses(const TArray<UNG_CurseAsset*>& OldCurses);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static ANG_CurseManager* GetCurseManager(const UObject* WorldContextObject);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static UNG_CurseAsset* GetCurseByProgressionTag(const UObject* WorldContextObject, const FGameplayTag& ProgressionTag);
    
    UFUNCTION(BlueprintCallable)
    TArray<UNG_CurseAsset*> GetActiveCurses();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAbilitySystemComponent* GetAbilitySystemComponent() const;
    

    // Fix for true pure virtual functions not being implemented
};

