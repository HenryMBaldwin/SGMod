#pragma once
#include "CoreMinimal.h"
#include "NG_CommonActivatableWidget.h"
#include "Templates/SubclassOf.h"
#include "NG_DialogWidget.generated.h"

class UCommonRichTextBlock;
class UCommonTextBlock;
class UDynamicEntryBox;
class UNG_CommonButtonBase;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_DialogWidget : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonTextBlock* Text_Title;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonRichTextBlock* RichText_Description;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UDynamicEntryBox* EntryBox_Buttons;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UNG_CommonButtonBase> EntryBoxButtonClass;
    
public:
    UNG_DialogWidget();

};

