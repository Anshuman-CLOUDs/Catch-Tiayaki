extends Node

var score: int = 0
var time_survived: float = 0.0
var taiyaki_scene = preload("res://taiyaki.tscn")

func _on_timer_timeout() -> void:
	var taiyaki = taiyaki_scene.instantiate()
	taiyaki.position = Vector2(randf_range(50, 1100), -50)
	add_child(taiyaki)

func update_score() -> void:
	score += 1
	$Label.text = "Score: " + str(score)
	$CatchSFX.play()

func fish_missed() -> void:
	$MissSFX.play()

func _process(delta: float) -> void:
	time_survived += delta
	var total_seconds := int(time_survived)
	var minutes := total_seconds / 60
	var seconds := total_seconds % 60
	$TimeLabel.text = "Time: %02d:%02d" % [minutes, seconds]
