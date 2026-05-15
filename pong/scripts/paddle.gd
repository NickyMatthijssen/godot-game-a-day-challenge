class_name Paddle extends Sprite2D

@export_category("Input actions")
@export var move_up_action: String
@export var move_down_action: String
@export var set_player_action: String

@export_category("Player settings")
@export var paddle_speed := 500
@export var is_player := true
@export_color_no_alpha var player_color := Color(1, 1, 1)

@export_category("AI settings")
@export var ball: Ball
@export var is_right_paddle: bool
@export var reaction_time := 0.15
@export var error_margin := 0.20
@export var dead_zone := 10.0
@export var lerp_to_desired_velocity_weight := 0.15
@export_color_no_alpha var ai_color := Color(0.5, 0.5, 0.5)

var reaction_timer := 0.0
var velocity := 0.0
var target := 0.0

func _input(event: InputEvent) -> void:
	if event.is_action_pressed(set_player_action):
		is_player = !is_player
		_set_assigned_color()

func _ready() -> void:
	_set_assigned_color()

func _process(delta: float) -> void:
	if is_player:
		_process_player(delta)
	else:
		_process_ai(delta)

func _process_player(delta: float) -> void:
	var move := Vector2.ZERO
	
	if Input.is_action_pressed(move_up_action):
		move += Vector2.UP
	
	if Input.is_action_pressed(move_down_action):
		move += Vector2.DOWN
	
	position = clamp(position + move * paddle_speed * delta, Vector2(position.x, GameViewport.top_wall_position), Vector2(position.x, GameViewport.bottom_wall_position))

func _process_ai(delta: float) -> void:
	# Could use math to determine if the ball is moving towards the paddle, but this is easier for a simple game.
	if (!is_right_paddle and ball.direction.x > 0) or (is_right_paddle and ball.direction.x < 0):
		return
	
	reaction_timer -= delta
	if reaction_timer <= 0:
		reaction_timer = reaction_time
		
		target = ball.position.y + randf_range(-error_margin, error_margin)
	
	if abs(target - position.y) < dead_zone:
		return

	var direction: float = sign(target - position.y)
	var desired_velocity := direction * paddle_speed
	
	velocity = lerp(velocity, desired_velocity, lerp_to_desired_velocity_weight)
	position.y += velocity * delta
	
	position = clamp(position, Vector2(position.x, GameViewport.top_wall_position), Vector2(position.x, GameViewport.bottom_wall_position))

func _set_assigned_color() -> void:
	modulate = player_color if is_player else ai_color

func get_global_rect() -> Rect2:
	var global_rect := get_rect()
	global_rect.position += position
	
	return global_rect

func reset() -> void:
	position = Vector2(position.x, 0)
