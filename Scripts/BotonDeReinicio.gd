extends Area2D

func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		get_tree().reload_current_scene()
