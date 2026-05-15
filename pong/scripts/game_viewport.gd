extends Node2D

var left_wall_position: float
var right_wall_position: float
var top_wall_position: float
var bottom_wall_position: float

func _ready() -> void:
	var screen_size = get_viewport_rect().size
	left_wall_position = (screen_size.x / 2) - screen_size.x
	right_wall_position = screen_size.x / 2
	top_wall_position = (screen_size.y / 2) - screen_size.y
	bottom_wall_position = screen_size.y / 2
