extends Node

@export var humanCamera: Camera2D
@export var vampireCamera: Camera2D
@export var players: Array[CharacterBody2D] = []
@onready var mirrorButton1: Button = $MirrorButton1
@onready var mirrorButton2: Button = $MirrorButton2
var cameraIndex = 0
var playerIndex = 0

func _ready() -> void:
	humanCamera.make_current()



func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("switch")):
		switchWorld()

func switchWorld():
	if(cameraIndex == 1):
		cameraIndex = 0
		humanCamera.make_current()
	else:
		cameraIndex = 1
		vampireCamera.make_current()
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

func changeHumanCamera(camera:Camera2D) -> void:
	humanCamera = camera
	humanCamera.make_current()
