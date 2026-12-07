extends CanvasLayer

@onready var cg:TextureRect = $CG


var _active_event: String = ""
var _dialogue_event_that_just_ended: String = ""
var _current_dialogue_line: String = ""
var _is_cg_event_in_progress: bool = false

var _opening_cg_list: Array = [
"res://images/cg/opening_scene_1.PNG", 
"res://images/cg/opening_scene_2.PNG", 
"res://images/cg/opening_scene_3.PNG", 
"res://images/cg/opening_scene_4.PNG"]

var _store_cg_list: Array = [
"res://images/cg/store_scene_1.PNG", 
"res://images/cg/store_scene_2.PNG"]

var _ending_cg_list: Array = [
"res://images/cg/ending_scene_1.PNG", 
"res://images/cg/ending_scene_2.PNG"]

func _ready() -> void:
	DialogueBox.event_finished.connect(_hide_cg)
	_hide_cg("beepbeepboopboopwearestartingthegame")

func _process(delta: float) -> void:
	var dialogue_event = DialogueBox.get_current_event()
	# check to see if there is currently an event happening and if it pertains to CGs
	# run function for current event
	if dialogue_event == "intro_start":
		_active_event = "opening"
		_opening_scene_play()
	elif _dialogue_event_that_just_ended == "level_4_arrival":
		_active_event = "store"
		_cornerstore_scene_play()
	elif dialogue_event == "level_5_ending":
		_active_event = "ending"
		_ending_scene_play()


func _hide_cg(finished_id: String) -> void:
	_dialogue_event_that_just_ended = finished_id
	if _dialogue_event_that_just_ended != "level_4_arrival" and _active_event != "ending":
		cg.visible = false
		_is_cg_event_in_progress = false


func _show_cg() -> void:
	cg.visible = true
	_is_cg_event_in_progress = true


func _opening_scene_play() -> void:
	_is_cg_event_in_progress = true
	if (_current_dialogue_line == "I came home late from work one day…"):
		cg.Texture = _opening_cg_list[0]
	elif (_current_dialogue_line == "All I wanted to do was climb into bed, but suddenly"):
		cg.Texture = _opening_cg_list[1]
	elif (_current_dialogue_line == "Y: “Huh…?”"):
		cg.Texture = _opening_cg_list[2]
	elif (_current_dialogue_line == "My reflection started talking to me"):
		cg.Texture = _opening_cg_list[3]


func _cornerstore_scene_play() -> void:
	_show_cg()
	if _is_cg_event_in_progress == false && _active_event == "opening":
		cg.texture = _store_cg_list[0]
		_is_cg_event_in_progress = true
	else:
	#	if timer.finishedddd
		#	if cg.texture == _store_cg_list[0]
		#		cg.texture_store_cg_list[1]
		#	else cg.texture == _store_cg_list[1]
		#		cg.texture_store_cg_list[2]
	#start timer here
		pass


func _ending_scene_play() -> void:
	_show_cg()
	_is_cg_event_in_progress = true
	cg.texture = _ending_cg_list[0]
	#add timer to randomly flicker between them
	_hide_cg("thegameisendinggggg")

func get_is_cg_in_progress() -> bool:
	return _is_cg_event_in_progress
