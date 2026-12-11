extends CanvasLayer

signal cutscene_finished(cutscene: String)

@onready var cg:TextureRect = $CG


var _active_event: String = ""

var _opening_scene_done: bool = false
var _store_scene_done: bool = false
var _ending_dialogue_concluded = false

var _dialogue_event_that_just_ended: String = ""
var _current_dialogue_line: String = ""
var _is_cg_event_in_progress: bool = false

var is_flicker_happening: bool = false

#timers
@onready var _cgtimer: Timer = $CGTimer

#store
@export var suspense_hold: float = 2.0 #cg 0
@export var jumpscare_duration: float = 0.5 #cg 1 jumpscare
@export var shorter_reveal_hold: float = 1.5 #cg 2 

#ending
@export var normalscene_hold: float = 2.0 #cg 0
@export var flicker_duration: float = 1.0 #cg 1 looking up, glitch



var _opening_cg_list: Array = [
preload("res://images/cg/opening_scene_1.PNG"), 
preload("res://images/cg/opening_scene_2.PNG"), 
preload("res://images/cg/opening_scene_3.PNG"), 
preload("res://images/cg/opening_scene_4.PNG")]

var _store_cg_list: Array = [
preload("res://images/cg/store_scene_1.PNG"), 
preload("res://images/cg/store_scene_2.PNG"),
preload("res://images/cg/store_scene_3.PNG")]

var _ending_cg_list: Array = [
preload("res://images/cg/ending_scene_1.PNG"), 
preload("res://images/cg/ending_scene_2.PNG")]


func _ready() -> void:
	DialogueBox.event_finished.connect(_hide_cg)
	_hide_cg("beepbeepboopboopwearestartingthegame")


func _process(delta: float) -> void:
	var dialogue_event = DialogueBox.get_current_event()
	
	_current_dialogue_line = DialogueBox.get_current_text()
	
	# checking for conditions to start CGs
	if dialogue_event == "intro_start":
		_active_event = "opening"
		_opening_scene_play()
	elif _dialogue_event_that_just_ended == "level_4_arrival" and !_store_scene_done:
		_active_event = "store"
		_cornerstore_scene_play()
	elif dialogue_event == "level_5_ending" or _active_event == "ending":
		_active_event = "ending"
		_ending_scene_play()


func _hide_cg(finished_id: String) -> void:
	_dialogue_event_that_just_ended = finished_id
	if _dialogue_event_that_just_ended != "level_4_arrival" and _active_event != "ending":
		cg.visible = false
		_is_cg_event_in_progress = false
	if _dialogue_event_that_just_ended == "level_5_ending":
		_ending_dialogue_concluded = true


func _show_cg() -> void:
	cg.visible = true
	

func _opening_scene_play() -> void:
	cg.visible = true
	if (_current_dialogue_line == "I came home late from work one day..."):
		cg.texture = _opening_cg_list[0]
	elif (_current_dialogue_line == "All I wanted to do was climb into bed, but suddenly..."):
		cg.texture = _opening_cg_list[1]
	elif (_current_dialogue_line == "You: “Huh...?”"):
		cg.texture = _opening_cg_list[2]
	elif (_current_dialogue_line == "My reflection started talking to me!"):
		cg.texture = _opening_cg_list[3]


func _cornerstore_scene_play() -> void:
	_show_cg()
	if !_is_cg_event_in_progress and !_store_scene_done:
		print("triggered")
		cg.texture = _store_cg_list[0]
		_cgtimer.start(suspense_hold)
		_is_cg_event_in_progress = true
		
	elif _cgtimer.is_stopped():
		if cg.texture == _store_cg_list[0]:
			cg.texture = _store_cg_list[1]
			_cgtimer.start(jumpscare_duration)
		elif cg.texture == _store_cg_list[1]:
			cg.texture = _store_cg_list[2]
			_cgtimer.start(shorter_reveal_hold)
		elif cg.texture == _store_cg_list[2]:
			_hide_cg("endinggggthesecondoneee")
			_store_scene_done = true
			SceneLoader.load_scene("uid://cv58ucy4omg01")


func _ending_scene_play() -> void:
	_show_cg()
	if !_ending_dialogue_concluded:
		_is_cg_event_in_progress = true
		cg.texture = _ending_cg_list[0]
	else:
		if _cgtimer.is_stopped():
			if cg.texture == _ending_cg_list[0]:
				cg.texture = _ending_cg_list[1]
				_cgtimer.start(flicker_duration)
				is_flicker_happening = true
				
			else:
				cg.texture = _ending_cg_list[0]
				_cgtimer.start(normalscene_hold)
				is_flicker_happening = false
		#else:
		# add glitch part here if I have time


func get_is_cg_in_progress() -> bool:
	return _is_cg_event_in_progress
