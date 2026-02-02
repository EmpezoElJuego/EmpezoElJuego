extends Area2D





func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		get_tree().reload_current_scene()
		
func _on_mouse_entered():
	$Sprite2D.modulate = Color(0.5, 0.5, 0.5, 1.0)


func _on_mouse_exited():
	$Sprite2D.modulate = Color(1, 1, 1, 1.0)
