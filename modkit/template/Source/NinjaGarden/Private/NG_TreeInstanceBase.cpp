#include "NG_TreeInstanceBase.h"
#include "Templates/SubclassOf.h"
#include "GameFramework/Pawn.h"

UNG_TreeInstanceBase::UNG_TreeInstanceBase() {
    this->Item = NULL;
    this->OwningPlayer = NULL;
    this->TreeEquipMontage = NULL;
    this->TreeUnequipMontage = NULL;
    this->HeavyLandingMontage = NULL;
    this->TreeEquippedAnimLayer = NULL;
    this->DefaultAnimLayer = NULL;
}



APawn* UNG_TreeInstanceBase::GetTypedPawn(TSubclassOf<APawn> PawnType) const {
    return NULL;
}

APawn* UNG_TreeInstanceBase::GetPawn() const {
    return NULL;
}


