import unreal

FOLDER = "/Game/Mods/SGTestRoom"
MATERIAL_FOLDER = "/Game/Characters/Enemies/Majin/BerserkerBoss/Materials"
MATERIAL_NAME = "MI_BerserkerBoss_Armor"
PORTAL_CLASS = "/Game/Blueprints/Portal/BP_Portal_EndOfLevel.BP_Portal_EndOfLevel_C"
SIZE = 6000.0
WALL = 800.0

tools = unreal.AssetToolsHelpers.get_asset_tools()
editor_assets = unreal.EditorAssetLibrary
material = tools.create_asset(MATERIAL_NAME, MATERIAL_FOLDER, unreal.MaterialInstanceConstant, unreal.MaterialInstanceConstantFactoryNew())
editor_assets.save_loaded_asset(material)
box = editor_assets.duplicate_asset("/Engine/BasicShapes/Cube", FOLDER + "/SM_Box")
box.set_material(0, material)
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
slab("Floor", (0, 0, -50), (SIZE / 100, SIZE / 100, 1))
slab("WallNorth", (half, 0, WALL / 2), (1, SIZE / 100, WALL / 100))
slab("WallSouth", (-half, 0, WALL / 2), (1, SIZE / 100, WALL / 100))
slab("WallEast", (0, half, WALL / 2), (SIZE / 100, 1, WALL / 100))
slab("WallWest", (0, -half, WALL / 2), (SIZE / 100, 1, WALL / 100))

sun = actors.spawn_actor_from_class(unreal.DirectionalLight, unreal.Vector(0, 0, 2000), unreal.Rotator(0, -60, 30))
sun.light_component.set_mobility(unreal.ComponentMobility.MOVABLE)
sun.light_component.set_intensity(2.0)
for index, (x, y) in enumerate(((-1500, -1500), (1500, -1500), (-1500, 1500), (1500, 1500), (0, 0))):
    lamp = actors.spawn_actor_from_class(unreal.PointLight, unreal.Vector(x, y, 600))
    lamp.set_actor_label("Lamp%d" % index)
    lamp.light_component.set_mobility(unreal.ComponentMobility.MOVABLE)
    lamp.light_component.set_intensity(2500.0)
    lamp.light_component.set_attenuation_radius(4000.0)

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
