extends CharacterBody2D


func _on_area_2d_area_entered(area):
	if area.is_in_group("Mutante"):
		GameManager.CargaDeHabilidad += 1
		$AnimationPlayer.play("Die")


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "Die":
		queue_free()
