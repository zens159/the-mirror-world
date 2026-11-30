extends CharacterBody2D
@onready var anim = $AnimatedSprite2D

var current = false
func _ready() -> void:
	anim.animation = "bat_down"
	anim.frame = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if(current):
		velocity = -direction * 400
		move_and_slide()
	if direction == Vector2.ZERO:
		anim.frame = 0
		anim.pause()
	elif abs(direction.x) > abs(direction.y):
		if direction.x < 0:
			anim.play("bat_right")
		else:
			anim.play("bat_left")
	else:
		if direction.y < 0:
			anim.play("bat_down")
		else:
			anim.play("bat_up")
