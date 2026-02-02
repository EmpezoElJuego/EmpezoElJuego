extends Node2D

@export var life : int = 3
@export var object : Node2D
var active : bool = false
var Gas = preload("res://Prefabs/GasHielo.tscn")
func _ready() -> void:
	$Area2D.visible = false
	$Area2D.process_mode = Node.PROCESS_MODE_DISABLED
	GameManager.TenemosQueHelar = false

func _process(delta: float) -> void:
	if life <= 0:
		$Area2D.visible = false
		$Area2D.process_mode = Node.PROCESS_MODE_DISABLED
		active = false
		GameManager.TenemosQueHelar = false



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Proyectil"):
		life -= 1
		object.Destroyed = true


func _on_timer_timeout() -> void:
	$Area2D.visible = true
	$Area2D.process_mode = Node.PROCESS_MODE_INHERIT
	GameManager.TenemosQueHelar = true
	active = true


func _timeout() -> void:
	var loadGas = Gas.instantiate()
	var randomint : int = randi_range(1,3)
	if active == true:
		if randomint == 1:
			add_child(loadGas)
			loadGas.position = $"Area2D/1".position
		if randomint == 2:
			add_child(loadGas)
			loadGas.position = $"Area2D/2".position
		if randomint == 3:
			add_child(loadGas)
			loadGas.position = $"Area2D/3".position
