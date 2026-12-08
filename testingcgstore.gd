extends Node2D
func _ready() -> void:
	
	DialogueBox._event_after_scene_load = "level_5_ending"
	SceneLoader.load_scene("res://scenes/cornerstore/cornerstore.tscn")
