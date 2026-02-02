extends Area2D

@export var SPEED : float = 200.0
@export var life : int = 300
func _process(delta: float) -> void:
	position.x += SPEED * delta
	life -= 1
	if life <= 0:
		queue_free()
