extends Area2D

@export var CodigoDePlanta : String
var TiempoStop : bool = true
func _process(delta):
	$Node2D/Label.text = str(int(round($Node2D/Timer.time_left)))
func _on_input_event(viewport, event, shape_idx):
	if TiempoStop == true:
		if event is InputEventMouseButton:
			print("Carta")
			$AnimationPlayer.play("Click")
			GameManager.PlantaSeleccionada = CodigoDePlanta
			GameManager.InstanceLike = true
			TiempoStop = false
			$Node2D/Timer.start()


func _on_timer_timeout():
	TiempoStop = true
