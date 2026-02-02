extends Area3D

var Esta : bool = false
@export var IsLocal : bool = false
@export var scene : String
func _process(delta):
	if Esta == false:
		$ParteExterior/COL.disabled = false
	if Esta == true:
		$ParteExterior/COL.disabled = true

func _on_body_entered(body):
	if body.is_in_group("Player"):
		if IsLocal == false:
			$ParteExterior/Casa.visible = false
			Esta = true
		if IsLocal == true:
			get_tree().change_scene_to_file(scene)


func _on_body_exited(body):
	$ParteExterior/Casa.visible = true
	Esta = false
