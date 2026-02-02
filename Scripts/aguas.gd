extends Node2D

var SentidoAragnido : int
@export var Water : PackedScene

func _process(delta: float) -> void:
	SentidoAragnido = randi_range(1,2)



func _on_timer_timeout() -> void:
	var instance = Water.instantiate()
	if SentidoAragnido == 1:
		instance.position = $Instance.position
		add_child(instance)
	if SentidoAragnido == 2:
		instance.position = $Instance2.position
		add_child(instance)
