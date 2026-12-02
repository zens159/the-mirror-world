extends CharacterBody2D
@onready var currentLevel = $".."
var current = true
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if(current):
		velocity = direction * 400
		move_and_slide()


func _on_rigid_body_2d_body_entered(body: Node) -> void:
	if body == self:
		grantKey()

func grantKey() -> void:
	currentLevel.completeLevel()

func switchCurrent():
	if current:
		current = false
		#set_deferred("disabled", true)
	else:
		current = true
		#set_deferred("disabled", false)
