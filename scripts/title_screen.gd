extends Control

# change this later
const GAME_SCENE := "res://scenes/house/hallway.tscn"

@onready var play_button: Button = %PlayButton
@onready var quit_button: Button = %QuitButton


func _ready() -> void:
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	play_button.grab_focus()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_on_quit_pressed()


func _on_play_pressed() -> void:
	var result := get_tree().change_scene_to_file(GAME_SCENE)
	if result != OK:
		push_error("Could not open game scene: %s" % GAME_SCENE)


func _on_quit_pressed() -> void:
	get_tree().quit()
