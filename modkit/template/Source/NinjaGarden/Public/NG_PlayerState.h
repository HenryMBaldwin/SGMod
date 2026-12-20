#pragma once
#include "CoreMinimal.h"
#include "GenericTeamAgentInterface.h"
#include "GameFramework/PlayerState.h"
#include "Abilities/GameplayAbilityTypes.h"
#include "GameplayTagContainer.h"
#include "GameplayTagAssetInterface.h"
#include "GameplayTagContainer.h"
#include "ENG_Domain.h"
#include "ENG_PlayerColor.h"
#include "GameplayAbilityTargetData_WeaponHit.h"
#include "NG_AbilityHit.h"
#include "NG_AbilitySet_GrantedHandles.h"
#include "NG_AbilitySystemInterface.h"
#include "NG_AddProgressionInfo.h"
#include "NG_DeathStateEventInterface.h"
#include "NG_DeathStateStruct.h"
#include "NG_DisconnectInfo.h"
#include "NG_FastArray_InventoryItems.h"
#include "NG_ItemEquippedDelegate.h"
#include "NG_LevelUpsChangedDelegate.h"
#include "NG_ProgressionChangedDelegate.h"
#include "NG_ProgressionInitalizedChangedDelegate.h"
#include "NG_ProgressionTagInterface.h"
#include "NG_RewardDefinition.h"
#include "NG_Rewards.h"
#include "NG_RunStats.h"
#include "NG_TeamId.h"
#include "OnTeamIndexChangedDelegateDelegate.h"
#include "NG_PlayerState.generated.h"

class AActor;
class ANG_PlayerController;
class ANG_Player_Character;
class UNG_AbilitySet;
class UNG_AbilitySystemComponent;
class UNG_ClassAsset;
class UNG_GameplayAbility;
class UNG_HUDLayout;
class UNG_ItemAsset;
class UNG_PlayerAttributeSet;
class UNG_SharedAttributeSet;
class UNG_TargetComponent;
class UNG_TreeItemAsset;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_PlayerState : public APlayerState, public ING_AbilitySystemInterface, public IGameplayTagAssetInterface, public ING_ProgressionTagInterface, public ING_DeathStateEventInterface {
    GENERATED_BODY()
public:
    virtual void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const override {}
    DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnPlayerColorChanged, ENG_PlayerColor, Color);
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_PlayerColor, meta=(AllowPrivateAccess=true))
    ENG_PlayerColor PlayerColor;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnPlayerColorChanged OnPlayerColorChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    UNG_AbilitySet* AbilitySet;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ItemEquipped MulticastOnItemEquipped;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ItemEquipped MulticastOnItemUnEquipped;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_AbilitySystemComponent* AbilitySystemComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    FNG_RunStats RunStats;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_LevelUps, meta=(AllowPrivateAccess=true))
    int32 LevelUps;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_LevelUpsChanged LevelUpsChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, UNG_GameplayAbility*> MainAbilityMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    UNG_ClassAsset* DefaultClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    UNG_TreeItemAsset* DefaultWeapon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    UNG_ItemAsset* DefaultMushroom;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, int32> ProgressionTagMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_DisconnectInfo DisconnectInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    FNG_FastArray_InventoryItems FastArray_EquippedItems;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    bool ProgressionInitialized;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ProgressionInitalizedChanged OnProgressionInitializedChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ProgressionChanged OnProgressionChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_PlayerAttributeSet* PlayerAttributeSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_SharedAttributeSet* SharedAttributeSet;
    
private:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnTeamIndexChangedDelegate OnTeamChangedDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_MyTeamID, meta=(AllowPrivateAccess=true))
    FNG_TeamId MyTeamID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_AbilitySet_GrantedHandles> GrantedAbilitySetHandles;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Replicated, Transient, meta=(AllowPrivateAccess=true))
    UNG_TargetComponent* Target;
    
public:
    ANG_PlayerState(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable, Reliable, Server)
    void UnEquipItems(const TArray<UNG_ItemAsset*>& Items, int32 StacksToRemove);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void UnEquipItemByTag(FGameplayTag ItemTag, int32 StacksToRemove, bool ExactMatch);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void UnEquipItem(UNG_ItemAsset* ItemAsset, int32 StacksToRemove);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void UnEquipAllItems();
    
    UFUNCTION(BlueprintCallable)
    void SetLevelUps(int32 NewLevelUps);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerSendGameplayEventToActor(AActor* Actor, FGameplayTag EventTag, FGameplayEventData Payload);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerResetProgression();
    
private:
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerReceiveWeaponHitData(FGameplayAbilityTargetData_WeaponHit WeaponHitData);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerReceiveAbilityHitData(FNG_AbilityHit AbilityHit);
    
public:
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void ServerInitProgression(const TArray<FGameplayTag>& ProgressionTags, const TArray<int32>& ProgressionCounts);
    
    UFUNCTION(BlueprintCallable)
    void ServerGiveReward(const TArray<FNG_RewardDefinition>& Rewards, bool IgnoreConditions);
    
    UFUNCTION(BlueprintCallable)
    void ServerAddProgressionTags(TArray<FNG_AddProgressionInfo> NewProgressionTags);
    
    UFUNCTION(BlueprintCallable)
    void ServerAddProgressionTag(FGameplayTag NewProgressionTag, int32 Count, int32 Limit, bool WriteSave);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void Server_SetPlayerColor(ENG_PlayerColor InPlayerColor);
    
    UFUNCTION(BlueprintCallable)
    void RemoveAllWeaponSwingCues(AActor* TargetActor);
    
    UFUNCTION(BlueprintCallable)
    bool PawnIsLocallyControlled();
    
    UFUNCTION(BlueprintCallable)
    void OnRep_PlayerColor();
    
private:
    UFUNCTION(BlueprintCallable)
    void OnRep_MyTeamID(FNG_TeamId OldTeamID);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_LevelUps(int32 PreviousLevelUps);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnDeathStateChanged(FNG_DeathStateStruct OldState, FNG_DeathStateStruct NewState);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void InternalServerAddProgressionTags(const TArray<FNG_AddProgressionInfo>& NewProgressionTags);
    
    UFUNCTION(BlueprintCallable, Client, Reliable)
    void InternalClientAddProgressionTags(const TArray<FNG_AddProgressionInfo>& NewProgressionTags);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void GiveBlood(int32 Blood);
    
    UFUNCTION(BlueprintCallable)
    void GetWeaponSwingGameplayCues(TArray<FGameplayTag>& OutGameplayCues);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_TargetComponent* GetTarget() const;
    
    UFUNCTION(BlueprintCallable)
    TArray<FGameplayTag> GetPendingUnlocks();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_PlayerController* GetNGPlayerController() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ANG_Player_Character* GetNGPlayerCharacter() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UNG_HUDLayout* GetNGHUD() const;
    
    UFUNCTION(BlueprintCallable)
    UNG_TreeItemAsset* GetEquippedWeapon();
    
    UFUNCTION(BlueprintCallable)
    UNG_ItemAsset* GetEquippedUtility();
    
    UFUNCTION(BlueprintCallable)
    TArray<UNG_ItemAsset*> GetEquippedItems(FGameplayTagContainer RequireTags, FGameplayTagContainer IgnoreTags);
    
    UFUNCTION(BlueprintCallable)
    int32 GetEquippedItemLevelFromTag(FGameplayTag ItemTag, bool& HaveItem);
    
    UFUNCTION(BlueprintCallable)
    int32 GetEquippedItemLevel(UNG_ItemAsset* Item, bool& HaveItem);
    
    UFUNCTION(BlueprintCallable)
    UNG_ClassAsset* GetEquippedClass();
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void EquipItem(UNG_ItemAsset* ItemAsset, int32 Level, bool OverrideLevel);
    
    UFUNCTION(BlueprintCallable, Reliable, Server)
    void EquipDefaultCalling(UNG_ItemAsset* ItemAsset, int32 Level);
    
    UFUNCTION(BlueprintCallable)
    void ClientSendAbilityHit(const FNG_AbilityHit& AbilityHit);
    
    UFUNCTION(BlueprintCallable, Client, Reliable)
    void ClientResetProgression();
    
    UFUNCTION(BlueprintCallable, Client, Reliable)
    void ClientReceiveReward(FNG_Rewards Rewards);
    
    UFUNCTION(BlueprintCallable, Client, Reliable)
    void Client_RegisterAwarenessAchieved(int32 Level, ENG_Domain Domain);
    
    UFUNCTION(BlueprintCallable)
    void ClearPendingUnlocks();
    
    UFUNCTION(BlueprintCallable)
    void AddLevelUps(int32 NewLevelUps);
    
    UFUNCTION(BlueprintCallable)
    void AddBloodFromEnemyDeath(int32 Blood);
    

    // Fix for true pure virtual functions not being implemented
    UFUNCTION(BlueprintCallable)
    void SetTeamId(const FNG_TeamId& TeamID) override PURE_VIRTUAL(SetTeamId,);
    
    UFUNCTION(BlueprintCallable)
    FNG_TeamId GetTeamId() const override PURE_VIRTUAL(GetTeamId, return FNG_TeamId{};);
    
    UFUNCTION(BlueprintCallable)
    TEnumAsByte<ETeamAttitude::Type> GetDefaultAttitudeTowardsPlayers() const override PURE_VIRTUAL(GetDefaultAttitudeTowardsPlayers, return ETeamAttitude::Friendly;);
    
    UFUNCTION(BlueprintCallable)
    TEnumAsByte<ETeamAttitude::Type> GetAttitudeTowards(const AActor* Other) const override PURE_VIRTUAL(GetAttitudeTowards, return ETeamAttitude::Friendly;);
    
    UFUNCTION(BlueprintCallable)
    UNG_AbilitySystemComponent* GetAbilitySystemComponent() const override PURE_VIRTUAL(GetAbilitySystemComponent, return NULL;);
    
    UFUNCTION(BlueprintCallable)
    bool HasMatchingGameplayTag(FGameplayTag TagToCheck) const override PURE_VIRTUAL(HasMatchingGameplayTag, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAnyMatchingGameplayTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAllMatchingGameplayTags, return false;);
    
protected:
    UFUNCTION(BlueprintCallable)
    FGameplayTagContainer BP_GetOwnedGameplayTags() const override PURE_VIRTUAL(BP_GetOwnedGameplayTags, return FGameplayTagContainer{};);
    
public:
    UFUNCTION(BlueprintCallable)
    bool HasMatchingProgressionTag(FGameplayTag TagToCheck, int32 Count) const override PURE_VIRTUAL(HasMatchingProgressionTag, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAnyMatchingProgressionTags(const FGameplayTagContainer& TagContainer, int32 Count) const override PURE_VIRTUAL(HasAnyMatchingProgressionTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAllMatchingProgressionTags(const FGameplayTagContainer& TagContainer, int32 Count) const override PURE_VIRTUAL(HasAllMatchingProgressionTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    void GetOwnedProgressionTags(FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(GetOwnedProgressionTags,);
    
    UFUNCTION(BlueprintCallable)
    bool GetOwnedProgressionCount(FGameplayTag TagToCheck, int32& Count) const override PURE_VIRTUAL(GetOwnedProgressionCount, return false;);
    
};

