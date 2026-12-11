extends Node2D
# This script won't inherit a node for whatever reason so we are scrapping this
#@onready var particle: CPUParticles2D = 

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("switch"):
		pass
