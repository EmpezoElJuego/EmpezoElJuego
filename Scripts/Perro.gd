extends CharacterBody2D

@export var life : float = 1
@export var SPEED = 500

func _physics_process(delta):
	position.x -= SPEED * delta
	if life <= 0:
		queue_free()


func _on_area_2d_body_entered(body):
	if body.is_in_group("Electrocutar"):
		life -= 1


func _on_life_time_timeout():
	queue_free()
