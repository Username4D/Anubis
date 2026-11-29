extends Control

var started = false

@export var distance = 0
@export var highscore = 0

func _input(event):
	if Input.is_action_just_pressed("ui_up") and !started:
		%anim.play("gp_start")
		started = true

func _process(delta: float) -> void:
	%distance_display.text = "%dm" % distance
	$%highscore.text = "%dm" % highscore
