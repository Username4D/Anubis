extends Control

var started = false

func _input(event):
	if Input.is_action_just_pressed("ui_up") and !started:
		%anim.play("gp_start")
		started = true
