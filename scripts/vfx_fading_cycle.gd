extends Node2D

@onready var image: Sprite2D = $Image
@onready var delay_timer: Timer = $DelayTimer

@export var delay_min: float = 0.2
@export var delay_max: float = 0.5

var _tween: Tween
var _tween_finished: bool

func _ready() -> void:
	image.show()

func _process(delta: float) -> void:
	
	if delay_timer.is_stopped():
		
		# if the image is transparent
		if is_zero_approx(image.modulate.a):
			_fade_in()
		# elif the image is fully opaque
		else:
			_fade_out()


func _fade_in() -> void:
	# a tween that sets alpha to 1
	_tween = image.create_tween()
	_tween.tween_callback(start_delay)
	await _tween.tween_property(image, "modulate:a", 1, 1.0).set_trans(Tween.TRANS_BACK)
	_tween_finished = false

func _fade_out() -> void:
	# a tween that sets alpha to 0
	_tween = image.create_tween()
	_tween.tween_callback(start_delay)
	await _tween.tween_property(image, "modulate:a", 0, 1.0).set_trans(Tween.TRANS_BACK)
	_tween_finished = true
	
func start_delay() -> void:
	var random_delay = randf_range(delay_min, delay_max)
	delay_timer.start(random_delay)
