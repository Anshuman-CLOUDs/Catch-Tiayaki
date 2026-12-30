extends CharacterBody2D

var speed: float = 1000.0
const MAX_SPEED: float = 1800.0

func increase_speed(amount: float) -> void:
	speed = min(MAX_SPEED, speed + amount)

func _physics_process(_delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
	var screen_width = get_viewport_rect().size.x
	position.x = clamp(position.x, 50, screen_width - 50)
