extends Node2D


@onready var gun: Node2D = $gun
@onready var barel: Node2D = $gun/barel
@onready var site: Node2D = $site

var BULET = preload("res://sidescrol_with_buten_shoter_2d/scenes/bulet.tscn")

var face_left : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	barel.visible = false
	site.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	gun.rotation_degrees = wrap(gun.rotation_degrees , 0 , 360)
	gun.look_at(get_global_mouse_position())
	if gun.rotation_degrees > 90 and gun.rotation_degrees < 360 : 
		gun.scale.y = -1
	else  : 
		gun.scale.y = 1




	#var dictions = Vector2 (int(Input.is_action_pressed("ui_left")) - int(Input.is_action_pressed("ui_right")) ,
							#int (Input.is_action_pressed("ui_up")) - int(Input.is_action_pressed("ui_down")))
#
	#match dictions :
		#Vector2(1,0):
			#if dictions.y == 0 : 
				#gun.scale = Vector2(-1,1)
				#face_left = true
		#Vector2(-1,0):
			#if dictions.y == 0 : 
				#gun.scale = Vector2(1,1)
				#face_left = false
		#Vector2(0,1):
			#if face_left == false :
				#gun.rotation_degrees = -90
			#if face_left == true :
				#gun.rotation_degrees = 90
		#Vector2(0,-1) : 
			#gun.position = site.position
		#_:
			#if dictions == Vector2.ZERO:
				#gun.rotation_degrees = 0
				#gun.position = Vector2.ZERO
			#
	if Input.is_action_just_pressed("LMB"):
		var bulet = BULET.instantiate()
		get_tree().root.add_child(bulet)
		bulet.global_position = barel.global_position
		bulet.global_rotation = barel.global_rotation
		
