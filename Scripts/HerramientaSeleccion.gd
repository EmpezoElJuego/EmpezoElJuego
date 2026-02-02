extends Control

var PlantsSelects : Array
var PlantsNotSelects : Array
var Pl : int
var Space1 : String
var Space2 : String
var Space3 : String
@export var MusicManager : bool = false
var Space4 : String
var empezar : bool = false
@export var NodeLevel : Node2D
func _ready():
	if MusicManager == false:
		$AudioStreamPlayer2D.play()
	if MusicManager == true:
		$AudioStreamPlayer2D2.play()
	NodeLevel.process_mode = Node.PROCESS_MODE_DISABLED
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	PlantsSelects = get_tree().get_nodes_in_group("SP")
	Pl = PlantsSelects.size()
	if Pl >= 1:
		$a1.visible = true
	else:
		$a1.visible = false
	if Pl >= 2:
		$a2.visible = true
	else:
		$a2.visible = false
	if Pl >= 3:
		$a3.visible = true
	else:
		$a3.visible = false
	if Pl >= 4:
		$a4.visible = true
		$ButtonMan.visible = true
		print(Space1)
		print(Space2)
		print(Space3)
		print(Space4)
		Space1 = PlantsSelects[0].LoadCart
		Space2 = PlantsSelects[1].LoadCart
		Space3 = PlantsSelects[2].LoadCart
		Space4 = PlantsSelects[3].LoadCart
		for PlantsNotSelects in get_tree().get_nodes_in_group("RE"):
			PlantsNotSelects.hide() 
	else:
		$a4.visible = false
		$ButtonMan.visible = false
		for PlantsNotSelects in get_tree().get_nodes_in_group("RE"):
			PlantsNotSelects.show() 
	


func _on_button_man_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		visible = false
		NodeLevel.visible = true
		NodeLevel.process_mode = Node.PROCESS_MODE_INHERIT
		empezar = true
		process_mode = Node.PROCESS_MODE_DISABLED
