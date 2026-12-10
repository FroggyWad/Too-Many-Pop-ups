extends Node

@export var max_popups = 60
@export var start_delay = 3.0

var popup_scene = preload("res://scenes/popups/wake_up.tscn")

func _ready():
	start_alarm_fade()
	
	await get_tree().create_timer(start_delay).timeout
	
	var delays = [1.0, 0.75, 0.5, 0.25, 0.1]
	
	for i in range(max_popups):
		spawn_popup()
		var wait = delays[min(i, delays.size() - 1)]
		if i >= delays.size():
			wait = 0.05
		await get_tree().create_timer(wait).timeout

func start_alarm_fade():
	$alarm_sound.volume_db = -80.0
	$alarm_sound.stop()
	
	await get_tree().create_timer(2.0).timeout
	
	$alarm_sound.play()
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)
	tween.tween_property($alarm_sound, "volume_db", 0.0, 5)

func spawn_popup():
	var thing = popup_scene.instantiate()

	var zone = $spawn_zone/CollisionShape2D
	var w = zone.shape.size.x / 2 - 120
	var h = zone.shape.size.y / 2 - 90
	
	var x = randf_range(zone.global_position.x - w, zone.global_position.x + w)
	var y = randf_range(zone.global_position.y - h, zone.global_position.y + h)
	
	add_child(thing)
	thing.global_position = Vector2(x, y)
	$error_sound.play()

func _on_fade_timer_timeout() -> void:
	$fade.play("fade")

func _on_fade_animation_finished(anim_name: StringName) -> void:
	get_tree().change_scene_to_file("res://scenes/end_cutscene.tscn")
