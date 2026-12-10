extends Node

func _on_timer_timeout() -> void:
	$fade_out.play("fade_out")

func _on_fade_out_animation_finished(anim_name: StringName) -> void:
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
