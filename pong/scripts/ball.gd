class_name Ball extends Sprite2D

signal passed_left_goal
signal passed_right_goal

const NEUTRAL_VERTICAL_DIRECTION := 0

@export_category("Relative paddles")
@export var left_paddle: Paddle
@export var right_paddle: Paddle

@export_category("Ball settings")
@export var initial_ball_speed := 300
@export var ball_speed_multiplier := 1.1

var direction: Vector2 = Vector2.LEFT
var ball_speed: float = initial_ball_speed

func _process(delta: float) -> void:
	if ((position.y < GameViewport.top_wall_position and direction.y < NEUTRAL_VERTICAL_DIRECTION) or (position.y > GameViewport.bottom_wall_position and direction.y > NEUTRAL_VERTICAL_DIRECTION)):
		direction.y = -direction.y
#
	if ((left_paddle.get_global_rect().has_point(position) and direction.x < NEUTRAL_VERTICAL_DIRECTION) or (right_paddle.get_global_rect().has_point(position) and direction.x > NEUTRAL_VERTICAL_DIRECTION)):
		direction.x = -direction.x
		direction.y = randf() * 2.0 - 1
		direction = direction.normalized()
		ball_speed *= ball_speed_multiplier

	position += direction * ball_speed * delta

	if (position.x < GameViewport.left_wall_position or position.x > GameViewport.right_wall_position):
		if position.x < GameViewport.left_wall_position:
			passed_left_goal.emit()
			direction = Vector2.LEFT
		if position.x > GameViewport.right_wall_position:
			passed_right_goal.emit()
			direction = Vector2.RIGHT
		
		position = Vector2.ZERO
		ball_speed = initial_ball_speed

func reset() -> void:
	position = Vector2.ZERO
	direction = Vector2.LEFT
	ball_speed = initial_ball_speed
