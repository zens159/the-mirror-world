extends Player
@onready var currentLevel = $".."
@onready var key_sprite = $KeySprite

#@onready var anim = $AnimatedSprite2D

var current = true
var can_move = true

func _ready() -> void:
	if has_node("KeySprite"):
		key_sprite.visible = false
	DialogueBox.dialogue_started.connect(lock_movement)
	DialogueBox.dialogue_finished.connect(free_movement)

func _physics_process(delta: float) -> void:
	
	var direction = Vector2.ZERO
	
	if can_move:
		if current and !(CgManager.get_is_cg_in_progress()):
			direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
			velocity = direction * 400
			move_and_slide()
			if direction == Vector2.ZERO:
				anim.stop()
			elif abs(direction.x) > abs(direction.y):
				if direction.x < 0:
					anim.play("walk_left")
				else:
					anim.play("walk_right")
			else:
				if direction.y < 0:
					anim.play("walk_up")
				else:
					anim.play("walk_down")
	else:
		anim.stop()

func _on_rigid_body_2d_body_entered(body: Node) -> void:
	if body == self:
		grantKey()

func grantKey() -> void:
	currentLevel.key = true
	key_sprite.visible = true
	print("Key Obtained!")

func switchCurrent():
	if current:
		current = false
		#set_deferred("disabled", true)
	else:
		current = true
		#set_deferred("disabled", false)
	# Animation logic
	

func _on_animated_sprite_2d_frame_changed() -> void:
	if velocity != Vector2(0,0) and anim.frame%2 != 0:
		audio_player.play()

func lock_movement() -> void:
	print("hi")
	can_move = false

func free_movement() -> void:
	print("bye")
	can_move = true
