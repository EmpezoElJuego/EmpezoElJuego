extends CharacterBody2D

@export var life : int = 2 
var hielo : bool = false
func _process(delta):
	if GameManager.Deshielo == true:
		$Hielo.visible = false
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_INHERIT
		$Detection.add_to_group("Trampo")
		hielo = false
	if life == 0:
		queue_free()
	if GameManager.Bajada == true:
		position.y += 400 * delta

func _on_detection_area_entered(area):
	if area.is_in_group("Fuegi"):
		$Hielo.visible = false
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_INHERIT
		$Detection.add_to_group("Planta")
		add_to_group("Mazorca")
	if area.is_in_group("HieloMutante"):
		$Hielo.visible = true
		hielo = true
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_DISABLED
		$Detection.process_mode = Node.PROCESS_MODE_DISABLED
		$Detection.remove_from_group("Trampo")
	if area.is_in_group("Mutante") && hielo == false:
		life -= 1
		$Curita.visible = true
		$Trampo2/Cara/Boca.scale = Vector2(0.383,-0.414)
