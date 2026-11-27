extends CharacterBody2D

var hels : int = 10


func _on_hit_box_area_entered(area: Area2D) -> void:
	if area.is_in_group("bulet") :
		hels -= 1
		area.queue_free()
		if hels == 0 :
			queue_free()
