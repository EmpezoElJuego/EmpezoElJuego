extends Area2D

var EventTime : bool = true

func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if not has_node("instance") && not has_node("instanceWater"):
			if GameManager.InstanceLike == true:
				if GameManager.Planta == null:
					pass
				else:
					var instance = GameManager.Planta.instantiate()
					instance.position = $Point.position
					instance.name = "instance"  # Asigna un nombre único para identificar la instancia
					add_child(instance)
					GameManager.InstanceLike = false
func _process(delta: float) -> void:
	var HieloTime : int = randi_range(1,800)
	var DeshieloTime : int = randi_range(1,200)
	if GameManager.Deshielo == true:
		HieloTime -= 1 * delta
		print(HieloTime)
		if HieloTime == 0:
			if not has_node("instance") && not has_node("instanceWater"):
				var instance = GameManager.Hielo.instantiate()
				instance.position = $Point.position
				instance.name = "instanceWater"  # Asigna un nombre único para identificar la instancia
				add_child(instance)
				print("HAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")
	if GameManager.Deshielo == false:
		DeshieloTime -= 1 * delta
		print(DeshieloTime)
		if DeshieloTime == 0:
			if has_node("instanceWater"):
				$instanceWater.queue_free()
			
			
