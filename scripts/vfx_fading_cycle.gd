class_name vfxFadingCycle
extends Node2D

@export var delay_min: float = 0.2
@export var delay_max: float = 0.5
@export var given_texture: Texture2D

@onready var image: Sprite2D = $Image

var _tween: Tween
var _tween_finished: bool


func _ready() -> void:
	image.texture = given_texture
	image.show()
	_fading_in_and_out()


func _fading_in_and_out() -> void:
	var random_delay = randf_range(delay_min, delay_max)
	
	# creates a tween that loops infinitely
	_tween = image.create_tween()
	_tween.set_loops()
	# first part of tween causes the image to fade (or alpha approx. 0)
	# second part of tween causes the image to fade (or alpha 1)
	# the set delay is part of a CallbackTweener which is a method of tween_property
	# this eliminates the need for a timer
	_tween.tween_property(image, "modulate:a", 0, 1.0).set_trans(Tween.TRANS_BACK).set_delay(random_delay)
	_tween.tween_property(image, "modulate:a", 1, 1.0).set_trans(Tween.TRANS_BACK).set_delay(random_delay)
