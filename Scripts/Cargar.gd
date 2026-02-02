extends Node3D

@export var cargar : String
# Called when the node enters the scene tree for the first time.
func _process(delta):
	GameManager.WorldLevel = cargar
