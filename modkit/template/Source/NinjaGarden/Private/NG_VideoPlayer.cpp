#include "NG_VideoPlayer.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=SceneComponent -FallbackName=SceneComponent
#include "Net/UnrealNetwork.h"
#include "Engine/LocalPlayer.h"
#include "Components/SceneComponent.h"

ANG_VideoPlayer::ANG_VideoPlayer(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bAlwaysRelevant = true;
    this->bReplicates = true;
    const FProperty* p_RemoteRole = GetClass()->FindPropertyByName("RemoteRole");
    (*p_RemoteRole->ContainerPtrToValuePtr<TEnumAsByte<ENetRole>>(this)) = ROLE_SimulatedProxy;
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("RootComponent"));
    this->MediaURL = TEXT("./Movies/C_Vali_Boss_2.bk2");
    this->VideoWidgetClass = NULL;
    this->VideoPlayerWidget = NULL;
    this->VideoAborted = false;
}

void ANG_VideoPlayer::StartVideo(ULocalPlayer* InPlayer, FGameplayTag InWidgetLayer, FNG_ReadyUpGateHandle InReadyUpGate) {
}

void ANG_VideoPlayer::OnRep_Aborted() {
}



void ANG_VideoPlayer::HandleVideoReachedEnd() {
}

void ANG_VideoPlayer::HandleVideoPlaybackSuspended() {
}

void ANG_VideoPlayer::HandleVideoOpened(const FString& OpenedUrl) {
}

void ANG_VideoPlayer::HandleVideoClosed() {
}

void ANG_VideoPlayer::HandleGateFinished(FNG_ReadyUpGateHandle Gate) {
}

void ANG_VideoPlayer::DeInitialize() {
}

void ANG_VideoPlayer::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_VideoPlayer, VideoAborted);
}


