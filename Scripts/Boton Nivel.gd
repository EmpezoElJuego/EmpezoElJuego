extends Node2D

@export var NivelSeleccionado : int = 0
var BotonNivel = preload("res://Prefabs/Boton Nivel.tscn")
@export var LevelName : String
@export var namescene : String
func _ready():
	var NIVELA = BotonNivel.instantiate()
	if GameManager.Nivel >= NivelSeleccionado:
		add_child(NIVELA)
		NIVELA.position = $Marker2D.position
		NIVELA.scale = Vector2(20,7.267)
		$BotonNivel.visible = false
		NIVELA.Text = LevelName
		NIVELA.scene = namescene
