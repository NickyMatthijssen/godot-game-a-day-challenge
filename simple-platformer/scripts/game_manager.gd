class_name GameManager extends Node

@export var score_label: Label

var score := 0

func add_score(added_score: int) -> void:
	score += added_score
	score_label.text = str(score)
