extends CharacterBody2D

var execute : bool = false
var hielo : bool = false
func _on_area_2d_area_entered(area):
	if area.is_in_group("Fuegi"):
		$Hielo.visible = false
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_INHERIT
		$Detection.add_to_group("Planta")
		add_to_group("Mazorca")
	if GameManager.Deshielo == true:
		$Hielo.visible = false
		add_to_group("Electrocutar")
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_INHERIT
		hielo = false
	if area.is_in_group("Mutante"):
		_attack()
	if area.is_in_group("HieloMutante"):
		$Hielo.visible = true
		hielo = true
		remove_from_group("Electrocutar")
		$AnimationPlayer.process_mode = Node.PROCESS_MODE_DISABLED

func _attack():
	if hielo == false:
		$CollisionShape2D.disabled = false
		$ColliderTime.start()
		$Electripostecuerpo.modulate = Color(0.5,0.5,0.5,1.0)
		$AnimationPlayer.play("Atack")
		execute = true
		$Timer.start()

func _on_timer_timeout():
	$CollisionShape2D.disabled = false
	$Electripostecuerpo.modulate = Color(1,1,1,1.0)
	$AnimationPlayer.play("Indle")
	if execute == true:
		_attack()


func _on_area_2d_area_exited(area):
	execute = false


func _on_collider_time_timeout():
	$CollisionShape2D.disabled = true
