extends CharacterBody2D
@export var Execute : bool = true
var Destroyed : bool = false
var Pochoclo : int
var Astilla : int
@export var texture : Array

func _process(delta):
	Pochoclo = get_tree().get_nodes_in_group("Pochoclos").size()
	Astilla = get_tree().get_nodes_in_group("Astillas").size()
	if Execute == true:
		if Pochoclo >= Astilla:
			$Sprite2D.texture = texture[0]
			remove_from_group("Espinas")
		if Pochoclo <= Astilla:
			$Sprite2D.texture = texture[1]
			add_to_group("Espinas")
	if Execute == false:
		$Sprite2D.texture = texture[1]
		add_to_group("Espinas")
