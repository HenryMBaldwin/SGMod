#include "SGModKitLibrary.h"

#include "EdGraph/EdGraph.h"
#include "Engine/Blueprint.h"
#include "K2Node_Event.h"
#include "K2Node_FunctionResult.h"
#include "K2Node_VariableGet.h"
#include "Kismet2/BlueprintEditorUtils.h"
#include "Kismet2/KismetEditorUtilities.h"

#include "AssetRegistry/AssetRegistryModule.h"
#include "Engine/SkeletalMesh.h"
#include "PhysicsAssetUtils.h"
#include "PhysicsEngine/PhysicsAsset.h"
#include "PhysicsEngine/PhysicsConstraintTemplate.h"
#include "PhysicsEngine/SkeletalBodySetup.h"
#include "UObject/Package.h"

#include "Dom/JsonObject.h"
#include "EdGraphSchema_K2.h"
#include "Engine/BlueprintGeneratedClass.h"
#include "Engine/SCS_Node.h"
#include "Engine/SimpleConstructionScript.h"
#include "FileHelpers.h"
#include "Interfaces/IPluginManager.h"
#include "K2Node_CustomEvent.h"
#include "Misc/FileHelper.h"
#include "Misc/PackageName.h"
#include "Misc/Paths.h"
#include "Serialization/JsonReader.h"
#include "Serialization/JsonSerializer.h"

#include "Blueprint/WidgetBlueprintGeneratedClass.h"
#include "Blueprint/WidgetTree.h"
#include "Components/PanelWidget.h"
#include "WidgetBlueprint.h"

namespace
{
	FTransform ComponentSpaceRefPose(const FReferenceSkeleton& Skeleton, int32 BoneIndex)
	{
		FTransform Result = FTransform::Identity;
		for (int32 Index = BoneIndex; Index != INDEX_NONE; Index = Skeleton.GetParentIndex(Index))
		{
			Result = Result * Skeleton.GetRefBonePose()[Index];
		}
		return Result;
	}
}

UPhysicsAsset* USGModKitLibrary::CreatePhysicsAsset(USkeletalMesh* Mesh, const FString& AssetPath, const FSGModKitPhysicsSettings& Settings)
{
	if (!Mesh)
	{
		return nullptr;
	}
	UPackage* Package = CreatePackage(*AssetPath);
	UPhysicsAsset* Asset = NewObject<UPhysicsAsset>(Package, *FPackageName::GetShortName(AssetPath), RF_Public | RF_Standalone | RF_Transactional);

	FPhysAssetCreateParams Params;
	Params.MinBoneSize = 0.f;
	Params.bBodyForAll = true;
	Params.bCreateConstraints = true;
	Params.bDisableCollisionsByDefault = true;
	Params.AngularConstraintMode = ACM_Limited;
	Params.GeomType = EFG_Sphyl;
	Params.VertWeight = EVW_DominantWeight;

	FText Error;
	if (!FPhysicsAssetUtils::CreateFromSkeletalMesh(Asset, Mesh, Params, Error, true, false))
	{
		UE_LOG(LogTemp, Error, TEXT("SGModKit: physics asset failed: %s"), *Error.ToString());
		return nullptr;
	}

	int32 CollisionBodyIndex = INDEX_NONE;
	for (int32 BodyIndex = 0; BodyIndex < Asset->SkeletalBodySetups.Num(); ++BodyIndex)
	{
		USkeletalBodySetup* Body = Asset->SkeletalBodySetups[BodyIndex];
		Body->DefaultInstance.LinearDamping = Settings.LinearDamping;
		Body->DefaultInstance.AngularDamping = Settings.AngularDamping;
		if (Settings.KinematicBones.Contains(Body->BoneName))
		{
			Body->PhysicsType = PhysType_Kinematic;
		}
		if (Body->BoneName == Settings.CollisionBone && Settings.CollisionRadius > 0.f)
		{
			const int32 BoneIndex = Mesh->GetRefSkeleton().FindBoneIndex(Body->BoneName);
			FKSphereElem Sphere(Settings.CollisionRadius);
			Sphere.Center = ComponentSpaceRefPose(Mesh->GetRefSkeleton(), BoneIndex).InverseTransformPosition(Settings.CollisionCenter);
			Body->AggGeom.EmptyElements();
			Body->AggGeom.SphereElems.Add(Sphere);
			CollisionBodyIndex = BodyIndex;
		}
	}
	if (CollisionBodyIndex != INDEX_NONE)
	{
		for (int32 BodyIndex = 0; BodyIndex < Asset->SkeletalBodySetups.Num(); ++BodyIndex)
		{
			if (BodyIndex != CollisionBodyIndex)
			{
				Asset->EnableCollision(CollisionBodyIndex, BodyIndex);
			}
		}
	}

	for (UPhysicsConstraintTemplate* Constraint : Asset->ConstraintSetup)
	{
		FConstraintInstance& Instance = Constraint->DefaultInstance;
		Instance.SetAngularSwing1Limit(ACM_Limited, Settings.SwingLimitDegrees);
		Instance.SetAngularSwing2Limit(ACM_Limited, Settings.SwingLimitDegrees);
		Instance.SetAngularTwistLimit(ACM_Limited, Settings.TwistLimitDegrees);
		if (Settings.DriveStiffness > 0.f)
		{
			Instance.SetAngularDriveMode(EAngularDriveMode::SLERP);
			Instance.SetOrientationDriveSLERP(true);
			Instance.SetAngularVelocityDriveSLERP(true);
			Instance.SetAngularDriveAccelerationMode(true);
			Instance.SetAngularDriveParams(Settings.DriveStiffness, Settings.DriveDamping, 0.f);
		}
		Constraint->SetDefaultProfile(Instance);
	}
	Asset->UpdateBodySetupIndexMap();
	Asset->UpdateBoundsBodiesArray();
	Asset->MarkPackageDirty();
	Mesh->MarkPackageDirty();
	FAssetRegistryModule::AssetCreated(Asset);
	return Asset;
}

FString USGModKitLibrary::DescribeClass(UClass* Class)
{
	FString Text;
	if (!Class)
	{
		return Text;
	}
	for (FProperty* Property = Class->PropertyLink; Property && Property->GetOwnerClass() == Class; Property = Property->PropertyLinkNext)
	{
		Text += Property->GetName() + TEXT(" ");
	}
	Text += TEXT("|");
	for (TFieldIterator<UFunction> Function(Class, EFieldIteratorFlags::ExcludeSuper); Function; ++Function)
	{
		Text += TEXT(" ") + Function->GetName();
	}
	return Text;
}

bool USGModKitLibrary::AddEvent(UBlueprint* Blueprint, FName Event)
{
	UEdGraph* Graph = Blueprint ? FBlueprintEditorUtils::FindEventGraph(Blueprint) : nullptr;
	UClass* Parent = Blueprint ? Blueprint->ParentClass.Get() : nullptr;
	if (!Graph || !Parent || !Parent->FindFunctionByName(Event))
	{
		return false;
	}
	int32 Y = Graph->Nodes.Num() * 200;
	UK2Node_Event* Node = FKismetEditorUtilities::AddDefaultEventNode(Blueprint, Graph, Event, Parent, Y);
	if (!Node)
	{
		return false;
	}
	Node->SetEnabledState(ENodeEnabledState::Enabled, true);
	FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(Blueprint);
	return true;
}

bool USGModKitLibrary::SetFocusTarget(UWidgetBlueprint* Blueprint, FName Target)
{
	static const FName Function(TEXT("BP_GetDesiredFocusTarget"));
	UClass* Parent = Blueprint ? Blueprint->ParentClass.Get() : nullptr;
	if (!Parent || !Parent->FindFunctionByName(Function) || FindObject<UEdGraph>(Blueprint, *Function.ToString()))
	{
		return false;
	}
	if (!Blueprint->WidgetTree->FindWidget(Target))
	{
		FEdGraphPinType Type;
		Type.PinCategory = UEdGraphSchema_K2::PC_Object;
		Type.PinSubCategoryObject = UWidget::StaticClass();
		if (!FBlueprintEditorUtils::AddMemberVariable(Blueprint, Target, Type))
		{
			return false;
		}
	}
	// The variable is on the class the graph reads only once the Blueprint is compiled.
	FKismetEditorUtilities::CompileBlueprint(Blueprint);
	UEdGraph* Graph = FBlueprintEditorUtils::CreateNewGraph(Blueprint, Function, UEdGraph::StaticClass(), UEdGraphSchema_K2::StaticClass());
	FBlueprintEditorUtils::AddFunctionGraph<UClass>(Blueprint, Graph, false, Parent);
	TArray<UK2Node_FunctionResult*> Results;
	Graph->GetNodesOfClass(Results);
	if (Results.IsEmpty())
	{
		return false;
	}
	UK2Node_VariableGet* Get = NewObject<UK2Node_VariableGet>(Graph);
	Get->VariableReference.SetSelfMember(Target);
	Graph->AddNode(Get, false, false);
	Get->CreateNewGuid();
	Get->PostPlacedNewNode();
	Get->AllocateDefaultPins();
	UEdGraphPin* Value = Get->GetValuePin();
	UEdGraphPin* Return = Results[0]->FindPin(UEdGraphSchema_K2::PN_ReturnValue);
	if (!Value || !Return || !Graph->GetSchema()->TryCreateConnection(Value, Return))
	{
		return false;
	}
	FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(Blueprint);
	return true;
}

namespace
{
	const TCHAR* StandInEvent = TEXT("SGModStandIn");

	TSharedPtr<FJsonObject> BlueprintLayouts()
	{
		static TSharedPtr<FJsonObject> Layouts;
		if (!Layouts)
		{
			TSharedPtr<IPlugin> Plugin = IPluginManager::Get().FindPlugin(TEXT("SGModKit"));
			FString Text;
			if (Plugin && FFileHelper::LoadFileToString(Text, *FPaths::Combine(Plugin->GetBaseDir(), TEXT("Resources/blueprints.json"))))
			{
				FJsonSerializer::Deserialize(TJsonReaderFactory<>::Create(Text), Layouts);
			}
		}
		return Layouts;
	}

	/** The pin type a layout's type describes, without its container. A class the project lacks becomes Object. */
	bool TerminalType(const FJsonObject& Type, FName& Category, FName& SubCategory, UObject*& SubObject, FString& Error)
	{
		const FString Kind = Type.GetStringField(TEXT("type"));
		static const TMap<FString, FName> Simple = {
			{TEXT("bool"), UEdGraphSchema_K2::PC_Boolean},
			{TEXT("int"), UEdGraphSchema_K2::PC_Int},
			{TEXT("int64"), UEdGraphSchema_K2::PC_Int64},
			{TEXT("byte"), UEdGraphSchema_K2::PC_Byte},
			{TEXT("name"), UEdGraphSchema_K2::PC_Name},
			{TEXT("string"), UEdGraphSchema_K2::PC_String},
			{TEXT("text"), UEdGraphSchema_K2::PC_Text},
		};
		static const TMap<FString, FName> References = {
			{TEXT("object"), UEdGraphSchema_K2::PC_Object},
			{TEXT("class"), UEdGraphSchema_K2::PC_Class},
			{TEXT("soft_object"), UEdGraphSchema_K2::PC_SoftObject},
			{TEXT("soft_class"), UEdGraphSchema_K2::PC_SoftClass},
		};
		SubCategory = NAME_None;
		SubObject = nullptr;
		if (const FName* Found = Simple.Find(Kind))
		{
			Category = *Found;
			return true;
		}
		if (Kind == TEXT("float") || Kind == TEXT("double"))
		{
			Category = UEdGraphSchema_K2::PC_Real;
			SubCategory = Kind == TEXT("float") ? UEdGraphSchema_K2::PC_Float : UEdGraphSchema_K2::PC_Double;
			return true;
		}
		if (const FName* Found = References.Find(Kind))
		{
			Category = *Found;
			UClass* Class = LoadObject<UClass>(nullptr, *Type.GetStringField(TEXT("class")));
			SubObject = Class ? Class : UObject::StaticClass();
			return true;
		}
		if (Kind == TEXT("struct"))
		{
			Category = UEdGraphSchema_K2::PC_Struct;
			SubObject = LoadObject<UScriptStruct>(nullptr, *Type.GetStringField(TEXT("struct")));
			if (!SubObject)
			{
				Error = TEXT("the project has no struct ") + Type.GetStringField(TEXT("struct"));
			}
			return SubObject != nullptr;
		}
		if (Kind == TEXT("enum"))
		{
			Category = UEdGraphSchema_K2::PC_Byte;
			SubObject = LoadObject<UEnum>(nullptr, *Type.GetStringField(TEXT("enum")));
			if (!SubObject)
			{
				Error = TEXT("the project has no enum ") + Type.GetStringField(TEXT("enum"));
			}
			return SubObject != nullptr;
		}
		Error = TEXT("the type ") + Kind + TEXT(" is not supported");
		return false;
	}

	bool PinType(const FJsonObject& Type, FEdGraphPinType& Pin, FString& Error)
	{
		const FString Kind = Type.GetStringField(TEXT("type"));
		const FJsonObject* Main = &Type;
		if (Kind == TEXT("array"))
		{
			Pin.ContainerType = EPinContainerType::Array;
			Main = Type.GetObjectField(TEXT("inner")).Get();
		}
		else if (Kind == TEXT("map"))
		{
			Pin.ContainerType = EPinContainerType::Map;
			Main = Type.GetObjectField(TEXT("key")).Get();
			UObject* ValueObject = nullptr;
			if (!TerminalType(*Type.GetObjectField(TEXT("value")), Pin.PinValueType.TerminalCategory, Pin.PinValueType.TerminalSubCategory, ValueObject, Error))
			{
				return false;
			}
			Pin.PinValueType.TerminalSubCategoryObject = ValueObject;
		}
		UObject* SubObject = nullptr;
		if (!TerminalType(*Main, Pin.PinCategory, Pin.PinSubCategory, SubObject, Error))
		{
			return false;
		}
		Pin.PinSubCategoryObject = SubObject;
		return true;
	}

	/** The class's own property names in the order the game stores them. */
	TArray<FString> OwnProperties(UClass* Class)
	{
		TArray<FString> Names;
		for (FProperty* Property = Class->PropertyLink; Property && Property->GetOwnerClass() == Class; Property = Property->PropertyLinkNext)
		{
			Names.Add(Property->GetName());
		}
		return Names;
	}

	TArray<FString> ExpectedProperties(const FJsonObject& Layout)
	{
		TArray<FString> Names;
		if (Layout.GetBoolField(TEXT("event_graph")))
		{
			Names.Add(TEXT("UberGraphFrame"));
		}
		for (const TCHAR* List : {TEXT("components"), TEXT("variables")})
		{
			for (const TSharedPtr<FJsonValue>& Entry : Layout.GetArrayField(List))
			{
				Names.Add(Entry->AsObject()->GetStringField(TEXT("name")));
			}
		}
		return Names;
	}

	FString MakeStandInAt(const FString& ClassPath, const FJsonObject& Layouts)
	{
		const TSharedPtr<FJsonObject>* Found = nullptr;
		if (!Layouts.TryGetObjectField(ClassPath, Found))
		{
			return TEXT("the kit has no layout for ") + ClassPath;
		}
		const FJsonObject& Layout = **Found;
		FString PackageName, ClassName;
		ClassPath.Split(TEXT("."), &PackageName, &ClassName);
		const FString AssetName = ClassName.LeftChop(2);
		const TArray<FString> Expected = ExpectedProperties(Layout);
		if (FPackageName::DoesPackageExist(PackageName))
		{
			UClass* Existing = LoadObject<UClass>(nullptr, *ClassPath);
			if (Existing && OwnProperties(Existing) == Expected)
			{
				return FString();
			}
			return PackageName + TEXT(" exists and does not match the game's layout; delete it and run this again");
		}

		const FString ParentPath = Layout.GetStringField(TEXT("parent"));
		if (ParentPath.StartsWith(TEXT("/Game/")))
		{
			const FString ParentError = MakeStandInAt(ParentPath, Layouts);
			if (!ParentError.IsEmpty())
			{
				return ParentError;
			}
		}
		UClass* Parent = LoadObject<UClass>(nullptr, *ParentPath);
		if (!Parent)
		{
			return TEXT("the project has no class ") + ParentPath;
		}

		UPackage* Package = CreatePackage(*PackageName);
		bool bWidget = false;
		Layout.TryGetBoolField(TEXT("widget"), bWidget);
		UBlueprint* Blueprint = bWidget
			? FKismetEditorUtilities::CreateBlueprint(Parent, Package, *AssetName, BPTYPE_Normal, UWidgetBlueprint::StaticClass(), UWidgetBlueprintGeneratedClass::StaticClass())
			: FKismetEditorUtilities::CreateBlueprint(Parent, Package, *AssetName, BPTYPE_Normal, UBlueprint::StaticClass(), UBlueprintGeneratedClass::StaticClass());
		if (!Blueprint)
		{
			return TEXT("could not create ") + PackageName;
		}

		// The compiler lists component variables in the reverse of the order their nodes were added.
		const TArray<TSharedPtr<FJsonValue>>& Components = Layout.GetArrayField(TEXT("components"));
		USimpleConstructionScript* Script = Blueprint->SimpleConstructionScript;
		const FName DefaultRootName = USceneComponent::GetDefaultSceneRootVariableName();
		const bool bKeepsDefaultRoot = Components.ContainsByPredicate([&](const TSharedPtr<FJsonValue>& Entry)
		{
			return FName(*Entry->AsObject()->GetStringField(TEXT("name"))) == DefaultRootName;
		});
		// The default scene root has a variable only while it is the root, and takes its turn among the nodes like any other.
		USCS_Node* DefaultRoot = Script ? Script->GetDefaultSceneRootNode() : nullptr;
		bool bRootAdded = false;
		if (DefaultRoot)
		{
			Script->RemoveNode(DefaultRoot, false);
		}
		if (!bKeepsDefaultRoot)
		{
			DefaultRoot = nullptr;
		}
		for (int32 Index = Components.Num() - 1; Index >= 0 && Script; --Index)
		{
			const FJsonObject& Component = *Components[Index]->AsObject();
			const FName Name(*Component.GetStringField(TEXT("name")));
			if (Name == DefaultRootName)
			{
				if (DefaultRoot)
				{
					Script->AddNode(DefaultRoot);
					bRootAdded = true;
				}
				continue;
			}
			UClass* Class = LoadObject<UClass>(nullptr, *Component.GetStringField(TEXT("class")));
			if (!Class || !Class->IsChildOf(UActorComponent::StaticClass()))
			{
				Class = USceneComponent::StaticClass();
			}
			USCS_Node* Node = Script->CreateNode(Class, Name);
			if (bRootAdded && Class->IsChildOf(USceneComponent::StaticClass()))
			{
				DefaultRoot->AddChildNode(Node);
			}
			else
			{
				Script->AddNode(Node);
			}
		}

		for (const TSharedPtr<FJsonValue>& Entry : Layout.GetArrayField(TEXT("variables")))
		{
			const FJsonObject& Variable = *Entry->AsObject();
			const FName Name(*Variable.GetStringField(TEXT("name")));
			FEdGraphPinType Pin;
			if (Variable.GetStringField(TEXT("type")) == TEXT("dispatcher"))
			{
				Pin.PinCategory = UEdGraphSchema_K2::PC_MCDelegate;
				UEdGraph* Graph = FBlueprintEditorUtils::CreateNewGraph(Blueprint, Name, UEdGraph::StaticClass(), UEdGraphSchema_K2::StaticClass());
				const UEdGraphSchema_K2* Schema = GetDefault<UEdGraphSchema_K2>();
				Schema->CreateDefaultNodesForGraph(*Graph);
				Schema->CreateFunctionGraphTerminators(*Graph, static_cast<UClass*>(nullptr));
				Schema->AddExtraFunctionFlags(Graph, FUNC_BlueprintCallable | FUNC_BlueprintEvent | FUNC_Public);
				Schema->MarkFunctionEntryAsEditable(Graph, true);
				Blueprint->DelegateSignatureGraphs.Add(Graph);
			}
			else
			{
				FString Error;
				if (!PinType(Variable, Pin, Error))
				{
					return ClassPath + TEXT(": ") + Name.ToString() + TEXT(": ") + Error;
				}
			}
			if (!FBlueprintEditorUtils::AddMemberVariable(Blueprint, Name, Pin))
			{
				return ClassPath + TEXT(": could not add the variable ") + Name.ToString();
			}
		}

		UEdGraph* EventGraph = FBlueprintEditorUtils::FindEventGraph(Blueprint);
		if (Layout.GetBoolField(TEXT("event_graph")))
		{
			if (!EventGraph)
			{
				return ClassPath + TEXT(": the stand-in has no event graph");
			}
			UK2Node_CustomEvent* Event = NewObject<UK2Node_CustomEvent>(EventGraph);
			Event->CustomFunctionName = StandInEvent;
			Event->CreateNewGuid();
			Event->PostPlacedNewNode();
			Event->AllocateDefaultPins();
			EventGraph->AddNode(Event, false, false);
		}
		else if (EventGraph)
		{
			TArray<UEdGraphNode*> Nodes = EventGraph->Nodes;
			for (UEdGraphNode* Node : Nodes)
			{
				EventGraph->RemoveNode(Node);
			}
		}

		FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(Blueprint);
		FKismetEditorUtilities::CompileBlueprint(Blueprint);
		UClass* Generated = Blueprint->GeneratedClass;
		const TArray<FString> Made = Generated ? OwnProperties(Generated) : TArray<FString>();
		if (Made != Expected)
		{
			return ClassPath + TEXT(": the stand-in came out as [") + FString::Join(Made, TEXT(", ")) + TEXT("], and the game has [") + FString::Join(Expected, TEXT(", ")) + TEXT("]");
		}
		FAssetRegistryModule::AssetCreated(Blueprint);
		Package->MarkPackageDirty();
		if (!UEditorLoadingAndSavingUtils::SavePackages({Package}, false))
		{
			return TEXT("could not save ") + PackageName;
		}
		return FString();
	}
}

FString USGModKitLibrary::MakeStandIn(const FString& Blueprint)
{
	TSharedPtr<FJsonObject> Layouts = BlueprintLayouts();
	if (!Layouts)
	{
		return TEXT("the kit's Resources/blueprints.json is missing or unreadable; run sgmod unreal --update");
	}
	FString ClassPath = Blueprint;
	if (!Blueprint.StartsWith(TEXT("/")))
	{
		const FString Ending = FString::Printf(TEXT(".%s_C"), *Blueprint);
		TArray<FString> Matches;
		for (const auto& Pair : Layouts->Values)
		{
			const FString Key(*Pair.Key);
			if (Key.EndsWith(Ending))
			{
				Matches.Add(Key);
			}
		}
		if (Matches.Num() != 1)
		{
			return Matches.IsEmpty() ? TEXT("the game has no Blueprint named ") + Blueprint : Blueprint + TEXT(" names several Blueprints; give the full path, such as ") + Matches[0];
		}
		ClassPath = Matches[0];
	}
	return MakeStandInAt(ClassPath, *Layouts);
}

UWidget* USGModKitLibrary::AddWidget(UWidgetBlueprint* Blueprint, TSubclassOf<UWidget> Class, FName Name, FName Parent)
{
	if (!Blueprint || !Blueprint->WidgetTree || !Class)
	{
		return nullptr;
	}
	UWidgetTree* Tree = Blueprint->WidgetTree;
	UPanelWidget* Panel = Parent.IsNone() ? nullptr : Cast<UPanelWidget>(Tree->FindWidget(Parent));
	if (!Parent.IsNone() && !Panel)
	{
		return nullptr;
	}
	UWidget* Widget = Tree->ConstructWidget<UWidget>(Class, Name);
	Widget->bIsVariable = true;
	Blueprint->OnVariableAdded(Widget->GetFName());
	if (Panel)
	{
		Panel->AddChild(Widget);
	}
	else
	{
		Tree->RootWidget = Widget;
	}
	FBlueprintEditorUtils::MarkBlueprintAsStructurallyModified(Blueprint);
	return Widget;
}
