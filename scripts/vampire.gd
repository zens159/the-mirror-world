extends Player
@onready var bat: CharacterBody2D = get_node_or_null("../Bat")

var current = false
var isBat = false
var can_move = true

func _ready() -> void:
	DialogueBox.dialogue_started.connect(lock_movement)
	DialogueBox.dialogue_finished.connect(free_movement)
	if bat != null:
		bat.add_collision_exception_with(self)

func _physics_process(delta: float) -> void:
	var busy: bool = not can_move or CgManager.get_is_cg_in_progress()

	if bat != null and not busy and (current or isBat) and Input.is_action_just_pressed("bat"):
		batAbility()

	if !current:
		return

	if busy:
		anim.stop()
		return

	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = -direction * 400
	move_and_slide()

	# Animation logic
	if direction == Vector2.ZERO:
		anim.stop()
	elif abs(direction.x) > abs(direction.y):
		if direction.x < 0:
			anim.play("walk_right")
		else:
			anim.play("walk_left")
	else:
		if direction.y < 0:
			anim.play("walk_down")
		else:
			anim.play("walk_up")


func batAbility():
	if !isBat:
		bat.process_mode = Node.PROCESS_MODE_INHERIT
		visible = false
		bat.visible = true
		isBat = true
		current = false
		bat.current = true
		bat.global_position = global_position
		followWithCamera(bat)
	else:
		bat.process_mode = Node.PROCESS_MODE_DISABLED
		visible = true
		bat.visible = false
		isBat = false
		current = true
		bat.current = false
		global_position = bat.global_position

func switchCurrent():
	if bat != null and bat.current:
		batAbility()
		#set_deferred("disabled", true)
		#bat.set_deferred("disabled", true)
	if current:
		current = false
	else:
		current = true
		#if isBat:
			#bat.current = true
			#bat.set_deferred("disabled", false)
		#else:
			#current = true
			#set_deferred("disabled", false)
		#set_deferred("disabled", false)
		followWithCamera(self)

func followWithCamera(body: Node2D) -> void:
	var cam := get_viewport().get_camera_2d()
	if cam != null and "target" in cam:
		cam.target = body


func _on_animated_sprite_2d_frame_changed() -> void:
	if velocity != Vector2(0,0) and anim.frame%2 != 0:
		audio_player.play()

func lock_movement() -> void:
	can_move = false

func free_movement() -> void:
	can_move = true
