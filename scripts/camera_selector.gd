extends Node2D

@export var cameras: Array[Camera2D] = []
@export var players: Array[CharacterBody2D] = []

var camera_index := 0


func _ready() -> void:
	if not cameras.is_empty() and is_instance_valid(cameras[0]):
		cameras[0].make_current()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("switch"):
		switch_world()


func switch_world() -> void:
	if cameras.is_empty() or players.is_empty():
		return

	camera_index = (camera_index + 1) % cameras.size()
	var camera := cameras[camera_index]
	if is_instance_valid(camera):
		camera.make_current()

	for player in players:
		if is_instance_valid(player):
			player.call("switchCurrent")


func _on_mirror_button_1_button_down() -> void:
	switch_world()


func _on_mirror_button_2_button_down() -> void:
	switch_world()


func _on_mirror_1_my_button_pressed() -> void:
	switch_world()


func _on_mirror_2_my_button_pressed() -> void:
	switch_world()


func change_human_camera(camera: Camera2D) -> void:
	if cameras.is_empty():
		cameras.append(camera)
	else:
		cameras[0] = camera
	camera_index = 0
	camera.make_current()


func changeHumanCamera(camera: Camera2D) -> void:
	change_human_camera(camera)
