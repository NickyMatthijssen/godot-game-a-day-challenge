extends Label

@export var timer: Timer

func _ready() -> void:
	timer.timeout.connect(_update_fps_counter)
	_update_fps_counter()

func _update_fps_counter() -> void:
	text = str("FPS: ", Engine.get_frames_per_second())
