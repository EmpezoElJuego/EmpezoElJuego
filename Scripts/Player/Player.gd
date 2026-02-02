extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

var move = GameManager.Mover

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		var actionables = $Detection.get_overlapping_areas()
		if actionables.size() > 0:
			actionables[0].action()
			return
		else:
			pass
	if Input.is_action_just_pressed("Cheat"):
		get_tree().change_scene_to_file("res://Escenas/WorldTest.tscn")

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta
	if move == true:
		if Input.is_action_pressed("ui_up"):
			$AnimationPlayer.play("UP")
			$Piernas.play("Piernas")
		if Input.is_action_pressed("ui_down"):
			$AnimationPlayer.play("DOWN")
			$Piernas.play("Piernas")
		if Input.is_action_pressed("ui_left"):
			$AnimationPlayer.play("LEFT")
			$Piernas.play("Piernas")
			$Pies.scale = Vector3(-0.959,1.047,1)
		if Input.is_action_pressed("ui_right"):
			$AnimationPlayer.play("RIGHT")
			$Piernas.play("Piernas")
			$Pies.scale = Vector3(0.959,1.047,1)
		if Input.is_action_just_released("ui_up") || Input.is_action_just_released("ui_left") || Input.is_action_just_released("ui_right") || Input.is_action_just_released("ui_down"):
			$Piernas.stop()
		var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.z = move_toward(velocity.z, 0, SPEED)
	#if Input.is_key_pressed(KEY_1):
	#	$Camera3D.position = Vector3(0, 1.629, 2.797)
	#if Input.is_key_pressed(KEY_2):
	#	$Camera3D.position = Vector3(0, 0.984, 1.338)

	move_and_slide()
