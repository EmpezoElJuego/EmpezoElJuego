extends Node2D


var proyectil_pos : Vector2
@export var Proyectil : Node2D
var mouse_down : bool
var has_started : bool
var area : bool = false
var Shoot : bool = false
var life : int = 250
var fin : bool = true
var PlantasTotales : int 
var PlantasBasicas
@export var Pos1 : Node2D
@export var Pos2 : Node2D
@export var Zona_de_salto : bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	proyectil_pos = Proyectil.global_position
	has_started = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	PlantasBasicas = get_tree().get_nodes_in_group("Mazorca")
	PlantasTotales = PlantasBasicas.size() * PlantasBasicas.size()
	if area == true:
		mouse_down = Input.is_action_pressed("MouseDown")
		if(mouse_down):
			has_started = true
			if(position.distance_to(get_global_mouse_position()) < 100):
				Proyectil.global_position = get_global_mouse_position()
				$Point.global_position = get_global_mouse_position()
			else:
				Proyectil.global_position = proyectil_pos + (get_global_mouse_position()-position).normalized() * 100
				$Point.global_position = proyectil_pos + (get_global_mouse_position()-position).normalized() * 100
		elif has_started:
			has_started = false
			_shoot()
	if Shoot == true: 
		Proyectil.position -= $Point.position * 10 * delta
		$Collision/CollisionShape2D.disabled = true
		life -= 1
	else:
		Proyectil.position
		$Collision/CollisionShape2D.disabled = false
		life = 250
	if Proyectil.Destroyed == true:
		Proyectil.position = Vector2(-1,-2)
		Proyectil.Destroyed = false
		fin = true
		Shoot = false
		GameManager.aparicion = 200
	if fin == true:
		$Proyectil/CollisionShape2D.disabled = true
		$Collision/CollisionShape2D.disabled = true
		Proyectil.visible = false
	else:
		$Proyectil/CollisionShape2D.disabled = false
		$Collision/CollisionShape2D.disabled = false
		Proyectil.visible = true
	if life == 0:
		Proyectil.Destroyed = true
	if PlantasTotales >= 1:
		GameManager.aparicion -= PlantasTotales * delta
	else:
		GameManager.aparicion = 200
	if GameManager.aparicion <= 0:
		fin = false
	if Zona_de_salto == true && Input.is_key_pressed(KEY_UP):
		Arriba()
	if Zona_de_salto == true && Input.is_key_pressed(KEY_DOWN):
		Abajo()
	

func Arriba():
	position = Pos2.position
	$Collision.process_mode = Node.PROCESS_MODE_DISABLED
	$Puerta.visible = true
func Abajo():
	$Puerta.visible = false
	$Collision.process_mode = Node.PROCESS_MODE_INHERIT
	position = Pos1.position

func _on_collision_mouse_entered():
	area = true


func _on_collision_mouse_exited():
	area = false

func _shoot():
	print("DISPARO")
	Shoot = true
