extends Area2D

@export var PausaMenu : Control
@export var Nivel : Node2D
func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.is_action_pressed("MouseDown"):
			$AnimationPlayer.play("Click")
			print("PULSASTE")
			Nivel.process_mode = Node.PROCESS_MODE_DISABLED
			PausaMenu.visible = true
			PausaMenu.process_mode = Node.PROCESS_MODE_INHERIT

func _on_mouse_entered():
	$Sprite2D.modulate = Color(0.5, 0.5, 0.5, 1.0)


func _on_mouse_exited():
	$Sprite2D.modulate = Color(1, 1, 1, 1.0)
