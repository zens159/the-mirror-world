extends Node2D

func _ready() -> void:
	get_node("/root/DialogueBox").call_deferred("trigger_event", "bathroom_mirror_hint")
