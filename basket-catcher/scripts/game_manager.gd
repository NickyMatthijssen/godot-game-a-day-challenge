class_name GameManager extends Node

@export var score_label: Label
@export var lives_label: Label

var score := 0
var lives := 5

func _ready() -> void:
	score_label.text = str(score)
	lives_label.text = str(lives)

func add_score() -> void:
	score += 1
	score_label.text = str(score)

func reduce_lives() -> void:
	lives -= 1
	lives_label.text = str(lives)
	
	if 0 == lives: 
		get_tree().reload_current_scene()
