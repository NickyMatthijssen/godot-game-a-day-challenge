extends CharacterBody2D

const SPEED := 500.0

func _physics_process(_delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	if 0.0 != direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
#
	move_and_slide()
