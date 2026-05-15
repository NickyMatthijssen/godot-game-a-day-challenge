class_name Cell extends Button

@export var game_manager: GameManager
@export_range(0, 2) var row: int
@export_range(0, 2) var column: int

var selected := false

func _on_pressed() -> void:
	game_manager.select_cell(row, column)

func _on_game_manager_turn_updated(shape: GameManager.Shape) -> void:
	if selected:
		return
	
	match shape:
		GameManager.Shape.Cross:
			disabled = false
		GameManager.Shape.Naught:
			disabled = true

func _on_game_manager_board_updated(updated_row: int, updated_column: int, shape: GameManager.Shape) -> void:
	if (row == updated_row and column == updated_column):
		match shape:
			GameManager.Shape.Cross:
				text = "X"
			GameManager.Shape.Naught:
				text = "O"
		
		selected = true
		disabled = true

func _on_game_manager_game_ended() -> void:
	disabled = true

func _on_game_manager_game_started() -> void:
	text = ""
	selected = false
	disabled = false
