extends Label

signal time_up

@export var seconds = 45
@export var restart_on_timeout := true
@onready var timer:Timer = $Timer

var _stopped := false

func _ready() -> void:
	timer.wait_time = seconds
	timer.start()


func _process(delta: float) -> void:
	timer.paused = _stopped or DialogueBox.box.visible
	self.text = str(roundi(timer.time_left))


func stop_countdown() -> void:
	_stopped = true
	timer.paused = true


func _on_timer_timeout() -> void:
	time_up.emit()
	if restart_on_timeout:
		get_tree().reload_current_scene()
	else:
		timer.stop()
