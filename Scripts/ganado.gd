extends Control

@export var Level : int

func _ready():
	$BotonDeIr.NivelApropiado = Level
	if GameManager.Desbloqueo:
		$Tabla/Obtuviste/Moneybag.visible == true
func _process(delta):
	$Tabla/Label2.text = str(GameManager.CacheMoney)
