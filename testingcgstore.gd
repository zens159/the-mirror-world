extends Node2D
func _ready() -> void:
	
	DialogueBox._event_after_scene_load = "level_4_arrival"
	SceneLoader.load_scene("res://scenes/cornerstore/cornerstore.tscn")
