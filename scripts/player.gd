class_name Player
extends CharacterBody2D
@onready var anim = $AnimatedSprite2D

@onready var audio_player = $AudioStreamPlayer2D

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * 400
	move_and_slide()

	#Animation logic
	if direction == Vector2.ZERO:
		anim.stop()
	elif abs(direction.x) > abs(direction.y):
		if direction.x < 0:
			anim.play("walk_left")
		elif direction.x > 0:
			anim.play("walk_right")
	else:
		if direction.y < 0:
			anim.play("walk_up")
		else:
			anim.play("walk_down")
