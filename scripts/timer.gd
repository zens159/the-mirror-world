extends Label

@export var seconds = 60
@onready var timer:Timer = $Timer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = seconds
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.text = str(roundi(timer.time_left))


func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
