"""Builds the probe's blade mesh and weapon actor in its Unreal project. Run it in the editor, then run sgmod pak."""

import pathlib

import unreal

FOLDER = "/Game/Mods/SGProbeWeaponModel"
SOURCE = pathlib.Path(__file__).resolve().parent / "source" / "blade.fbx"
ACTOR_BASE = "/Game/GameplayAbilitySystem/Trees/BP_TreeWeaponActorBase.BP_TreeWeaponActorBase_C"
tools = unreal.AssetToolsHelpers.get_asset_tools()

problem = unreal.SGModKitLibrary.make_stand_in("BP_TreeWeaponActorBase")
if problem:
    raise RuntimeError(problem)

options = unreal.FbxImportUI()
options.set_editor_property("import_mesh", True)
options.set_editor_property("import_as_skeletal", True)
options.set_editor_property("mesh_type_to_import", unreal.FBXImportType.FBXIT_SKELETAL_MESH)
options.set_editor_property("import_animations", False)
options.set_editor_property("import_materials", False)
options.set_editor_property("import_textures", False)
options.set_editor_property("create_physics_asset", False)
task = unreal.AssetImportTask()
task.set_editor_property("filename", str(SOURCE))
task.set_editor_property("destination_path", FOLDER)
task.set_editor_property("destination_name", "SK_Blade")
task.set_editor_property("automated", True)
task.set_editor_property("replace_existing", True)
task.set_editor_property("save", True)
task.set_editor_property("options", options)
tools.import_asset_tasks([task])
mesh = unreal.load_asset(FOLDER + "/SK_Blade")
if not isinstance(mesh, unreal.SkeletalMesh):
    raise RuntimeError("the blade did not import as a skeletal mesh: %s" % mesh)


def blueprint(name, parent):
    factory = unreal.BlueprintFactory()
    factory.set_editor_property("parent_class", unreal.load_class(None, parent))
    return tools.create_asset(name, FOLDER, unreal.Blueprint, factory)


def inherited_component(owner, name):
    """The owner Blueprint's own copy of a component its parent adds, which holds the owner's changes to it."""
    subobjects = unreal.get_engine_subsystem(unreal.SubobjectDataSubsystem)
    for handle in subobjects.k2_gather_subobject_data_for_blueprint(owner):
        data = subobjects.k2_find_subobject_data_from_handle(handle)
        if str(unreal.SubobjectDataBlueprintFunctionLibrary.get_variable_name(data)) == name:
            return unreal.SubobjectDataBlueprintFunctionLibrary.get_object_for_blueprint(data, owner)
    raise RuntimeError("%s has no component named %s" % (owner.get_name(), name))


actor = blueprint("BP_Blade_Actor", ACTOR_BASE)
actor_defaults = unreal.get_default_object(actor.generated_class())
actor_defaults.get_editor_property("Mesh").set_skeletal_mesh_asset(mesh)
collider = inherited_component(actor, "CapsuleCollider")
collider.set_editor_property("capsule_half_height", 60.0)
collider.set_editor_property("capsule_radius", 25.0)
collider.set_editor_property("relative_location", unreal.Vector(0.0, 0.0, 70.0))
unreal.BlueprintEditorLibrary.compile_blueprint(actor)
unreal.EditorAssetLibrary.save_loaded_asset(actor)

