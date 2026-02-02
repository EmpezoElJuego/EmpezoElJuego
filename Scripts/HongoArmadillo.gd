extends CharacterBody2D
var si : bool = false
var animation : bool = false
@export var vida : int = 100
func _physics_process(delta):
	
	if GameManager.Deshielo == true:
		$Hielo.visible = false
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_INHERIT
		$Detection.add_to_group("Planta")
	if si == true:
		vida -= 1 
	else:
		vida
	if vida == 0:
		queue_free()
	print(vida)

func _on_detection_area_entered(area):
	if area.is_in_group("Fuegi"):
		$Hielo.visible = false
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_INHERIT
		$Detection.add_to_group("Planta")
		add_to_group("Mazorca")
	if area.is_in_group("Mutante"):
		$AnimationPlayer.play("Esconder")
		si = true
		print("SI")
	if area.is_in_group("HieloMutante"):
		$Hielo.visible = true
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_DISABLED
		$Detection.remove_from_group("Planta")
	if area.is_in_group("Manos"):
		$AnimationPlayer.play("Esconder")
		si = true
		print("SI")

func _on_detection_area_exited(area):
	si = false
	$AnimationPlayer.play("Salir")


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "Salir":
		$AnimationPlayer.play("Indle")
