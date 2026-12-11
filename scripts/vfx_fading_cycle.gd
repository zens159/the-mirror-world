extends Node2D

@onready var image: Sprite2D = $Image
var tween: Tween

func _ready() -> void:
	image.show()
	tween = image.create_tween()
	tween.tween_property(image, "modulate.a", 0, 1.0).set_trans(Tween.TRANS_BACK)
