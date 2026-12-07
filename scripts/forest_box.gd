extends Node

var key = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		
func completeLevel():
	print("Level Complete!")
	SceneLoader.load_scene("res://scenes/lost_forest/forest.tscn")


func _on_gate_trigger_body_entered(body: Node2D) -> void:
	if key:
		if has_node("Human"):
			$Human.key_sprite.visible = false
		completeLevel()
