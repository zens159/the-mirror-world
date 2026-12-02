extends Camera2D

@export var target: Node2D
@export var bounds: Control

@export_range(1.0, 30.0, 0.5) var follow_speed := 8.0


func _ready() -> void:
	position_smoothing_speed = follow_speed
	position_smoothing_enabled = true
	_apply_bounds()
	snap_to_target()


func _physics_process(_delta: float) -> void:
	if target != null:
		global_position = target.global_position

func snap_to_target() -> void:
	if target != null:
		global_position = target.global_position
	reset_smoothing()

func _apply_bounds() -> void:
	if bounds == null:
		return
	var rect := bounds.get_global_rect()
	limit_left = int(rect.position.x)
	limit_top = int(rect.position.y)
	limit_right = int(rect.end.x)
	limit_bottom = int(rect.end.y)
