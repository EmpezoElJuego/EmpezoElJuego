extends Area2D

@export var scene : String
@export var Text : String
@export var esnivel : bool
@export var zone : bool
@export var ZoneINT : int
@export var NivelApropiado : int = 0
func _process(delta):
	$Texto.text = Text

func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.is_action_pressed("MouseDown"):
			$Sprite2D.modulate = Color(0, 0, 0, 1.0)
			print("PULSASTE")
			GameManager.change_scene = scene
			get_tree().change_scene_to_file("res://Escenas/Pantalla de Carga.tscn")
			if esnivel == true && NivelApropiado >= GameManager.Nivel:
				GameManager.Nivel = NivelApropiado
			if zone == true:
				GameManager.For = ZoneINT


func _on_mouse_entered():
	$Sprite2D.modulate = Color(0.5, 0.5, 0.5, 1.0)


func _on_mouse_exited():
	$Sprite2D.modulate = Color(1, 1, 1, 1.0)
