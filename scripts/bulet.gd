extends Area2D

@export var speed : float = 400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position += Vector2.RIGHT.rotated(global_rotation) * speed * delta


func _on_timer_timeout() -> void:
	queue_free()
