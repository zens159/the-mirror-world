extends CharacterBody2D

var current = false
var isBat = false

@onready var bat: CharacterBody2D = $"../Bat"
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if(current):
		velocity = -direction * 400
		move_and_slide()
	if Input.is_action_just_pressed("bat"):
		batAbility()

func batAbility():
	if !isBat:
		bat.process_mode = Node.PROCESS_MODE_INHERIT
		visible = false
		bat.visible = true
		isBat = true
		current = false
		bat.current = true
		bat.global_position = global_position
	else:
		bat.process_mode = Node.PROCESS_MODE_DISABLED
		visible = true
		bat.visible = false
		isBat = false
		current = true
		bat.current = false
		global_position = bat.global_position
