class_name GameManager extends Node

signal board_updated(row: int, column: int, shape: Shape)
signal game_ended
signal game_started
signal turn_updated(shape: Shape)

const DEFAULT_GRID: Array[Array] = [
	[null, null, null],
	[null, null, null],
	[null, null, null],
]

const WINNING_PATTERNS: Array[Array] = [
	[[0,0],[0,1],[0,2]],
	[[1,0],[1,1],[1,2]],
	[[2,0],[2,1],[2,2]],
	[[0,0],[1,0],[2,0]],
	[[0,1],[1,1],[2,1]],
	[[0,2],[1,2],[2,2]],
	[[0,0],[1,1],[2,2]],
	[[0,2],[1,1],[2,0]],
]

@export var reset_timer: Timer
@export var cross_score_label: Label
@export var naught_score_label: Label

var current_shape: Shape
var grid: Array[Array] = DEFAULT_GRID.duplicate_deep()

var scores: Dictionary[Shape, int] = {
	Shape.Cross: 0,
	Shape.Naught: 0,
}

enum Shape {
	Cross, # Player
	Naught, # AI
}

func select_cell(row: int, column: int) -> void:
	grid[row][column] = current_shape
	board_updated.emit(row, column, current_shape)
	
	var winner = get_winner(grid)	
	if winner != null:
		game_ended.emit()
		reset_timer.start()
		scores[current_shape] = scores[current_shape] + 1
		cross_score_label.text = str(scores[Shape.Cross])
		naught_score_label.text = str(scores[Shape.Naught])
		return
	
	if is_full(grid):
		game_ended.emit()
		reset_timer.start()
		current_shape = Shape.Cross
		return
	
	match current_shape:
		Shape.Cross:
			current_shape = Shape.Naught
		Shape.Naught:
			current_shape = Shape.Cross
	
	turn_updated.emit(current_shape)


func get_winner(current_grid: Array[Array]):
	for pattern in WINNING_PATTERNS:
		var a = pattern[0]
		var b = pattern[1]
		var c = pattern[2]
		
		var shape = current_grid[a[0]][a[1]]
		
		if shape != null and shape == current_grid[b[0]][b[1]] and shape == current_grid[c[0]][c[1]]:
			return shape
	
	return null

func is_full(current_grid: Array[Array]) -> bool:
	for row in current_grid:
		for cell in row:
			if cell == null:
				return false
	
	return true

func _on_reset_timer_timeout() -> void:
	game_started.emit()
	current_shape = Shape.Cross
	grid = DEFAULT_GRID.duplicate_deep()
