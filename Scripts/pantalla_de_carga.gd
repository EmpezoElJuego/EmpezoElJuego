extends Control

@onready var scene_load_status : int
var i : int
@export var Textos : Array

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	i = randi_range(0,2)
	$Label2.text = Textos[i]
	ResourceLoader.load_threaded_request(GameManager.change_scene)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scene_load_status = ResourceLoader.load_threaded_get_status(GameManager.change_scene)
	
	

func _on_timer_timeout() -> void:
	get_tree().call_deferred("change_scene_to_packed", ResourceLoader.load_threaded_get(GameManager.change_scene))
