extends Control

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if GameManager.Pausado == true:
		queue_free()
