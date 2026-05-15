extends Area2D

@onready var game_manager: GameManager = %GameManager

@export var animation_player: AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		game_manager.add_score(1)
		animation_player.play("collect")
