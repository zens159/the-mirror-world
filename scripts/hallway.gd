extends Node2D


func _ready() -> void:
	get_node("/root/DialogueBox").call_deferred("trigger_event", "intro_start")
