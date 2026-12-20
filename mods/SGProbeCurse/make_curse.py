import unreal

FOLDER = "/Game/Mods/SGProbeCurse"
tools = unreal.AssetToolsHelpers.get_asset_tools()

factory = unreal.BlueprintFactory()
factory.set_editor_property("parent_class", unreal.load_class(None, "/Script/NinjaGarden.NG_CorruptionCard"))
card = tools.create_asset("CC_TestCurse", FOLDER, unreal.Blueprint, factory)
for event in ("OnLevelStarted", "OnNPCSpawned", "OnNPCDeath"):
    unreal.log("PROBE event %s: %s" % (event, unreal.SGModKitLibrary.add_event(card, event)))
unreal.BlueprintEditorLibrary.compile_blueprint(card)
unreal.EditorAssetLibrary.save_loaded_asset(card)

asset_factory = unreal.DataAssetFactory()
asset_factory.set_editor_property("data_asset_class", unreal.load_class(None, "/Script/NinjaGarden.NG_CurseAsset"))
curse = tools.create_asset("CA_TestCurse", FOLDER, None, asset_factory)
curse.set_editor_property("name", unreal.Text("Test Curse"))
curse.set_editor_property("description", unreal.Text("A curse from a mod's pak."))
curse.set_editor_property("weight", 1.0)
for name in ("class_", "class"):
    try:
        curse.set_editor_property(name, card.generated_class())
        unreal.log("PROBE class set through %s" % name)
        break
    except Exception as error:
        unreal.log("PROBE %s failed: %s" % (name, error))
unreal.log("PROBE curse: %s | %s" % (curse.get_editor_property("name"), curse.get_editor_property("class_")))
unreal.EditorAssetLibrary.save_loaded_asset(curse)
unreal.log("PROBE done")
