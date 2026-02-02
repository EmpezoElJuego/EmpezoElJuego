extends CharacterBody2D
var si = false
var mis = false
@export var vida : int = 100
@export var runcity : float
func _physics_process(delta):
	if GameManager.Deshielo == true:
		$Hielo.visible = false
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_INHERIT
		$Detection.add_to_group("Planta")
		add_to_group("Mazorca")
	if si == true:
		vida -= 1 
		$AnimationPlayer.play("Hit")
	else:
		vida
	if vida == 0:
		queue_free()
	if GameManager.CargaDeHabilidad >= 6:
		$Habilidad.process_mode = Node.PROCESS_MODE_INHERIT
		$Habilidad.visible = true
	$Pua.position.x += runcity * delta
	
	print(vida)
	if GameManager.aparicion == 0 && mis == false:
		$AnimationPlayer.play("Shoot")

func _on_detection_area_entered(area):
	if area.is_in_group("Fuegi"):
		$Hielo.visible = false
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_INHERIT
		$Detection.add_to_group("Planta")
		add_to_group("Mazorca")
	if area.is_in_group("Mutante"):
		si = true
		print("SI")
	if area.is_in_group("HieloMutante"):
		$Hielo.visible = true
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_DISABLED
		$Detection.remove_from_group("Planta")
		remove_from_group("Mazorca")
	if area.is_in_group("Manos"):
		queue_free()
		print("SI")


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "Shoot":
		$AnimationPlayer.play("Indle")
	if anim_name == "Lanzar":
		mis = false
		$Pua.visible = false
		$Pua/CollisionShape2D.disabled = true


func _on_detection_area_exited(area):
	si = false
	$AnimationPlayer.play("Indle")


func _on_timer_timeout():
	$AnimationPlayer.play("Lanzar")
	mis = true
func pua():
	$Pua.position = $Marker2D.position
	$Pua.visible = true
	$Pua/CollisionShape2D.disabled = false
