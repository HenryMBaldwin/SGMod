"""Writes blade.fbx, a one-bone blade 100 cm long along +Z. Run: blender --background --python make_blade.py"""

import pathlib

import bpy

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.mesh.primitive_cube_add(size=1.0, location=(0.0, 0.0, 0.5))
blade = bpy.context.active_object
blade.name = "SK_Blade"
blade.scale = (0.06, 0.02, 1.0)
bpy.ops.object.transform_apply(location=True, scale=True)
bpy.ops.object.armature_add(location=(0.0, 0.0, 0.0))
armature = bpy.context.active_object
armature.name = "Armature"
armature.data.bones[0].name = "root"
blade.select_set(True)
bpy.context.view_layer.objects.active = armature
bpy.ops.object.parent_set(type="ARMATURE_NAME")
group = blade.vertex_groups.get("root") or blade.vertex_groups.new(name="root")
group.add([vertex.index for vertex in blade.data.vertices], 1.0, "REPLACE")
bpy.ops.export_scene.fbx(
    filepath=str(pathlib.Path(__file__).with_name("blade.fbx")),
    object_types={"ARMATURE", "MESH"},
    add_leaf_bones=False,
    apply_scale_options="FBX_SCALE_UNITS",
    bake_anim=False,
)
