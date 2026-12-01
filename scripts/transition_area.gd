class_name TransitionArea
extends Area2D

@export var scene_to_transition_to : PackedScene

func _on_body_entered(body: CharacterBody2D) -> void:
	get_tree().change_scene_to_packed(scene_to_transition_to)
