extends Node

func _ready() -> void:
	$Button.disabled = true

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_timer_timeout() -> void:
	$Button.disabled = false
