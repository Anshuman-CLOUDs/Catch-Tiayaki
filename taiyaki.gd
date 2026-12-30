extends Area2D

var speed = 200.0
@onready var main_scene = get_parent()
func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > 800:
		get_parent().fish_missed()
		queue_free()


func _on_body_entered(_body: Node2D) -> void:
	get_parent().update_score()
	queue_free()
