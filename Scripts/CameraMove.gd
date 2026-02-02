extends Camera2D

@export var zoom_factor : = 0.1
@export var min_zoom := 0.5
@export var max_zoom := 2.0
var dragging = InputEventMouseMotion
var last_mouse_pos
@export var Move : float = 20

func _process(delta):
	
	if Input.is_action_pressed("MouseDown"):
		if not dragging:
			last_mouse_pos = get_viewport().get_mouse_position()
		dragging = true
	else:
		dragging = false
	if dragging:
		var current_mouse_pos = get_viewport().get_mouse_position()
		var delta_pos = last_mouse_pos - current_mouse_pos 
		offset += delta_pos * Move
		last_mouse_pos = current_mouse_pos
func _input(event):
	if event.is_action_pressed("zoom_in") && zoom <= Vector2(max_zoom,max_zoom):
		zoom += Vector2(zoom_factor,zoom_factor)
	if event.is_action_pressed("zoom_out") && zoom >= Vector2(min_zoom,min_zoom):
		zoom -= Vector2(zoom_factor,zoom_factor)
