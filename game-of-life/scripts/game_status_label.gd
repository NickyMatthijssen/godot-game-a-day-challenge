extends Label

@export var board: Board
@export var running_text: String
@export var stopped_text: String
@export_color_no_alpha var running_color: Color
@export_color_no_alpha var stopped_color: Color

func _ready() -> void:
	board.running_toggled.connect(_set_label)
	
	_set_label(board.running)

func _set_label(running: bool) -> void:
	if running:
		text = running_text
		add_theme_color_override("font_color", running_color)
	else:
		text = stopped_text
		add_theme_color_override("font_color", stopped_color)
