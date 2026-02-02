extends TextureProgressBar

func _process(delta: float) -> void:
	value = int(GameManager.aparicion)
