class_name TransitionArea
extends Area2D

# Must be a UID (right click -> copy path as UID)
@export var scene_to_load : StringName = &""

func _on_body_entered(body: CharacterBody2D) -> void:
	SceneLoader.load_scene(scene_to_load)
	#get_tree().change_scene_to_packed(scene_to_transition_to)
