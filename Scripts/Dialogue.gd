extends Area3D

@export var dialogue_resource: DialogueResource
@export var dialogue_start: String = "start"
@export var WorldLevels : String
@export var personpos : bool = false
func _ready() -> void:
	if personpos == true:
		$Person.position = Vector3(0.102,1.387,0)
func action() -> void:
	DialogueManager.show_example_dialogue_balloon(dialogue_resource,dialogue_start)

func _action_levels():
	get_tree().change_scene_to_file(WorldLevels)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		$Person.visible = true


func _on_body_exited(body: Node3D) -> void:
	$Person.visible = false
