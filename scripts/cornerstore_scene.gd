extends Node

const MAZE_SCENE := "res://scenes/maze/maze.tscn"


func _ready() -> void:
	CgManager.cutscene_finished.connect(_on_cutscene_finished)


func _on_cutscene_finished(cutscene: String) -> void:
	if cutscene != "store":
		return
	DialogueBox._event_after_scene_load = "level_4_after_cashier_cutscene"
	SceneLoader.load_scene(MAZE_SCENE)
