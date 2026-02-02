extends CharacterBody2D


@export var SPEED : float = 200.0
@export var SPEEDmax : float = 210.0
@export var impulse : float = 500.0
var move : int = 0
@export var debugmode : bool = false
@export var life : float = 2
@export var lifeice : float = 3
@export var time : int = 400
@export var ganancia : int = 5
@export var EsColor = false
func _physics_process(delta):
	if lifeice <= 0:
		$Hielo.process_mode = Node.PROCESS_MODE_DISABLED
		$Hielo.visible = false
	print(GameManager.CacheMoney)
	if debugmode == true:
		if Input.is_action_pressed("ui_accept"):
			queue_free()
		if Input.is_action_just_pressed("ui_left"):
			move = 4
	$AudioStreamPlayer2D.pitch_scale = randf_range(1.75,1.15)
	if GameManager.CambioDeTiempo == true:
		SPEED = SPEEDmax
		$"Polygonos/Cuerpo/Cara/Ojos Abiertos/Ojos".modulate = Color(0,0,0,1.0)
		$"Polygonos/Cuerpo/Cara/Ojos Abiertos/Pupilas/Pupila".modulate = Color(1.0,1.0,1.0,1.0)
		$"Polygonos/Cuerpo/Cara/Ojos Abiertos/Pupilas/Pupila2".modulate = Color(1.0,1.0,1.0,1.0)
	if life <= 0:
		move = 4
	if move == 0:
		position.x -= SPEED * delta
		$AudioStreamPlayer2D.stop()
		$AnimationPlayer.play("Walk")
	if move == 1:
		position.y -= SPEED * delta
		position.x -= SPEED * delta
	if move == 2:
		position.y += SPEED * delta
		position.x -= SPEED * delta
	if move == 5:
		position.y -= SPEED * delta
		position.x += SPEED * delta
	if move == 6:
		position.y -= SPEED * delta
		position.x -= SPEED * delta
	if move == 3:
		$Timer.stop()
		$AnimationPlayer.play("pegar")
	if move == 4:
		$Timer.stop()
		$AnimationPlayer.play("Muerte")
		$CollisionShape2D.disabled = true
		$DetectorDeProyectiles/CollisionShape2D.disabled = true
		$DetectorDeColliders/CollisionShape2D.disabled = true
	if move == 7:
		$Timer.stop()
		position.x += impulse * delta
		time -= 10
		if time == 0:
			$Timer.start()
			move = 1
			time = 400
		
		

func _on_timer_timeout():
	move = randi_range(1,2)

func _on_detector_de_colliders_area_entered(area):
	if area.is_in_group("Electrino"):
		$AnimationPlayer.play("Daño")
		life -= 1
	if area.is_in_group("1"):
		move = 2
	if area.is_in_group("2"):
		move = 1
	if area.is_in_group("3"):
		move = 6
	if area.is_in_group("4"):
		move = 5
	if area.is_in_group("Trampo"):
		move = 7
	
	if area.is_in_group("Planta"):
		move = 3
		$AudioStreamPlayer2D.play()
	if area.is_in_group("Arbolin") && EsColor == true:
		move = 4
	
	



func _on_detector_de_colliders_area_exited(area):
	if area.is_in_group("Planta"):
		move = 0
		$Timer.start()
	if area.is_in_group("Fire"):
		$Hielo.process_mode = Node.PROCESS_MODE_DISABLED
		$Hielo.visible = false
	


func _on_detector_de_proyectiles_body_entered(body):
	if body.is_in_group("Electrocutar"):
		$AnimationPlayer.play("Daño")
		life -= 0.5
	if body.is_in_group("Proyectil"):
		$AnimationPlayer.play("Daño")
		get_tree().get_first_node_in_group("Proyectil").Destroyed = true
		life -= 1
		print("MASTERMASXTATATATATATA")
	if body.is_in_group("Habilidad"):
		$AnimationPlayer.play("Daño")
		life -= 1
	if body.is_in_group("Espinas"):
		move = 7
	if body.is_in_group("Mutante"):
		GameManager.Perdido = true


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "Daño":
		$AnimationPlayer.play("Walk")
		GameManager.CacheMoney += ganancia
		
	if anim_name == "Muerte":
		queue_free()



func _on_hielo_body_entered(body: Node2D) -> void:
	if body.is_in_group("Proyectil"):
		get_tree().get_first_node_in_group("Proyectil").Destroyed = true
		lifeice -= 1
		print("MASTERMASXTATATATATATA")
