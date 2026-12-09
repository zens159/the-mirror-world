extends CanvasLayer

signal dialogue_started
signal dialogue_finished
signal page_changed(index: int, text: String)
signal event_started(event_id: String)
signal event_finished(event_id: String)
signal hook_requested(hook_id: String, event_id: String)

@export var pages: PackedStringArray = []
@export var dialogue_files := PackedStringArray([
	"res://dialogue/level_1.json",
	"res://dialogue/level_2.json",
	"res://dialogue/level_3.json",
	"res://dialogue/level_4.json",
	"res://dialogue/level_5.json",
])

const SPEAKERS := {
	"You": "real",
	"Y": "real",
	"Mirror You": "vamp",
	"M": "vamp",
	"Reflection in mirror": "vamp",
}

const PORTRAITS := {
	"real": {
		"normal": preload("res://images/dialogue_sprite/real_normal.png"),
		"surprised": preload("res://images/dialogue_sprite/real_surprised.png"),
		"sus": preload("res://images/dialogue_sprite/real_sus.png"),
	},
	"vamp": {
		"normal": preload("res://images/dialogue_sprite/vamp_normal.png"),
		"angry": preload("res://images/dialogue_sprite/vamp_angry.png"),
		"concentrated": preload("res://images/dialogue_sprite/vamp_concentrated.png"),
		"surprise": preload("res://images/dialogue_sprite/vamp_surprise.png"),
	},
}

@onready var box: Control = $Box
@onready var dialogue_text: Label = $Box/Panel/Margin/DialogueText
@onready var portrait: TextureRect = $Box/Portrait

var _speaker_regex := RegEx.create_from_string("^\\s*(?<name>[^:\\[\\]“”\"]+?)\\s*(?:\\[(?<face>\\w+)\\])?\\s*:")

var _current_page := 0
var _events: Dictionary = {}
var _seen_events: Dictionary = {}
var _queued_events: Array[String] = []
var _active_event_id := ""
var _opened_frame := -1
var _event_after_scene_load := ""

var looking_for_scissors := false

func _ready() -> void:
	hook_requested.connect(_on_hook_requested)
	SceneLoader.load_finished.connect(_on_scene_load_finished)
	_load_dialogue_files()
	if pages.is_empty():
		box.hide()
	else:
		_display_pages(pages)


func show_dialogue(new_pages: PackedStringArray) -> void:
	_active_event_id = ""
	_display_pages(new_pages)


func trigger_event(event_id: String) -> bool:
	if not _events.has(event_id):
		push_warning("Unknown dialogue event: %s" % event_id)
		return false
	if _active_event_id == event_id or _queued_events.has(event_id):
		return false
	if _events[event_id].get("once", true) and _seen_events.has(event_id):
		return false

	if box.visible or not _active_event_id.is_empty() or not _queued_events.is_empty():
		_queued_events.append(event_id)
	else:
		_start_event(event_id)
		dialogue_started.emit()
	return true


func _display_pages(new_pages: PackedStringArray) -> void:
	pages = new_pages
	_current_page = 0
	if pages.is_empty():
		box.hide()
		return

	box.show()
	_opened_frame = Engine.get_process_frames()
	_show_current_page()


func advance() -> void:
	if not box.visible:
		return

	_current_page += 1
	if _current_page >= pages.size():
		box.hide()
		var finished_id := _active_event_id
		_active_event_id = ""
		dialogue_finished.emit()
		if not finished_id.is_empty():
			_finish_event(finished_id)
		_play_next_event()
	else:
		_show_current_page()


func _input(event: InputEvent) -> void:
	if not box.visible or Engine.get_process_frames() == _opened_frame:
		return

	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE:
		advance()
		get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		advance()
		get_viewport().set_input_as_handled()


func _process(_delta: float) -> void:
	portrait.visible = portrait.texture != null and not _is_cg_showing()


func _show_current_page() -> void:
	var page := pages[_current_page]
	portrait.texture = null
	var speaker := _speaker_regex.search(page)
	if speaker != null and SPEAKERS.has(speaker.get_string("name")):
		var faces: Dictionary = PORTRAITS[SPEAKERS[speaker.get_string("name")]]
		var face := speaker.get_string("face")
		if face.is_empty():
			portrait.texture = faces["normal"]
		else:
			if not faces.has(face):
				push_warning("No \"%s\" portrait for %s. Options: %s" % [face, speaker.get_string("name"), ", ".join(faces.keys())])
			portrait.texture = faces.get(face, faces["normal"])
			page = speaker.get_string("name") + ":" + page.substr(speaker.get_end())
	portrait.visible = portrait.texture != null and not _is_cg_showing()
	dialogue_text.text = page
	page_changed.emit(_current_page, dialogue_text.text)


func _is_cg_showing() -> bool:
	var cg_manager := get_node_or_null("/root/CgManager")
	var cg: Variant = cg_manager.get("cg") if cg_manager != null else null
	return cg is CanvasItem and cg.visible


func _load_dialogue_files() -> void:
	for path in dialogue_files:
		var json_resource := ResourceLoader.load(path) as JSON
		if json_resource == null:
			push_error("Could not load dialogue file: %s" % path)
			continue
		var parsed: Variant = json_resource.data
		if typeof(parsed) != TYPE_DICTIONARY or typeof(parsed.get("events")) != TYPE_DICTIONARY:
			push_error("Dialogue file needs an events object: %s" % path)
			continue
		for event_id in parsed["events"]:
			var entry: Variant = parsed["events"][event_id]
			if _events.has(event_id) or typeof(entry) != TYPE_DICTIONARY or not entry.has("pages") or typeof(entry["pages"]) != TYPE_ARRAY:
				push_error("Duplicate or invalid dialogue event %s in %s" % [event_id, path])
				continue
			if typeof(entry.get("once", true)) != TYPE_BOOL or typeof(entry.get("on_start", "")) != TYPE_STRING or typeof(entry.get("on_finish", "")) != TYPE_STRING:
				push_error("Invalid dialogue settings for %s in %s" % [event_id, path])
				continue
			var valid_pages := true
			for page in entry["pages"]:
				if typeof(page) != TYPE_STRING:
					valid_pages = false
					break
			if not valid_pages:
				push_error("Dialogue pages for %s in %s must be text" % [event_id, path])
				continue
			_events[event_id] = entry


func _start_event(event_id: String) -> void:
	var entry: Dictionary = _events[event_id]
	var event_pages := PackedStringArray()
	for page in entry.get("pages", []):
		event_pages.append(page)

	_active_event_id = event_id
	if entry.get("once", true):
		_seen_events[event_id] = true
	_display_pages(event_pages)
	event_started.emit(event_id)
	_emit_hook(entry.get("on_start", ""), event_id)
	if event_pages.is_empty():
		_active_event_id = ""
		_finish_event(event_id)
		_play_next_event()


func _finish_event(event_id: String) -> void:
	event_finished.emit(event_id)
	_emit_hook(_events[event_id].get("on_finish", ""), event_id)


func _emit_hook(hook_id: String, event_id: String) -> void:
	if not hook_id.is_empty():
		hook_requested.emit(hook_id, event_id)


func _on_hook_requested(hook_id: String, _event_id: String) -> void:
	if hook_id == "cut_hair_and_fade_to_black":
		_event_after_scene_load = "intro_after_scissors_cutscene"
		SceneLoader.load_scene("res://scenes/forest/forest_box.tscn")
	
	if hook_id == "scissor_quest":
		looking_for_scissors = true
	
	


func _on_scene_load_finished() -> void:
	if _event_after_scene_load.is_empty():
		return
	var event_id := _event_after_scene_load
	_event_after_scene_load = ""
	call_deferred("trigger_event", event_id)


func _play_next_event() -> void:
	if box.visible or not _active_event_id.is_empty() or _queued_events.is_empty():
		return
	_start_event(_queued_events.pop_front())

func get_current_event() -> String:
	return _active_event_id

func get_current_text() -> String:
	return dialogue_text.text
