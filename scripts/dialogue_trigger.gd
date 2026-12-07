extends Area2D

const INTERACT_PROMPT = preload("res://scenes/ui/interact_prompt.tscn")
@export var event_id: String = "bathroom_mirror_hint"

var _player_bodies: Array[CharacterBody2D] = []
var _prompt: Control

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	_prompt = INTERACT_PROMPT.instantiate()
	add_child(_prompt)
	var collision_shape := find_child("CollisionShape2D", true, false) as CollisionShape2D
	if collision_shape != null:
		_prompt.position = collision_shape.position + Vector2(-46, -64)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	if event is InputEventKey and event.echo:
		return
	if _player_bodies.is_empty():
		return

	get_viewport().set_input_as_handled()
	var dialogue_box := get_node_or_null("/root/DialogueBox")
	if dialogue_box != null:
		dialogue_box.call("trigger_event", event_id)


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not _player_bodies.has(body):
		if event_id == "scissors_collected" and !DialogueBox.looking_for_scissors: return
		_player_bodies.append(body)
		_prompt.show()


func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		_player_bodies.erase(body)
		if _player_bodies.is_empty():
			_prompt.hide()
