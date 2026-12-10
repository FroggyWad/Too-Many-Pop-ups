extends TextureButton

var is_dying := false

func _ready() -> void:
	get_tree().current_scene.add_popup()

func _on_button_pressed() -> void:
	if is_dying:
		return
	is_dying = true
	
	disabled = true 
	$click.play()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.1)
	tween.tween_callback(queue_free)

	
func _on_timer_timeout() -> void:
	if is_dying:
		return
	
	$sound.play()
	var clone = duplicate()
	clone.modulate.a = 1.0 
	clone.is_dying = false
	
	var random_angle = randf() * TAU
	var random_distance = sqrt(randf()) * 30.0
	var offset = Vector2.RIGHT.rotated(random_angle) * random_distance
	
	clone.position = position + offset
	get_parent().add_child(clone)

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
