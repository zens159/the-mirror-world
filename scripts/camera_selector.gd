extends Node

@export var cameras: Array[Camera2D] = []
@export var players: Array[CharacterBody2D] = []
@onready var mirrorButton1: Button = $MirrorButton1
@onready var mirrorButton2: Button = $MirrorButton2
var cameraIndex = 0
var playerIndex = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("switch")):
		switchWorld()

func switchWorld():
	if(cameraIndex == cameras.size() - 1):
			cameraIndex = 0
	else:
		cameraIndex += 1
	cameras[cameraIndex].make_current()
	players[playerIndex].switchCurrent()
	if(playerIndex == players.size() - 1):
			playerIndex = 0
	else:
		playerIndex += 1
	players[playerIndex].switchCurrent()


func _on_mirror_button_1_button_down() -> void:
	switchWorld()
	
func _on_mirror_button_2_button_down() -> void:
	switchWorld()

func _on_mirror_1_my_button_pressed() -> void:
	switchWorld()

func _on_mirror_2_my_button_pressed() -> void:
	switchWorld()
