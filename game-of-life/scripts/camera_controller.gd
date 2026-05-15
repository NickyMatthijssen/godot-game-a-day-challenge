extends Camera2D

const REFERENCE_AREA_MULTIPLIER = 10_000

@export var board: Board
@export var base_zoom := 1.0
@export var reference_area := 18
@export var max_zoom := 2
@export var min_zoom := 0.2

func _ready() -> void:
	board.grid_rendered.connect(_position_camera)

func _unhandled_input(event) -> void:
	if event is InputEventMouseButton and event.pressed:
		var zoom_multiplier = 1
		match event.button_index:
			MOUSE_BUTTON_WHEEL_UP:
				zoom_multiplier = 1.1
			MOUSE_BUTTON_WHEEL_DOWN:
				zoom_multiplier = 0.9
		
		_set_zoom(zoom * zoom_multiplier)

func _position_camera() -> void:
	var board_rect = board.get_board_rect()
	var center = board_rect.position + board_rect.size * 0.5
	
	var board_area = board_rect.size.x * board_rect.size.y
	var zoom_scale = sqrt((reference_area * REFERENCE_AREA_MULTIPLIER) / board_area)

	_set_zoom(Vector2(base_zoom * zoom_scale, base_zoom * zoom_scale))
	position = center

func _set_zoom(new_zoom: Vector2) -> void:
	self.zoom = clamp(new_zoom, Vector2.ONE * min_zoom, Vector2.ONE * max_zoom)
