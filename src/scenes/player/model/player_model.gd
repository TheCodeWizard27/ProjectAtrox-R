class_name PlayerModel
extends Node3D

@onready var skeleton: Skeleton3D = $metarig/Skeleton3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var visual_layer = 1

var _hair_types: Dictionary[int, PackedScene] = {
	0: preload("res://src/assets/models/player/base_mesh.tscn"),
	1: preload("res://src/assets/models/player/heads/head_1.tscn"),
	2: preload("res://src/assets/models/player/heads/head_2.tscn"),
	3: preload("res://src/assets/models/player/heads/head_3.tscn")
}
var _current_hair_type: int = 0

func _ready() -> void:
	pass
	# TODO remove Simple mesh replacement test.
	#var skeleton: Skeleton3D = $Body/BaseMesh/metarig/Skeleton3D
	#var other_skin = preload("res://src/assets/models/player/heads/head_1.tscn").instantiate()
	#var other_skin = preload("res://src/assets/models/player/heads/head_2.tscn").instantiate()
	#var other_skin = preload("res://src/assets/models/player/heads/head_3.tscn").instantiate()
	
	#if(status.combat_class == Enums.CombatClasses.WARRIOR):
		#other_skin = preload("res://src/assets/models/player/character_model.tscn").instantiate()	
	#if(status.combat_class == Enums.CombatClasses.MAGE):
		#other_skin = preload("res://src/assets/models/player/character_model_2.tscn").instantiate()
	
	#var other_skin_skeleton = other_skin.get_node('metarig').get_node('Skeleton3D')
	#
	#var mesh_names: Array[String] = [
	#	'Head',
	#	#'Arms',
	#	#'LowerBody',
	#	#'Legs'
	#]
	#
	#for mesh_path in mesh_names:
	#	skeleton.remove_child(skeleton.get_node(mesh_path))
	#	var new_mesh_node = other_skin_skeleton.get_node(mesh_path)
	#	other_skin_skeleton.remove_child(new_mesh_node)
	#	new_mesh_node.owner = null
	#	skeleton.add_child(new_mesh_node)

func set_height(height: float) -> void:
	skeleton.scale.y = height

func set_width(width: float) -> void:
	var bone_ids: Array[int] = [
		skeleton.find_bone('upper_arm.L'),
		skeleton.find_bone('forearm.L'),
		skeleton.find_bone('upper_arm.R'),
		skeleton.find_bone('forearm.R'),
		skeleton.find_bone('thigh.L'),
		skeleton.find_bone('shin.L'),
		skeleton.find_bone('thigh.R'),
		skeleton.find_bone('shin.R'),
		skeleton.find_bone('spine.001'),
	]
	
	for id in bone_ids:
		skeleton.set_bone_skin_scale(id, Vector3(width, 1, 1))

func set_hair_type(type: int) -> void:
	if (_current_hair_type == type):
		return
	
	var other_skin = (_hair_types.get(type) as PackedScene).instantiate()
	var other_skin_skeleton = other_skin.get_node('metarig').get_node('Skeleton3D')
	_replace_mesh(other_skin_skeleton, 'Head')

func _replace_mesh(target_skin_skeleton: Skeleton3D, target_mesh_part: String) -> void:
	skeleton.remove_child(skeleton.get_node(target_mesh_part))
	var new_mesh_node = target_skin_skeleton.get_node(target_mesh_part) as MeshInstance3D
	target_skin_skeleton.remove_child(new_mesh_node)
	new_mesh_node.owner = null
	
	if (visual_layer != 1):
		new_mesh_node.set_layer_mask_value(1, false)
		new_mesh_node.set_layer_mask_value(visual_layer, true)
	
	skeleton.add_child(new_mesh_node)
