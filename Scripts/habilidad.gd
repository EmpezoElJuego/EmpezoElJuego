extends Node2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if GameManager.CargaDeHabilidad == 0:
		process_mode = Node.PROCESS_MODE_DISABLED
		visible = false
