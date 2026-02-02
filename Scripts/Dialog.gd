extends Node

const Balloon = preload("res://addons/dialogue_manager/example_balloon/example_balloon.tscn")

@export var dialogueResource : DialogueResource
@export var dialogueStart: String = "start"


func action() -> void:
	var balloon: Node = Balloon.instantiate()
	get_tree().current_scene.add_child(balloon)
	balloon.start(dialogueResource,dialogueStart)
