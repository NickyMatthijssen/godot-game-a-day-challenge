extends Node2D

@export var points: Array[Node2D]
@export var object_pool: ObjectPool

func _on_timer_timeout() -> void:
	var spawnable_object = object_pool.get_object()
	if null == spawnable_object:
		return
	
	spawnable_object.position = points.pick_random().position
	spawnable_object.show()
