extends Node2D


func _ready() -> void:
	MusicManager.music_play("res://audio/house_theme.ogg")
	get_node("/root/DialogueBox").call_deferred("trigger_event", "intro_start")
