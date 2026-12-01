extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@onready var bat: CharacterBody2D = $"../Bat"

var current = false
var isBat = false

func _physics_process(delta: float) -> void:

	if (current or isBat) and Input.is_action_just_pressed("bat"):
		batAbility()

	if !current:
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
		followWithCamera(self)

func followWithCamera(body: Node2D) -> void:
	var cam := get_viewport().get_camera_2d()
	if cam != null and "target" in cam:
		cam.target = body
