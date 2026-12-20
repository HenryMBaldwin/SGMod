#include "NG_EnvQueryGenerator_NGCharacterOfClass.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=AIModule -ObjectName=EnvQueryContext_Querier -FallbackName=EnvQueryContext_Querier
//CROSS-MODULE INCLUDE V2: -ModuleName=AIModule -ObjectName=EnvQueryItemType_Actor -FallbackName=EnvQueryItemType_Actor
#include "NG_Character.h"
#include "EnvironmentQuery/Contexts/EnvQueryContext_Querier.h"
#include "EnvironmentQuery/Items/EnvQueryItemType_Actor.h"

UNG_EnvQueryGenerator_NGCharacterOfClass::UNG_EnvQueryGenerator_NGCharacterOfClass() {
    this->ItemType = UEnvQueryItemType_Actor::StaticClass();
    this->SearchedActorClass = ANG_Character::StaticClass();
    this->SearchCenter = UEnvQueryContext_Querier::StaticClass();
}


