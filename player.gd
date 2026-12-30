extends CharacterBody2D

const SPEED = 1000.0

func _physics_process(_delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	move_and_slide()
	var screen_width = get_viewport_rect().size.x
	position.x = clamp(position.x, 50, screen_width - 50)
