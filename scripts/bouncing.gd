extends TextureButton

@export var speed: float = 350.0
var velocity: Vector2 = Vector2.ZERO

func _ready() -> void:
	get_tree().current_scene.add_popup()
	
	# Pick a random direction (0 to 360 degrees in radians)
	var random_angle = randf() * TAU
	velocity = Vector2.RIGHT.rotated(random_angle) * speed

func _on_pressed() -> void:
	$click.play()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.1)
	tween.tween_callback(queue_free)

func _process(delta: float) -> void:
	position += velocity * delta
	var max_pos = get_viewport_rect().size - (size * scale)
	
	if position.x <= 0.0 or position.x >= max_pos.x:
		$bounce.play()
		position.x = clamp(position.x, 0.0, max_pos.x)
		velocity.x = -velocity.x
		
	if position.y <= 0.0 or position.y >= max_pos.y:
		$bounce.play()
		position.y = clamp(position.y, 0.0, max_pos.y)
		velocity.y = -velocity.y

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
