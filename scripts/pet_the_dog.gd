extends TextureButton

var pet_amount = 0

func _ready() -> void:
	get_tree().current_scene.add_popup()

func _on_button_pressed() -> void:
	if not pet_amount == 3:
		$click.play()
		$Label.text = "(" + str(pet_amount) + "/3)"
		pet_amount += 1
	else:
		$click.play()
		var tween = create_tween()
		tween.tween_property(self, "modulate:a", 0.0, 0.1)
		tween.tween_callback(queue_free)

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
