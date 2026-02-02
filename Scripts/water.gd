extends Area2D

@export var Speed : float = 20
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position -= Vector2(Speed,0) * delta
