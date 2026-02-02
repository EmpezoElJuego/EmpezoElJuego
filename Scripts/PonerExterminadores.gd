extends Node2D

@export var SE : Control
var Card1 : PackedScene
var Card2 : PackedScene
var Card3 : PackedScene
var Card4 : PackedScene
var StringIN1 : String
var StringIN2 : String
var StringIN3 : String
var StringIN4 : String

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	StringIN1 = SE.Space1 
	StringIN2 = SE.Space2
	StringIN3 = SE.Space3
	StringIN4 = SE.Space4
	if SE.empezar == true:
		Card1 = load(StringIN1)
		Card2 = load(StringIN2)
		Card3 = load(StringIN3)
		Card4 = load(StringIN4)
		
		var InstanceCard1 = Card1.instantiate()
		var InstanceCard2 = Card2.instantiate()
		var InstanceCard3 = Card3.instantiate()
		var InstanceCard4 = Card4.instantiate()
		
		InstanceCard1.position = Vector2(-95,-41)
		InstanceCard2.position = Vector2(90,-41)
		InstanceCard3.position = Vector2(90,40)
		InstanceCard4.position = Vector2(-95,40)
		
		add_child(InstanceCard1)
		add_child(InstanceCard2)
		add_child(InstanceCard3)
		add_child(InstanceCard4)
		
		SE.empezar = false
