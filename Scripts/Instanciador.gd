extends Node2D
var pos : int
var spawn : int
@export var mutant : Array
var spawnmutants : int
var i : int
@export var timerlevel : Node2D

var oleada : int = 1
@export var oleada_final : int = 1
var TiempoEntreTiempo : int = 100
@export var MarcadorDeTiempo : int = 10
var TiempoDeOleada : int
func _ready() -> void:
	TiempoDeOleada = MarcadorDeTiempo
func _process(delta):
	TiempoEntreTiempo -= delta
	if TiempoEntreTiempo <= 0:
		TiempoEntreTiempo = 100
		TiempoDeOleada -= delta
	if TiempoDeOleada <= 0:
		if oleada != oleada_final:
			oleada += 1
		TiempoDeOleada = MarcadorDeTiempo
	print("stad",TiempoDeOleada)
	print("oleada",oleada)
	if timerlevel.TerminoElTiempo == true:
		$Timer.process_mode = Node.PROCESS_MODE_DISABLED
	if oleada == 1:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 0
		if spawnmutants == 2:
			i = 1
		if spawnmutants == 3:
			i = 2
		if spawnmutants == 4:
			i = 3
	if oleada == 2:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 4
		if spawnmutants == 2:
			i = 5
		if spawnmutants == 3:
			i = 6
		if spawnmutants == 4:
			i = 7
	if oleada == 3:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 8
		if spawnmutants == 2:
			i = 9
		if spawnmutants == 3:
			i = 10
		if spawnmutants == 4:
			i = 11
	if oleada == 4:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 12
		if spawnmutants == 2:
			i = 13
		if spawnmutants == 3:
			i = 14
		if spawnmutants == 4:
			i = 15
	if oleada == 5:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 16
		if spawnmutants == 2:
			i = 17
		if spawnmutants == 3:
			i = 18
		if spawnmutants == 4:
			i = 19
	if oleada == 6:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 20
		if spawnmutants == 2:
			i = 21
		if spawnmutants == 3:
			i = 22
		if spawnmutants == 4:
			i = 23
	if oleada == 7:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 24
		if spawnmutants == 2:
			i = 25
		if spawnmutants == 3:
			i = 26
		if spawnmutants == 4:
			i = 27
	if oleada == 8:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 28
		if spawnmutants == 2:
			i = 29
		if spawnmutants == 3:
			i = 30
		if spawnmutants == 4:
			i = 31
	if oleada == 9:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 32
		if spawnmutants == 2:
			i = 33
		if spawnmutants == 3:
			i = 34
		if spawnmutants == 4:
			i = 35
	if oleada == 10:
		spawnmutants = randi_range(1,4)
		if spawnmutants == 1:
			i = 36
		if spawnmutants == 2:
			i = 37
		if spawnmutants == 3:
			i = 38
		if spawnmutants == 4:
			i = 39
	
	if GameManager.Pausado == true:
		queue_free()
func _on_timer_timeout():
	var instance = mutant[i].instantiate()
	spawn = randi_range(1,6)
	if spawn == 1:
		instance.position = $a1.position
		add_child(instance)
	if spawn == 2:
		instance.position = $a2.position
		add_child(instance)
	if spawn == 3:
		instance.position = $a3.position
		add_child(instance)
	if spawn == 4:
		instance.position = $a4.position
		add_child(instance)
	if spawn == 5:
		instance.position = $a5.position
		add_child(instance)
	if spawn == 6:
		instance.position = $a6.position
		add_child(instance)
