extends Node2D

@onready var vfx_mirror_switch = $MirrorSwitch
@onready var vfx_click = $Click

func _process(_delta: float) -> void:
	
	# emits particles when switching to the mirror world
	if Input.is_action_just_pressed("switch"):
		# gets current camera and ensures particles are on screen
		var camera := get_viewport().get_camera_2d()
		vfx_mirror_switch.global_position = camera.global_position
		vfx_mirror_switch.global_position = camera.global_position
		vfx_mirror_switch.emitting = true
		print("emitting")
