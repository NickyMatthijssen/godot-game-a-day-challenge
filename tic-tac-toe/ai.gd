class_name AI extends Node

const GRID_SIZE := 3

@export var game_manager: GameManager
@export var timer: Timer

func _on_game_manager_turn_updated(shape: GameManager.Shape) -> void:
	if GameManager.Shape.Naught == shape:
		timer.start()

func _on_decision_timer_timeout() -> void:
	var move = null
	if randf() < 0.1:
		move = _get_random_move(game_manager.grid)
	else:
		move = _get_best_move(game_manager.grid)
	
	game_manager.select_cell(move.x, move.y)

func _get_best_move(grid: Array[Array]) -> Vector2i:
	var best_score := -INF
	var best_moves: Array[Vector2i] = []
	
	for row in range(GRID_SIZE):
		for column in range(GRID_SIZE):
			if grid[row][column] != null:
				continue
			
			grid[row][column] = GameManager.Shape.Naught
			var score = _minimax(grid, false)
			grid[row][column] = null

			if score > best_score:
				best_score = score
				best_moves = [Vector2i(row, column)]
			if score == best_score:
				best_moves.append(Vector2i(row, column))
	
	return best_moves.pick_random()

func _minimax(grid: Array[Array], is_maximizing: bool) -> int:
	var winner = game_manager.get_winner(grid)
	if GameManager.Shape.Cross == winner:
		return -1
	elif GameManager.Shape.Naught == winner:
		return 1
	elif game_manager.is_full(grid):
		return 0
		
	if is_maximizing:
		var best_score = -INF

		for row in range(GRID_SIZE):
			for column in range(GRID_SIZE):
				if grid[row][column] == null:
					grid[row][column] = GameManager.Shape.Naught
					var score = _minimax(grid, false)
					grid[row][column] = null
					best_score = max(best_score, score)

		return best_score
	else:
		var best_score = INF

		for row in range(GRID_SIZE):
			for column in range(GRID_SIZE):
				if grid[row][column] == null:
					grid[row][column] = GameManager.Shape.Cross
					var score = _minimax(grid, true)
					grid[row][column] = null
					best_score = min(best_score, score)

		return best_score

func _get_random_move(grid: Array[Array]) -> Vector2i:
	var possible_moves: Array[Vector2i] = []
	for row in range(GRID_SIZE):
		for column in range(GRID_SIZE):
			if grid[row][column] != null:
				continue
			
			possible_moves.append(Vector2i(row, column))
	
	return possible_moves.pick_random()
