extends Area2D
const INTERACT_PROMPT := preload("res://scenes/ui/interact_prompt.tscn")

@export var clue: Texture2D
@export var first_read_event := "level_3_note_read"
@export var empty_event := "level_3_empty_note"

static var _read_a_clue := false

@onready var sparkle: Sprite2D = $Sparkle
@onready var note_layer: CanvasLayer = $NoteLayer
@onready var note_picture: TextureRect = $NoteLayer/Picture

var _player_bodies: Array[CharacterBody2D] = []
var _prompt: Control
var _reader: CharacterBody2D
var _time := 0.0


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	_prompt = INTERACT_PROMPT.instantiate()
	add_child(_prompt)
	_prompt.position = Vector2(-46, -100)
	note_layer.hide()


func _process(delta: float) -> void:
	_time += delta
	sparkle.modulate.a = 0.7 + 0.3 * sin(_time * 4.0)
	if note_layer.visible and is_instance_valid(_reader) and _reader.has_method("lock_movement"):
		_reader.lock_movement()


func _input(event: InputEvent) -> void:
	if not note_layer.visible or DialogueBox.box.visible:
		return
	var close: bool = event.is_action_pressed("interact") or event.is_action_pressed("ui_cancel") \
		or (event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE) \
		or (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT)
	if close:
		get_viewport().set_input_as_handled()
		_close_note()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact") or (event is InputEventKey and event.echo):
		return
	if note_layer.visible or DialogueBox.box.visible or not is_visible_in_tree():
		return
	var reader := _active_reader()
	if reader == null:
		return
	get_viewport().set_input_as_handled()
	if clue == null:
		DialogueBox.trigger_event(empty_event)
		return
	_reader = reader
	note_picture.texture = clue
	note_layer.show()
	_prompt.hide()
	if not _read_a_clue:
		_read_a_clue = true
		DialogueBox.trigger_event(first_read_event)


func _close_note() -> void:
	note_layer.hide()
	if is_instance_valid(_reader) and _reader.has_method("free_movement"):
		_reader.free_movement()
	_reader = null
	if _active_reader() != null:
		_prompt.show()


func _active_reader() -> CharacterBody2D:
	for body in _player_bodies:
		if is_instance_valid(body) and (not "current" in body or body.current):
			return body
	return null


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not _player_bodies.has(body):
		_player_bodies.append(body)
		if not note_layer.visible:
			_prompt.show()


func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		_player_bodies.erase(body)
		if _player_bodies.is_empty():
			_prompt.hide()
