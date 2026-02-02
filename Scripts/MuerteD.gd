extends Node2D

var Sopa
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Sopa = get_tree().get_nodes_in_group("Sopa")
	var Sop : int = Sopa.size()
	if Sop == 0:
		GameManager.Perdido = true
	
