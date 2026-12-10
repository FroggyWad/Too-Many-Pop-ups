extends Control

var step = 0

func _ready() -> void:
	get_tree().current_scene.add_popup()

func _on_button_1_pressed() -> void:
	$click.play()
	if step == 0:
		$button1.self_modulate.a = 1.0
		step = 1
	else:
		fail()

func _on_button_2_pressed() -> void:
	$click.play()
	if step == 1:
		$button2.self_modulate.a = 1.0
		step = 2
	else:
		fail()

func _on_button_3_pressed() -> void:
	$click.play()
	if step == 2:
		$button3.self_modulate.a = 1.0
		step = 3
	else:
		fail()

func _on_button_4_pressed() -> void:
	$click.play()
	if step == 3:
		$button4.self_modulate.a = 1.0
		step = 4
		you_win()
	else:
		fail()

func fail():
	step = 0
	$button1.self_modulate.a = 0.0
	$button2.self_modulate.a = 0.0
	$button3.self_modulate.a = 0.0
	$button4.self_modulate.a = 0.0

func you_win():
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.1)
	tween.tween_callback(queue_free)

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
