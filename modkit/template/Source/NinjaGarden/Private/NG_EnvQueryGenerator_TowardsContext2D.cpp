#include "NG_EnvQueryGenerator_TowardsContext2D.h"
#include "EnvironmentQuery/Contexts/EnvQueryContext_Querier.h"
#include "EnvironmentQuery/Items/EnvQueryItemType_Point.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=AIModule -ObjectName=EnvQueryContext_Querier -FallbackName=EnvQueryContext_Querier
//CROSS-MODULE INCLUDE V2: -ModuleName=AIModule -ObjectName=EnvQueryItemType_Point -FallbackName=EnvQueryItemType_Point

UNG_EnvQueryGenerator_TowardsContext2D::UNG_EnvQueryGenerator_TowardsContext2D() {
    this->ItemType = UEnvQueryItemType_Point::StaticClass();
    this->Source = UEnvQueryContext_Querier::StaticClass();
    this->Target = NULL;
}


