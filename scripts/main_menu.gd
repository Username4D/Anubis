extends Control

var started = false

@export var can_start = true

@export var distance = 0
@export var highscore = 0

func _input(event):
	if Input.is_action_just_pressed("ui_up") and !started and can_start:
		%anim.play("gp_start")
		started = true

func _process(delta: float) -> void:
	%distance_display.text = "%dm" % distance
	$%highscore.text = "%dm" % highscore


func _on_copyright_button_pressed() -> void:
	can_start = false
	%credit.visible = true

func _ready() -> void:
	%credit_container.get_v_scroll_bar().self_modulate.a = 0
	%credit_label.visible = true


func _on_close_button_pressed() -> void:
	%credit.visible = false
	can_start = true

signal retry

func show_retry():
	$anim.play("show_retry")


func _on_retry_pressed() -> void:
	retry.emit()
