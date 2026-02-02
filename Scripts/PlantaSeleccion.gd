extends Area2D

@export var Planta_instance : PackedScene
var p_i
var p : bool = false
@export var LoadCart : String
# Called when the node enters the scene tree for the first time.
func _ready():
	p_i = Planta_instance.instantiate()
	add_child(p_i)
	add_to_group("RE")

func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		p_i.modulate = Color(0, 0, 0, 1.0)
		p = true
		$Quitar.visible = true
		add_to_group("SP")
		remove_from_group("RE")


func _on_mouse_entered():
	if p == false:
		p_i.modulate = Color(0.5, 0.5, 0.5, 1.0)


func _on_mouse_exited():
	if p == false:
		p_i.modulate = Color(1, 1, 1, 1.0)




func _on_quitar_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		p_i.modulate = Color(1, 1, 1, 1.0)
		p = false
		remove_from_group("SP")
		add_to_group("RE")
		$Quitar.visible = false
