extends Node2D
var pos : int
var spawn : int
@export var mutant : Array
var spawnmutants : int
var i : int
@export var timerlevel : Node2D
func _process(delta):
	if timerlevel.TerminoElTiempo == true:
		print("Tiempo terminado")
		$Timer.process_mode = Node.PROCESS_MODE_DISABLED
	spawnmutants = randi_range(1,4)
	if spawnmutants == 1:
		i = 0
	if spawnmutants == 2:
		i = 1
	if spawnmutants == 3:
		i = 2
	if spawnmutants == 4:
		i = 3
	if GameManager.Pausado == true:
		queue_free()
func _on_timer_timeout():
	var instance = mutant[i].instantiate()
	spawn = randi_range(1,2)
	if spawn == 1:
		instance.position = $a1.position
		add_child(instance)
	if spawn == 2:
		instance.position = $a2.position
		add_child(instance)
