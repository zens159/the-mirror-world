extends Area2D

@export var cameraSelector:Node2D
@export var player:CharacterBody2D
@export var spawnpoint:Node2D
@export var camera:Camera2D

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body == player:
		player.position = spawnpoint.position
		cameraSelector.changeHumanCamera(camera)
