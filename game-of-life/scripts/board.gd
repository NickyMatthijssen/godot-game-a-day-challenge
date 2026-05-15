class_name Board extends Node2D

signal grid_rendered
signal running_toggled(running: bool)

const POSSIBLE_NEIGHBOUR_DIRECTIONS := [
	Vector2i(-1, -1), Vector2i(0, -1), Vector2i(1, -1),
	Vector2i(-1, 0), Vector2i(1, 0),
	Vector2i(-1, 1), Vector2i(0, 1), Vector2i(1, 1)
]

@export var cell_template: PackedScene

@export_category('Nodes')
@export var timer: Timer
@export var cell_container: Node2D

@export_category('Grid settings')
@export_range(16, 128) var size: int = 16
@export var gap := 1.2

var cells: Array[Array] = []
var running := false

func _ready() -> void:
	timer.timeout.connect(_process_cycle)
	
	_generate_grid()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("start"):
		_toggle_game()
	if event.is_action_pressed("randomize_board"):
		_randomize_board()
	if event.is_action_pressed("reset_board"):
		_reset_board()

func _generate_grid() -> void:
	cells = []
	cells.resize(size)

	for rowIndex in range(size):
		cells[rowIndex] = []
		cells[rowIndex].resize(size)
		
		for columnIndex in range(size):
			var cell = cell_template.instantiate()
			cell.position = Vector2(columnIndex * cell.SIZE * gap, rowIndex * cell.SIZE * gap)
			cells[rowIndex][columnIndex] = cell
			cell_container.add_child(cell)
	
	print('Grid rendered')
	grid_rendered.emit()

# Process cycle based on rules:
# 1. If cell is alive and has less than two neighbors it dies. (Underpopulation)
# 2. If cell is alive and has exactly two or three neighbors it lives on to the next cycle
# 3. If cell is alive and has more than three neighbors it dies. (overpopulation)
# 4. If cell is dead and has exactly three neighbors it is alive again.
func _process_cycle() -> void:
	print("Entering cycle")
	
	var new_states: Dictionary[Cell, bool] = {};
	
	for rowIndex in range(size):
		for columnIndex in range(size):
			var alive_neighbours = 0
			var cell = cells[rowIndex][columnIndex]
			
			for direction in POSSIBLE_NEIGHBOUR_DIRECTIONS:
				var neighbor_row_index = (rowIndex + direction.x + size) % size
				var neighbor_column_index = (columnIndex + direction.y + size) % size
				
				if cells[neighbor_row_index][neighbor_column_index].state:
					alive_neighbours += 1
			
			var next_state = cell.state
			
			if cell.state and (alive_neighbours < 2 or alive_neighbours > 3):
				next_state = false
			elif !cell.state and alive_neighbours == 3:
				next_state = true
			
			if next_state != cell.state:
				new_states[cell] = next_state
	
	for cell in new_states.keys():
		cell.set_state(new_states[cell])
	
	print("Cycle finished")

func _toggle_game() -> void:
	running = !running
	if running:
		timer.start()
		print("Game running")
	else:
		timer.stop()
		print("Game stopped")
	
	for row in cells:
		for cell in row:
			cell.set_clickable(!running)
	
	running_toggled.emit(running)

func _randomize_board() -> void:
	if running:
		print("Cannot randomize board when game is running")
		
		return
	
	for row in cells:
		for cell in row:
			cell.set_state(randi_range(0, 1) as bool)
	
	print("Board randomized")

func _reset_board() -> void:
	running = false
	timer.stop()
	
	for row in cells:
		for cell in row:
			cell.set_clickable(true)
			cell.set_state(false)
	
	running_toggled.emit(running)
	print("Board reset")

func get_board_rect() -> Rect2:
	var rect := Rect2()
	var first := true
	for node in cell_container.get_children():
		if node is Cell:
			var scaled_texture_size = node.sprite.texture.get_size() * node.sprite.scale
			var child = Rect2(node.position - scaled_texture_size / 2, scaled_texture_size)
			
			if first:
				rect = child
				first = false
			else:
				rect = rect.merge(child)
	
	return rect
