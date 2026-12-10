extends Node2D

var pop_ups = 0
var flash_timer = 0.0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	var percent = int((60 - $Timer.time_left) / 60 * 100)
	$scan_progress.text = "Scan progress: " + str(percent) + "%"
	
	if pop_ups >= 15:
		flash_timer += delta * 10.0
		$danger_flash.color.a = (sin(flash_timer) + 1.0) * 0.25
	else:
		$danger_flash.color.a = 0.0

func add_popup():
	pop_ups += 1
	$window_amount.text = "Windows: " + str(pop_ups)
	if pop_ups >= 20:
		$spawn_manager/spawn_timer.stop()
		get_tree().change_scene_to_file("res://scenes/lose_screen.tscn")

func del_popup():
	pop_ups -= 1
	$window_amount.text = "Windows: " + str(pop_ups)

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/win.tscn")
