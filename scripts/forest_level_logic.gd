extends Node

@onready var top_trigger:Area2D = $"../TopTrigger"
@onready var bottom_trigger:Area2D = $"../BottomTrigger"
@onready var left_trigger:Area2D = $"../LeftTrigger"
@onready var right_trigger:Area2D = $"../RightTrigger"
@onready var human:CharacterBody2D = $"../Human"
@onready var label1:Label = $"../Label1"
@onready var label2:Label = $"../Label2"
@onready var label3:Label = $"../Label3"

# Called when the node enters the scene tree for the first time.
var directions: Array[String] = []
var topDiscovered = 0
var bottomDiscovered = 0
var leftDiscovered = 0
var rightDiscovered = 0
var topComplete = false
var bottomComplete = false
var leftComplete = false
var rightComplete = false
var topEnabled = true
var bottomEnabled = true
var leftEnabled = true
var rightEnabled = true
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func addDirection(direction: String) -> void:
	if directions.size() != 3:
		if direction == "left":
			leftComplete = false
		elif direction == "right":
			rightComplete = false
		elif direction == "bottom":
			bottomComplete = false
		elif direction == "top":
			topComplete = false
	if directions.is_empty():
		if direction == "top":
			topDiscovered = max(topDiscovered, 1)
		elif direction == "botttom":
			bottomDiscovered = max(bottomDiscovered, 1)
		elif direction == "left":
			leftDiscovered = max(leftDiscovered, 1)
		elif direction == "right":
			rightDiscovered = max(rightDiscovered, 1)
		directions.append(direction)
	elif directions.size() == 1:
		if directions[0] == "right" and direction == "right":
			rightDiscovered = max(rightDiscovered, 2)
			directions.append(direction)
		elif directions[0] == "top" and direction == "bottom":
			topDiscovered = max(topDiscovered, 2)
			directions.append(direction)
		elif directions[0] == "bottom" and direction == "left":
			bottomDiscovered = max(bottomDiscovered, 2)
			directions.append(direction)
		elif directions[0] == "left" and direction == "left":
			leftDiscovered = max(leftDiscovered, 2)
			directions.append(direction)
		else:
			directions = []
	elif directions.size() == 2:
		if directions[0] == "right" and directions[1] == "right" and direction == "left":
			rightDiscovered = max(rightDiscovered, 3)
			directions.append(direction)
			topEnabled = false
			bottomEnabled = false
			rightEnabled = false
		elif directions[0] == "top" and directions[1] == "bottom" and direction == "right":
			topDiscovered = max(topDiscovered, 3)
			directions.append(direction)
			topEnabled = false
			leftEnabled = false
			rightEnabled = false
		elif directions[0] == "bottom" and directions[1] == "left" and direction == "right":
			bottomDiscovered = max(bottomDiscovered, 3)
			directions.append(direction)
			leftEnabled = false
			bottomEnabled = false
			rightEnabled = false
		elif directions[0] == "left" and directions[1] == "left" and direction == "left":
			leftDiscovered = max(leftDiscovered, 3)
			directions.append(direction)
			topEnabled = false
			bottomEnabled = false
			leftEnabled = false
		else:
			directions = []
	elif directions.size() == 3:
		if directions[0] == "right" and directions[1] == "right" and directions[2] == "left" and direction == "left":
			rightComplete = true
		elif directions[0] == "top" and directions[1] == "bottom" and directions[2] == "right" and direction == "bottom":
			topComplete = true
		elif directions[0] == "bottom" and directions[1] == "left" and directions[2] == "right" and direction == "top":
			bottomComplete = true
		elif directions[0] == "left" and directions[1] == "left" and directions[2] == "left" and direction == "right":
			leftComplete = true
		directions = []
		topEnabled = true
		bottomEnabled = true
		leftEnabled = true
		rightEnabled = true
		if rightComplete and leftComplete and bottomComplete and topComplete:
			completeLevel()
	updateLabels()
	print(directions)
func _on_top_trigger_body_entered(body: Node2D) -> void:
	if body == human and topEnabled:
		addDirection("top")
		centerHuman()

func _on_bottom_trigger_body_entered(body: Node2D) -> void:
	if body == human and bottomEnabled:
		addDirection("bottom")
		centerHuman()
	
func _on_left_trigger_body_entered(body: Node2D) -> void:
	if body == human and leftEnabled:
		addDirection("left")
		centerHuman()

func _on_right_trigger_body_entered(body: Node2D) -> void:
	if body == human and rightEnabled:
		addDirection("right")
		centerHuman()
	
func centerHuman() -> void:
	human.position = self.position

func updateLabels() -> void:
	if directions.size() == 0:
		label1.text = ""
		label2.text = ""
		label3.text = ""
	elif directions.size() == 1:
		label1.text = directions[0]
		label2.text = ""
		label3.text = ""
	elif directions.size() == 2:
		label1.text = directions[0]
		label2.text = directions[1]
		label3.text = ""
	elif directions.size() == 3:
		label1.text = directions[0]
		label2.text = directions[1]
		label3.text = directions[2]

func completeLevel():
	print("Level Complete!")
