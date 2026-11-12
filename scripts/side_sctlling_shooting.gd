extends Node2D

# Input keys wer looking
@export var look_up : String = "ui_up"
@export var look_down : String = "ui_down"
@export var look_left : String = "ui_left"
@export var look_right : String = "ui_right"
# Input shoot key
@export var shoot : String 


# get gun node for cheng look
@onready var gun: Node2D = $gun

# get bulet scene
const BULET = preload("res://side-scrolling-shooting/scens/bulet.tscn")
@onready var barel: Node2D = $gun/barel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var wich_look_poins = Vector2 (int(Input.is_action_pressed(look_left)) - int(Input.is_action_pressed(look_right)) ,
									int(Input.is_action_pressed(look_down)) - int(Input.is_action_pressed(look_up)))
	match wich_look_poins : 
		Vector2(1,0) :
			gun.rotation_degrees = 180
		Vector2(-1,0) :
			gun.rotation_degrees =0
		Vector2(0,1):
			gun.rotation_degrees = 90
		Vector2(0,-1):
			gun.rotation_degrees = -90
			
	
	if Input.is_action_just_pressed(shoot):
		var bulet = BULET.instantiate()
		get_tree().root.add_child(bulet)
		bulet.global_position = barel.global_position
		bulet.rotation = barel.global_rotation
