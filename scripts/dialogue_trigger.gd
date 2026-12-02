extends Area2D

@export var event_id: String = "bathroom_mirror_hint"   # which JSON event this object triggers
@export var dialogue_box: CanvasLayer


func _ready() -> void:
	input_event.connect(_on_input_event)


func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	var mouse := event as InputEventMouseButton
	if mouse != null and mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT and _is_someone_inside():
		# Example text 
		dialogue_box.show_dialogue(PackedStringArray(["Example text: the mirror trigger works! (%s)" % event_id]))


func _is_someone_inside() -> bool:
	for body in get_overlapping_bodies():
		if body is CharacterBody2D:
			return true
	return false
