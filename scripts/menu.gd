extends Control

func _ready() -> void:
	$start.play()

func _on_yes_pressed() -> void:
	$click.play()
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_no_pressed() -> void:
	get_tree().quit()
