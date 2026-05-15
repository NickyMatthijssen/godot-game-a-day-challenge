class_name PlayerController extends CharacterBody2D

const SPEED := 150.0
const ROLL_SPEED := 250.0
const JUMP_VELOCITY := -300.0
const JUMP_SPEED := 125.0

@export var sprite: AnimatedSprite2D
@export var roll_timer: Timer

var is_rolling := false
var is_falling := false
var is_jumping := false
var jump_direction := 0
var direction := 0

var coyote_time := 0.0
var coyote_timer := 0.1

func _process(delta: float) -> void:
	if not is_on_floor():
		coyote_time += delta
	else:
		coyote_time = 0
	
	direction = Input.get_axis("ui_left", "ui_right")
	if is_falling:
		sprite.play("fall")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and not is_jumping and (is_on_floor() or coyote_time <= coyote_timer):
		is_jumping = true
		roll_timer.stop()
		is_rolling = false
		jump_direction = direction
		velocity.y = JUMP_VELOCITY
	elif is_on_floor() and is_jumping:
		is_jumping = false

	if Input.is_action_just_pressed("roll") and not is_rolling:
		sprite.play("roll")
		is_rolling = true
		roll_timer.start()
	
	var speed = SPEED
	if is_jumping:
		speed = SPEED if jump_direction == direction else JUMP_SPEED
	elif is_rolling:
		speed = ROLL_SPEED
	
	if is_rolling:
		sprite.play("roll")
	elif direction or is_jumping:
		sprite.play("run")
	else:
		sprite.play("idle")

	if direction:
		velocity.x = direction * speed
		
		if 0 < direction:
			sprite.flip_h = false
		else:
			sprite.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()

func _on_roll_timer_timeout() -> void:
	is_rolling = false
