extends Node2D

var Attack : bool = false
var StateAttack : int = 300

func _process(delta):
	if Attack == true:
		StateAttack -= 1
	if StateAttack == 0:
		$MuMoo/AnimationPlayer.play("Attack")
		StateAttack = 300
		
	

func _on_animation_player_animation_finished(anim_name):
	if anim_name == "Ojos":
		$MuMoo/AnimationPlayer.play("Levantarse")
		$MuMoo/DetectorDeColliders.add_to_group("Mutante")
	if anim_name == "Attack":
		$MuMoo/AnimationPlayer.play("Indle")
	if anim_name == "Caer":
		$AnimationPlayer.play("Ojos")
	if anim_name == "Levantarse":
		Attack = true
		$MuMoo/AnimationPlayer.play("Indle")
		






func _on_detector_de_proyectiles_body_entered(body: Node2D) -> void:
	if body.is_in_group("Proyectil") || body.is_in_group("Espinas"):
		$MuMoo/AnimationPlayer.play("Caer")
		$MuMoo/DetectorDeColliders.remove_from_group("Mutante")
		Attack = false
		StateAttack = 300
