extends TextureButton

@export var grow_speed: float = 1.3

func _ready() -> void:
	pivot_offset = size / 2.0
	get_tree().current_scene.add_popup()

func _process(delta: float) -> void:
	scale += Vector2.ONE * grow_speed * delta

func _on_pressed() -> void:
	$click.play()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.1)
	tween.tween_callback(queue_free)

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
