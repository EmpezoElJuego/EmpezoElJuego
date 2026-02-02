extends Node3D

@export var WorldLevels : String

func _action_levels():
	get_tree().change_scene_to_file(WorldLevels)
