class_name Cell extends Area2D

const SIZE := 30

@export var sprite: Sprite2D
@export_color_no_alpha var alive_color := Color(0, 0, 0)
@export_color_no_alpha var dead_color := Color(1, 1, 1)

@export_category("Nodes")

var state := false

func _ready() -> void:
	set_state(false)
	
func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:	
	if event.is_action_pressed("click"):
		set_state(!state)
		print("Toggled cell state", self)

func set_state(new_state: bool) -> void:
	if state == new_state:
		return
	
	state = new_state
	sprite.modulate = alive_color if state else dead_color

func set_clickable(new_clickable: bool) -> void:
	if input_pickable == new_clickable:
		return
	
	input_pickable = new_clickable
