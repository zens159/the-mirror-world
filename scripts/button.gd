extends Node2D

@export var cameraSelector:Node2D

func _on_mirror_button_1_button_down() -> void:
	cameraSelector.switch_world()
