extends TextureButton

func _ready() -> void:
	get_tree().current_scene.add_popup()

func _on_pressed() -> void:
	$click.play()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.1)
	tween.tween_callback(queue_free)

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
