extends Node2D

var Mutantes
var MutantesTotales : int
var TerminoElTiempo : bool = false 
@export var Special : int
@export var decoration : Node2D
@export var nieve : bool = false

func _ready():
	GameManager.CambioDeTiempo = false
	if nieve == false:
		$Background1.modulate = Color(0, 0.9, 0.3, 1.0)
	else:
		$Background1.modulate = Color(1, 1, 1, 1.0)
func _process(delta):
	Mutantes = get_tree().get_nodes_in_group("Mutante")
	MutantesTotales = Mutantes.size()
	if GameManager.Pausado == true:
		queue_free()
	if TerminoElTiempo == true && MutantesTotales == 0:
		GameManager.Ganado = true
	GameManager.TiempoText = str(int(round($Timer.time_left)))
	if GameManager.CambioDeTiempo == true:
		if decoration == null:
			pass
		else:
			decoration.modulate = Color(0, 0.5, 0, 1.0)
		if nieve == false:
			$Background1.modulate = Color(0, 0.5, 0.3, 1.0)
			$Wordfondo.modulate = Color(0, 0.5, 1.0, 1.0)
		else:
			$Background1.modulate = Color(0.6, 0.6, 0.7, 1.0)
			$Wordfondo.modulate = Color(0.6, 0.6, 0.7, 1.0)
		$Fondo.modulate = Color(0,0,0,1.0)
		$Arbusto.modulate = Color(0, 0.5, 0, 1.0)
		GameManager.TiempoText = str(int(round($Timer2.time_left)))
		if Special == 1:
			$"../Ataque".process_mode = Node.PROCESS_MODE_ALWAYS
			$"../Ataque".visible = true

func _on_timer_timeout():
	$Timer2.start()
	print("CAMBIO")
	GameManager.CambioDeTiempo = true


func _on_timer_2_timeout():
	TerminoElTiempo = true
