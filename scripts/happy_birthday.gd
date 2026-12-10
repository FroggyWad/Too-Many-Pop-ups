extends TextureButton

var candles_blown = 0 # Renamed for clarity since you are blowing them out!

func _ready() -> void:
	$candle1.play("lit")
	$candle2.play("lit")
	$candle3.play("lit")
	get_tree().current_scene.add_popup()

func blow_out_candle(candle: AnimatedSprite2D) -> void:
	if candle.animation == "lit":
		candle.play("blown")
		candles_blown += 1
		
		if candles_blown == 3:
			var tween = create_tween()
			tween.tween_property(self, "modulate:a", 0.0, 0.1)
			tween.tween_callback(queue_free)


func _on_button_1_pressed() -> void:
	$click.play()
	blow_out_candle($candle1)

func _on_button_2_pressed() -> void:
	$click.play()
	blow_out_candle($candle2)

func _on_button_3_pressed() -> void:
	$click.play()
	blow_out_candle($candle3)

func _exit_tree() -> void:
	if get_tree().current_scene:
		get_tree().current_scene.del_popup()
