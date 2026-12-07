extends CanvasLayer

@onready var mirror_button = $Mirror1
@onready var panel = $Panel
@onready var bat_sprite = $Sprite2D

func _process(_delta: float) -> void:
	var vampire = get_tree().get_first_node_in_group("vampire")
	if is_instance_valid(vampire):
		if vampire.current or (is_instance_valid(vampire.bat) and vampire.bat.current):
			panel.visible = true
			bat_sprite.visible = true
		else:
			panel.visible = false
			bat_sprite.visible = false
	else:
		panel.visible = false
		bat_sprite.visible = false
	
	var camera_selector = get_tree().get_first_node_in_group("camera_selector")
	if is_instance_valid(camera_selector):
		mirror_button.visible = true
		mirror_button.cameraSelector = camera_selector
	else:
		mirror_button.visible = false
