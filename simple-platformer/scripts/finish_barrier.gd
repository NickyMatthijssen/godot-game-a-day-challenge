extends Area2D

@export var finished_screen: Control

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		get_tree().paused = true
		finished_screen.show()
 
