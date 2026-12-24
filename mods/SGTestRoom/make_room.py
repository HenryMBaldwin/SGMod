import unreal

FOLDER = "/Game/Mods/SGTestRoom"
PARENT_MATERIAL = "/Engine/BasicShapes/BasicShapeMaterial"
WALL_GREY = 0.28
FLOOR_GREY = 0.2
ROUGHNESS = 0.9
PORTAL_CLASS = "/Game/Blueprints/Portal/BP_Portal_EndOfLevel.BP_Portal_EndOfLevel_C"
SIZE = 6000.0
WALL = 800.0
# Lux; with EXPOSURE_BIAS 0 a luminance of about 1 cd/m2 is white.
SUN_LUX = 1.5
FILL_LUX = 1.0
FILL_PITCH = -20
EXPOSURE_BIAS = 0.8

tools = unreal.AssetToolsHelpers.get_asset_tools()
editor_assets = unreal.EditorAssetLibrary
materials = unreal.MaterialEditingLibrary
if editor_assets.does_directory_exist(FOLDER):
    editor_assets.delete_directory(FOLDER)


def grey(name, value):
    instance = tools.create_asset(name, FOLDER, unreal.MaterialInstanceConstant, unreal.MaterialInstanceConstantFactoryNew())
    materials.set_material_instance_parent(instance, unreal.load_asset(PARENT_MATERIAL))
    materials.set_material_instance_vector_parameter_value(instance, "Color", unreal.LinearColor(value, value, value, 1))
    materials.set_material_instance_scalar_parameter_value(instance, "Roughness", ROUGHNESS)
    materials.update_material_instance(instance)
    editor_assets.save_loaded_asset(instance)
    return instance


wall_material = grey("MI_Wall", WALL_GREY)
floor_material = grey("MI_Floor", FLOOR_GREY)
box = editor_assets.duplicate_asset("/Engine/BasicShapes/Cube", FOLDER + "/SM_Box")
box.set_material(0, wall_material)
editor_assets.save_loaded_asset(box)

# A plain actor with a mesh, for probes that need an actor class from a mod's pak.
altar_factory = unreal.BlueprintFactory()
altar_factory.set_editor_property("parent_class", unreal.StaticMeshActor)
altar = tools.create_asset("BP_TestAltar", FOLDER, unreal.Blueprint, altar_factory)
altar_defaults = unreal.get_default_object(altar.generated_class())
altar_defaults.static_mesh_component.set_static_mesh(box)
altar_defaults.static_mesh_component.set_mobility(unreal.ComponentMobility.MOVABLE)
unreal.BlueprintEditorLibrary.compile_blueprint(altar)
editor_assets.save_loaded_asset(altar)

levels = unreal.get_editor_subsystem(unreal.LevelEditorSubsystem)
unreal.log("PROBE new level: %s" % levels.new_level(FOLDER + "/L_SGTestRoom"))
actors = unreal.get_editor_subsystem(unreal.EditorActorSubsystem)

def slab(name, location, scale):
    actor = actors.spawn_actor_from_class(unreal.StaticMeshActor, unreal.Vector(*location))
    actor.set_actor_label(name)
    actor.static_mesh_component.set_static_mesh(box)
    actor.set_actor_scale3d(unreal.Vector(*scale))
    actor.static_mesh_component.set_mobility(unreal.ComponentMobility.STATIC)
    return actor

half = SIZE / 2
slab("Floor", (0, 0, -50), (SIZE / 100, SIZE / 100, 1)).static_mesh_component.set_material(0, floor_material)
slab("WallNorth", (half, 0, WALL / 2), (1, SIZE / 100, WALL / 100))
slab("WallSouth", (-half, 0, WALL / 2), (1, SIZE / 100, WALL / 100))
slab("WallEast", (0, half, WALL / 2), (SIZE / 100, 1, WALL / 100))
slab("WallWest", (0, -half, WALL / 2), (SIZE / 100, 1, WALL / 100))

sun = actors.spawn_actor_from_class(unreal.DirectionalLight, unreal.Vector(0, 0, 2000), unreal.Rotator(0, -60, 30))
sun.set_actor_label("Sun")
sun.light_component.set_mobility(unreal.ComponentMobility.MOVABLE)
sun.light_component.set_intensity(SUN_LUX)
for index, yaw in enumerate((45, 135, 225, 315)):
    fill = actors.spawn_actor_from_class(unreal.DirectionalLight, unreal.Vector(0, 0, 2000), unreal.Rotator(0, FILL_PITCH, yaw))
    fill.set_actor_label("Fill%d" % index)
    fill.light_component.set_mobility(unreal.ComponentMobility.MOVABLE)
    fill.light_component.set_intensity(FILL_LUX)
    fill.light_component.set_cast_shadows(False)

exposure = actors.spawn_actor_from_class(unreal.PostProcessVolume, unreal.Vector(0, 0, 0))
exposure.set_actor_label("Exposure")
exposure.set_editor_property("unbound", True)
exposure.set_editor_property("priority", 100.0)
settings = exposure.get_editor_property("settings")
for name, value in (
    ("auto_exposure_method", unreal.AutoExposureMethod.AEM_MANUAL),
    ("auto_exposure_apply_physical_camera_exposure", False),
    ("auto_exposure_bias", EXPOSURE_BIAS),
):
    settings.set_editor_property("override_" + name, True)
    settings.set_editor_property(name, value)
exposure.set_editor_property("settings", settings)

start_class = unreal.PlayerStart
for index in range(4):
    start = actors.spawn_actor_from_class(start_class, unreal.Vector(-2000 + index * 150, -2000, 120))
    start.set_actor_label("Start%d" % index)

spawner = actors.spawn_actor_from_class(
    unreal.load_class(None, "/Script/NinjaGarden.NG_PortalSpawner"), unreal.Vector(2000, 2000, 0)
)
spawner.set_actor_label("PortalSpawner")
portal = unreal.NG_PortalInfo()
portal.import_text('(Class="%s",UseActorTransform=True)' % PORTAL_CLASS)
spawner.set_editor_property("portals", [portal])
unreal.log("PROBE portals: %s" % spawner.get_editor_property("portals")[0].export_text())

unreal.log("PROBE saved: %s" % levels.save_current_level())
unreal.log("PROBE actors: %d" % len(actors.get_all_level_actors()))
