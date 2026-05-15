extends Area2D

@export var game_manager: GameManager
@export var object_pool: ObjectPool

func _on_area_entered(area: Area2D) -> void:
	if area is CatchableObject:
		object_pool.return_object(area)
		game_manager.reduce_lives()
