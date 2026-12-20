#include "NG_EnvQueryTest_Group_LineOfSight.h"

UNG_EnvQueryTest_Group_LineOfSight::UNG_EnvQueryTest_Group_LineOfSight() {
    this->FilterType = EEnvTestFilterType::Match;
    this->ScoringEquation = EEnvTestScoreEquation::Constant;
    this->UseFriendlies = true;
}


