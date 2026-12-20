import importlib.util
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("gen_standins", REPO / "tools" / "gen_standins.py")
gen_standins = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen_standins)

BUILD_FILE = """public class {name} : ModuleRules {{
    public {name}(ReadOnlyTargetRules Target) : base(Target) {{
        PublicDependencyModuleNames.AddRange(new string[] {{
{dependencies}        }});
    }}
}}
"""

HEADER = """#pragma once
#include "CoreMinimal.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayTags -ObjectName=GameplayTag -FallbackName=GameplayTag
//CROSS-MODULE INCLUDE V2: -ModuleName=Extra -ObjectName=ExtraThing -FallbackName=ExtraThing
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayTags -ObjectName=Missing -FallbackName=Missing
#include "NG_Thing.generated.h"

UCLASS(Blueprintable, MinimalAPI)
class UNG_Thing : public UObject, public IGameplayTagAssetInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere)
    FOdd Odd;

    UNG_Thing();

    UFUNCTION(BlueprintCallable)
    static void Count(const FName Tag) const;

    UFUNCTION(BlueprintCallable)
    void OnSet();
};
"""

UNIT = """#include "NG_Thing.h"

UNG_Thing::UNG_Thing() {
    this->Box = CreateDefaultSubobject<UBoxComponent>(TEXT("Box"));
}

void UNG_Thing::Count(const FName Tag) const {
}
"""


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)


def build_file(name, dependencies):
    return BUILD_FILE.format(name=name, dependencies="".join(f'            "{d}",\n' for d in dependencies))


class GenStandInsTest(unittest.TestCase):
    def setUp(self):
        self.folder = tempfile.TemporaryDirectory()
        root = Path(self.folder.name)
        runtime = root / "ue" / "Engine" / "Source" / "Runtime"
        write(runtime / "GameplayTags" / "GameplayTags.Build.cs", "")
        write(
            runtime / "GameplayTags" / "Classes" / "GameplayTagContainer.h",
            "struct GAMEPLAYTAGS_API FGameplayTag\n{\n};\n",
        )
        write(runtime / "Engine" / "Engine.Build.cs", "")
        write(
            runtime / "Engine" / "Classes" / "Components" / "BoxComponent.h",
            "UCLASS()\nclass ENGINE_API UBoxComponent : public UShapeComponent\n{\n};\n",
        )
        write(root / "ue" / "Engine" / "Plugins" / "Tags" / "Tags.uplugin", "{}")
        write(root / "ue" / "Engine" / "Plugins" / "Tags" / "Source" / "TagsRuntime" / "TagsRuntime.Build.cs", "")
        self.engine = gen_standins.Engine(root / "ue", root / "classes.json")
        self.dump = root / "dump"
        write(self.dump / "NinjaGarden" / "NinjaGarden.Build.cs", build_file("NinjaGarden", ["Engine", "Extra"]))
        write(self.dump / "NinjaGarden" / "Public" / "NG_Thing.h", HEADER)
        write(self.dump / "NinjaGarden" / "Private" / "NG_Thing.cpp", UNIT)
        write(self.dump / "Extra" / "Extra.Build.cs", build_file("Extra", ["Engine"]))
        write(self.dump / "Extra" / "Public" / "ExtraThing.h", "struct FExtraThing {\n};\n")
        (self.dump / "Extra" / "Private").mkdir()

    def tearDown(self):
        self.folder.cleanup()

    def test_generates_the_game_module_and_the_modules_the_engine_lacks(self):
        self.assertEqual(gen_standins.modules_to_generate(self.dump, self.engine), ["Extra", "NinjaGarden"])

    def test_names_the_engine_plugin_a_module_is_in(self):
        self.assertEqual(self.engine.plugin_of("TagsRuntime"), "Tags")
        self.assertIsNone(self.engine.plugin_of("Engine"))

    def test_fixes_the_generated_sources(self):
        gen_standins.fix_headers(self.dump, ["Extra", "NinjaGarden"], self.engine)
        header = (self.dump / "NinjaGarden" / "Public" / "NG_Thing.h").read_text()
        self.assertIn('#include "GameplayTagContainer.h"', header)
        self.assertIn('#include "ExtraThing.h"', header)
        self.assertIn("-ObjectName=Missing", header)
        self.assertIn("UCLASS(Blueprintable)", header)
        self.assertIn("class NINJAGARDEN_API UNG_Thing : public UObject", header)
        self.assertIn("GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const override {}", header)
        self.assertIn("static void Count(const FName Tag);", header)
        unit = (self.dump / "NinjaGarden" / "Private" / "NG_Thing.cpp").read_text()
        self.assertIn('#include "Components/BoxComponent.h"', unit)
        self.assertIn("void UNG_Thing::Count(const FName Tag) {", unit)
        self.assertIn("struct EXTRA_API FExtraThing {", (self.dump / "Extra" / "Public" / "ExtraThing.h").read_text())
        module = (self.dump / "NinjaGarden" / "Private" / "NinjaGardenModule.cpp").read_text()
        self.assertIn("IMPLEMENT_MODULE(FDefaultGameModuleImpl, NinjaGarden);", module)
        build = (self.dump / "NinjaGarden" / "NinjaGarden.Build.cs").read_text()
        self.assertIn('"Slate",', build)
        self.assertEqual(build.count('"Engine",'), 1)

    def test_fixes_what_a_build_log_reports(self):
        header = self.dump / "NinjaGarden" / "Public" / "NG_Thing.h"
        log = (
            f"{header}(13): Error: Type 'FOdd' is not supported by blueprint. Class: UNG_Thing Property: Odd\n"
            "NG_Thing.cpp:3:12: error: constructor for 'UNG_Thing' must explicitly initialize the base class 'UBase'\n"
            "NG_Thing.h:20:10: error: 'UNG_Thing::OnSet' hides overloaded virtual function\n"
            "Base.h:4:22: note: hidden overloaded virtual function 'UBase::OnSet' declared here\n"
        )
        self.assertEqual(gen_standins.fix_from_log(self.dump, log), 4)
        text = header.read_text()
        self.assertIn("    UPROPERTY(EditAnywhere)\n    FOdd Odd;", text)
        self.assertIn("UNG_Thing(const FObjectInitializer& ObjectInitializer);", text)
        self.assertIn("    using UBase::OnSet;\n", text)
        unit = (self.dump / "NinjaGarden" / "Private" / "NG_Thing.cpp").read_text()
        self.assertIn(
            "UNG_Thing::UNG_Thing(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {", unit
        )
        self.assertEqual(gen_standins.fix_from_log(self.dump, log), 0)


if __name__ == "__main__":
    unittest.main()
