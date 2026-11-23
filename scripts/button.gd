extends Node2D

signal my_button_pressed

func _on_mirror_button_1_button_down() -> void:
	my_button_pressed.emit()

func _on_mirror_button_2_button_down() -> void:
	my_button_pressed.emit()
