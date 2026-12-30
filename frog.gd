extends Area2D

@export var speed: float = 260.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > 800:
		queue_free()

func _on_body_entered(_body: Node2D) -> void:
	var main_node := get_parent()
	if main_node and main_node.has_method("frog_hit"):
		main_node.frog_hit()
	queue_free()
