class_name TransitionArea
extends Area2D

# Must be a UID (right click -> copy path as UID)
@export var scene_to_load : StringName = &""

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		SceneLoader.load_scene(scene_to_load, body.is_in_group("vampire"))
		if name == "exit":
			DialogueBox._event_after_scene_load = "level_5_ending"
