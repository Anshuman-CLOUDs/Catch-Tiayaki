extends Node

const MIN_SPAWN_TIME: float = 0.4
const SPAWN_STEP: float = 0.15
const PLAYER_SPEED_STEP: float = 120.0

var score: int = 0
var lives: int = 4
var time_survived: float = 0.0
var is_game_over: bool = false
var frog_unlocked: bool = false

var taiyaki_scene = preload("res://taiyaki.tscn")
var frog_scene = preload("res://frog.tscn")

func _ready() -> void:
	$LivesLabel.text = "Lives: " + str(lives)

func _on_timer_timeout() -> void:
	if is_game_over:
		return
	var taiyaki = taiyaki_scene.instantiate()
	taiyaki.position = Vector2(randf_range(50, 1100), -50)
	add_child(taiyaki)

func _on_frog_timer_timeout() -> void:
	if is_game_over or not frog_unlocked:
		return
	var frog = frog_scene.instantiate()
	frog.position = Vector2(randf_range(50, 1100), -50)
	add_child(frog)

func update_score() -> void:
	if is_game_over:
		return
	score += 1
	$Label.text = "Score: " + str(score)
	$CatchSFX.play()

	if score % 5 == 0:
		$Timer.wait_time = max(MIN_SPAWN_TIME, $Timer.wait_time - SPAWN_STEP)
		$player.increase_speed(PLAYER_SPEED_STEP)

	if score >= 10 and not frog_unlocked:
		frog_unlocked = true
		$FrogTimer.start()

func _lose_life(play_miss_sfx: bool) -> void:
	if is_game_over:
		return
	if play_miss_sfx:
		$MissSFX.play()
	lives -= 1
	if lives < 0:
		lives = 0
	$LivesLabel.text = "Lives: " + str(lives)
	if lives == 0:
		game_over()

func fish_missed() -> void:
	_lose_life(true)

func frog_hit() -> void:
	if is_game_over:
		return
	$FrogSFX.play()
	_lose_life(false)

func game_over() -> void:
	is_game_over = true
	$BGM.stop()
	$GameOverSFX.play()
	$RestartButton.show()
	$Timer.stop()
	$FrogTimer.stop()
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
