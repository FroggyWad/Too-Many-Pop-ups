extends TextureButton

func _ready() -> void:
	get_tree().current_scene.add_popup()

func _on_no_pressed() -> void:
	$click.play()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.1)
	tween.tween_callback(queue_free)


func _on_yes_pressed() -> void:
	$click.play()
	var clone = duplicate()
	clone.position = position + Vector2(30, 30)
	get_parent().add_child(clone)

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
