class_name CatchableObject extends Area2D

const VELOCITY := 600.0

@onready var game_manager: GameManager = %GameManager
@onready var object_pool: ObjectPool = %ObjectPool

func _process(delta: float) -> void:
	if visible:
		position += Vector2.DOWN * VELOCITY * delta

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		game_manager.add_score()
		object_pool.return_object(self)
