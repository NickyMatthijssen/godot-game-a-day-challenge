class_name GameManager extends Node2D

@export_category("Game objects")
@export var ball: Ball
@export var left_paddle: Paddle
@export var right_paddle: Paddle

@export_category("Labels")
@export var left_score_label: Label
@export var right_score_label: Label

var left_score: int = 0
var right_score: int = 0

func _ready() -> void:
	ball.passed_left_goal.connect(_on_ball_passed_left_goal)
	ball.passed_right_goal.connect(_on_ball_passed_right_goal)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("reset"):
		_reset_game()

func _on_ball_passed_left_goal() -> void:
	right_score += 1
	right_score_label.text = str(right_score)
	left_paddle.reset()
	right_paddle.reset()

func _on_ball_passed_right_goal() -> void:
	left_score += 1
	left_score_label.text = str(left_score)
	left_paddle.reset()
	right_paddle.reset()
	
func _reset_game() -> void:
	left_score = 0
	left_score_label.text = str(left_score)
	right_score = 0
	right_score_label.text = str(right_score)
	
	ball.reset()
	left_paddle.reset()
	right_paddle.reset()
