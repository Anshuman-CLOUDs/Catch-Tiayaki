extends Node

var score: int = 0
var lives: int = 4
var time_survived: float = 0.0
var is_game_over: bool = false
var taiyaki_scene = preload("res://taiyaki.tscn")

func _ready() -> void:
	$LivesLabel.text = "Lives: " + str(lives)

func _on_timer_timeout() -> void:
	if is_game_over:
		return
	var taiyaki = taiyaki_scene.instantiate()
	taiyaki.position = Vector2(randf_range(50, 1100), -50)
	add_child(taiyaki)

func update_score() -> void:
	if is_game_over:
		return
	score += 1
	$Label.text = "Score: " + str(score)
	$CatchSFX.play()

func fish_missed() -> void:
	if is_game_over:
		return
	$MissSFX.play()
	lives -= 1
	if lives < 0:
		lives = 0
	$LivesLabel.text = "Lives: " + str(lives)
	if lives == 0:
		game_over()

func game_over() -> void:
	is_game_over = true
	$RestartButton.show()
	$Timer.stop()
	$LivesLabel.text = "Game Over!"

func _process(delta: float) -> void:
	if is_game_over:
		return
	time_survived += delta
	var total_seconds := int(time_survived)
	@warning_ignore("integer_division")
	var minutes := total_seconds / 60
	var seconds := total_seconds % 60
	$TimeLabel.text = "Time: %02d:%02d" % [minutes, seconds]


func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
