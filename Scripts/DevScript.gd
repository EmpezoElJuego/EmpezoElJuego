extends Node3D
@export var Feria : Node3D
@export var Harmony : Node3D
@export var Zona1 : Node3D
@export var Zona2 : Node3D
@export var Zona3 : Node3D
@export var Zona4 : Node3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if GameManager.For == 1:
		Zona1.process_mode = Node.PROCESS_MODE_INHERIT
		Zona1.visible = true
		Harmony.process_mode = Node.PROCESS_MODE_DISABLED
		Harmony.visible = false
		Zona2.process_mode = Node.PROCESS_MODE_DISABLED
		Zona2.visible = false
		Zona3.process_mode = Node.PROCESS_MODE_DISABLED
		Zona3.visible = false
		Feria.process_mode = Node.PROCESS_MODE_DISABLED
		Feria.visible = false
		Zona4.process_mode = Node.PROCESS_MODE_DISABLED
		Zona4.visible = false
	if GameManager.For == 2:
		Zona1.process_mode = Node.PROCESS_MODE_DISABLED
		Zona1.visible = false
		Zona2.process_mode = Node.PROCESS_MODE_INHERIT
		Zona2.visible = true
		Harmony.process_mode = Node.PROCESS_MODE_DISABLED
		Harmony.visible = false
		Zona3.process_mode = Node.PROCESS_MODE_DISABLED
		Zona3.visible = false
		Feria.process_mode = Node.PROCESS_MODE_DISABLED
		Feria.visible = false
		Zona4.process_mode = Node.PROCESS_MODE_DISABLED
		Zona4.visible = false
	if GameManager.For == 3:
		Zona1.process_mode = Node.PROCESS_MODE_DISABLED
		Zona1.visible = false
		Zona2.process_mode = Node.PROCESS_MODE_DISABLED
		Zona2.visible = false
		Feria.process_mode = Node.PROCESS_MODE_DISABLED
		Feria.visible = false
		Zona3.process_mode = Node.PROCESS_MODE_INHERIT
		Zona3.visible = true
		Zona4.process_mode = Node.PROCESS_MODE_DISABLED
		Zona4.visible = false
		Harmony.process_mode = Node.PROCESS_MODE_DISABLED
		Harmony.visible = false
	if GameManager.For == 0:
		Zona1.process_mode = Node.PROCESS_MODE_DISABLED
		Zona1.visible = false
		Zona2.process_mode = Node.PROCESS_MODE_DISABLED
		Zona2.visible = false
		Feria.process_mode = Node.PROCESS_MODE_INHERIT
		Feria.visible = true
		Zona3.process_mode = Node.PROCESS_MODE_DISABLED
		Zona3.visible = false
		Zona4.process_mode = Node.PROCESS_MODE_DISABLED
		Zona4.visible = false
		Harmony.process_mode = Node.PROCESS_MODE_DISABLED
		Harmony.visible = false
	if GameManager.For == 4:
		Zona1.process_mode = Node.PROCESS_MODE_DISABLED
		Zona1.visible = false
		Zona2.process_mode = Node.PROCESS_MODE_DISABLED
		Zona2.visible = false
		Feria.process_mode = Node.PROCESS_MODE_DISABLED
		Feria.visible = false
		Zona3.process_mode = Node.PROCESS_MODE_DISABLED
		Zona3.visible = false
		Zona4.process_mode = Node.PROCESS_MODE_INHERIT
		Zona4.visible = true
		Harmony.process_mode = Node.PROCESS_MODE_DISABLED
		Harmony.visible = false
	if GameManager.For == 5:
		Zona1.process_mode = Node.PROCESS_MODE_DISABLED
		Zona1.visible = false
		Zona2.process_mode = Node.PROCESS_MODE_DISABLED
		Zona2.visible = false
		Feria.process_mode = Node.PROCESS_MODE_DISABLED
		Feria.visible = false
		Zona3.process_mode = Node.PROCESS_MODE_DISABLED
		Zona3.visible = false
		Zona4.process_mode = Node.PROCESS_MODE_DISABLED
		Zona4.visible = false
		Harmony.process_mode = Node.PROCESS_MODE_INHERIT
		Harmony.visible = true
		
		
