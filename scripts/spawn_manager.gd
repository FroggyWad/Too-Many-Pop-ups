extends Node

@export var easy_popups: Array[PackedScene]
@export var med_popups: Array[PackedScene]
@export var hard_popups: Array[PackedScene]

var time = 0
var spawn_pool = []
var added_med = false
var added_hard = false

func _ready():
	$spawn_timer.wait_time = 1.4
	$spawn_timer.start()
	spawn_pool.append_array(easy_popups)

func _process(delta):
	time += delta
	
	if time > 22:
		if added_hard == false:
			spawn_pool.append_array(hard_popups)
			added_hard = true
			
	elif time > 10:
		if added_med == false:
			spawn_pool.append_array(med_popups)
			added_med = true

func _on_spawn_timer_timeout():
	if get_tree().current_scene.pop_ups >= 25:
		$spawn_timer.stop()
		return

	var base_wait = max(0.68, 1.4 - (time / 60.0) * 0.72)
	
	var picked_scene
	if time > 35 and randi() % 3 == 0 and hard_popups.size() > 0:
		picked_scene = hard_popups[randi() % hard_popups.size()]
	else:
		picked_scene = spawn_pool[randi() % spawn_pool.size()]
	
	if hard_popups.has(picked_scene):
		$spawn_timer.wait_time = base_wait + 0.4
	else:
		$spawn_timer.wait_time = base_wait
		
	var thing = picked_scene.instantiate()

	var zone = $spawn_zone/CollisionShape2D
	var half_w = zone.shape.size.x / 2
	var half_h = zone.shape.size.y / 2
	
	var left = zone.global_position.x - half_w + 20
	var right = zone.global_position.x + half_w - 240
	var top = zone.global_position.y - half_h + 20
	var bottom = zone.global_position.y + half_h - 180
	
	var pos = Vector2.ZERO
	var player = get_parent().get_node_or_null("Player")
	
	for i in range(10):
		var x = randf_range(left, right)
		var y = randf_range(top, bottom)
		pos = Vector2(x, y)
		if player == null or pos.distance_to(player.global_position) > 200:
			break
	
	get_parent().add_child(thing)
	thing.global_position = pos
