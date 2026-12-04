extends Node2D

const level_amount = 15
const bg_amount = 6
var position_buffer = 800
var bg_position_buffer = 0
var started = false

var score = 0
func _physics_process(delta: float) -> void:
	$camera.position.x = $player.position.x + 200
	$bg_parts.position.x = $camera.position.x / 2
	if $player.position.x > position_buffer - 2000:
		new_part()
		%parts.get_children()[0].queue_free()
	if $player.position.x / 2 > bg_position_buffer - 2000:
		new_bg_part()
		%bg_parts.get_children()[0].queue_free()

func _ready() -> void:
	var save = FileAccess.open("user://dat.dat", FileAccess.READ)
	if save:
		score = save.get_var()
		%main_menu.highscore = score
		print(score)
	$camera/bg.visible = true
	new_part()
	new_part()
	new_part()
	new_part()
	new_part()
	new_bg_part()
	new_bg_part()
	new_bg_part()
	new_bg_part()
	new_bg_part()

func _process(delta: float) -> void:
	if $player.movement_speed != 0:
		if len(%player_trail.points) < 100:
			%player_trail.remove_point(len(%player_trail.points) - 1)
			%player_trail.add_point(%player.position)
		else:
			%player_trail.remove_point(0)
			%player_trail.remove_point(len(%player_trail.points) - 1)
			%player_trail.add_point(%player.position)
	%main_menu.distance = floori((%player.position.x - 256) / 200)


func _on_player_request_trail_point() -> void:
	if $player.movement_speed != 0:
		%player_trail.add_point(%player.position)

func new_part():
	var part = load("res://scenes/level_parts/%d.tscn" % randi_range(0, level_amount - 1)).instantiate()
	part.position.x = position_buffer
	%parts.add_child(part)
	position_buffer += part.next_level_part_position

func new_bg_part():
	var part = load("res://scenes/background_parts/%d.tscn" % randi_range(0, bg_amount - 1)).instantiate()
	part.position.x = bg_position_buffer
	%bg_parts.add_child(part)
	bg_position_buffer += part.next_level_part_position

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_up"):
		if !started and %main_menu.can_start: 
			$player.process_mode = Node.PROCESS_MODE_INHERIT


func _on_player_death() -> void:
	if floori((%player.position.x - 256) / 200) > score:
		FileAccess.open("user://dat.dat", FileAccess.WRITE).store_var(floori((%player.position.x - 256) / 200))
	%main_menu.show_retry()

func _on_main_menu_retry() -> void:
	get_tree().change_scene_to_file("res://scenes/baselevel.tscn")
