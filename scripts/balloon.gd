extends TextureButton

const clones = preload("res://scenes/popups/basic.tscn")

var top = false

func _ready() -> void:
	get_tree().current_scene.add_popup()

func _process(delta: float) -> void:
	if not Engine.time_scale == 0:
		position.y -= 3
	
	position.y = max(position.y, 0)
	if position.y == 0 and not top:
		top = true
		$pop.play()
		spawn()
		spawn()


func _on_pressed() -> void:
	$click.play()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.1)
	tween.tween_callback(queue_free)


func spawn():
	var clone = clones.instantiate()
	
	var random_angle = randf() * TAU
	var random_distance = sqrt(randf()) * 30.0
	var offset = Vector2.RIGHT.rotated(random_angle) * random_distance
	
	clone.position = position + offset
	get_parent().add_child(clone)

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
