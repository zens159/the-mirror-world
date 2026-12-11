extends Node

@export var upArrowBlack: Texture
@export var downArrowBlack: Texture
@export var leftArrowBlack: Texture
@export var rightArrowBlack: Texture
@export var upArrowWhite: Texture
@export var downArrowWhite: Texture
@export var leftArrowWhite: Texture
@export var rightArrowWhite: Texture
@onready var arrow1: TextureRect = $"../Arrow1"
@onready var arrow2: TextureRect = $"../Arrow2"
@onready var arrow3: TextureRect = $"../Arrow3"
@onready var leftArrow1: TextureRect = $"../LeftArrow1"
@onready var leftArrow2: TextureRect = $"../LeftArrow2"
@onready var leftArrow3: TextureRect = $"../LeftArrow3"
@onready var topArrow1: TextureRect = $"../TopArrow1"
@onready var topArrow2: TextureRect = $"../TopArrow2"
@onready var topArrow3: TextureRect = $"../TopArrow3"
@onready var rightArrow1: TextureRect = $"../RightArrow1"
@onready var rightArrow2: TextureRect = $"../RightArrow2"
@onready var rightArrow3: TextureRect = $"../RightArrow3"
@onready var bottomArrow1: TextureRect = $"../BottomArrow1"
@onready var bottomArrow2: TextureRect = $"../BottomArrow2"
@onready var bottomArrow3: TextureRect = $"../BottomArrow3"
@onready var top_trigger:Area2D = $"../TopTrigger"
@onready var bottom_trigger:Area2D = $"../BottomTrigger"
@onready var left_trigger:Area2D = $"../LeftTrigger"
@onready var right_trigger:Area2D = $"../RightTrigger"
@onready var human:CharacterBody2D = $"../Human"
# Shown over the forest when you reach the end of a path. Edit their collisions in scenes/lost_forest/path_end_*.tscn.
@onready var path_ends := {
	"top": $"../TopPathEnd",
	"bottom": $"../BottomPathEnd",
	"left": $"../LeftPathEnd",
	"right": $"../RightPathEnd",
}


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
	show_path_end("")


# Shows one path end ("top", "bottom", "left", "right") or none (""). Hidden ones are
# disabled, so their collisions and clue notes are off.
func show_path_end(which: String) -> void:
	for key in path_ends:
		var path_end: Node2D = path_ends[key]
		path_end.visible = key == which
		path_end.process_mode = Node.PROCESS_MODE_INHERIT if key == which else Node.PROCESS_MODE_DISABLED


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
			show_path_end("right")
		elif directions[0] == "top" and directions[1] == "bottom" and direction == "right":
			topDiscovered = max(topDiscovered, 3)
			directions.append(direction)
			topEnabled = false
			leftEnabled = false
			rightEnabled = false
			show_path_end("top")
		elif directions[0] == "bottom" and directions[1] == "left" and direction == "right":
			bottomDiscovered = max(bottomDiscovered, 3)
			directions.append(direction)
			leftEnabled = false
			bottomEnabled = false
			rightEnabled = false
			show_path_end("bottom")
		elif directions[0] == "left" and directions[1] == "left" and direction == "left":
			leftDiscovered = max(leftDiscovered, 3)
			directions.append(direction)
			topEnabled = false
			bottomEnabled = false
			leftEnabled = false
			show_path_end("left")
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
		show_path_end("")
		if rightComplete and leftComplete and bottomComplete and topComplete:
			completeLevel()
	updateLabels()
	print(topDiscovered)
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
		arrow1.texture = null
		arrow2.texture = null
		arrow3.texture = null
	elif directions.size() == 1:
		arrow1.texture = convertToImageBlack(directions[0])
		arrow2.texture = null
		arrow3.texture = null
	elif directions.size() == 2:
		arrow1.texture = convertToImageBlack(directions[0])
		arrow2.texture = convertToImageBlack(directions[1])
		arrow3.texture = null
	elif directions.size() == 3:
		arrow1.texture = null
		arrow2.texture = null
		arrow3.texture = null
	if leftDiscovered == 3:
		if leftComplete:
			leftArrow1.texture = leftArrowWhite
			leftArrow2.texture = leftArrowWhite
			leftArrow3.texture = leftArrowWhite
		else:
			leftArrow1.texture = leftArrowBlack
			leftArrow2.texture = leftArrowBlack
			leftArrow3.texture = leftArrowBlack
	else:
		leftArrow1.texture = null
		leftArrow2.texture = null
		leftArrow3.texture = null
	if topDiscovered == 3:
		if topComplete:
			topArrow1.texture = upArrowWhite
			topArrow2.texture = downArrowWhite
			topArrow3.texture = rightArrowWhite
		else:
			topArrow1.texture = upArrowBlack
			topArrow2.texture = downArrowBlack
			topArrow3.texture = rightArrowBlack
	else:
		topArrow1.texture = null
		topArrow2.texture = null
		topArrow3.texture = null
	if rightDiscovered == 3:
		if rightComplete:
			rightArrow1.texture = rightArrowWhite
			rightArrow2.texture = rightArrowWhite
			rightArrow3.texture = leftArrowWhite
		else:
			rightArrow1.texture = rightArrowBlack
			rightArrow2.texture = rightArrowBlack
			rightArrow3.texture = leftArrowBlack
	else:
		rightArrow1.texture = null
		rightArrow2.texture = null
		rightArrow3.texture = null
	if bottomDiscovered == 3:
		if bottomComplete:
			bottomArrow1.texture = downArrowWhite
			bottomArrow2.texture = leftArrowWhite
			bottomArrow3.texture = rightArrowWhite
		else:
			bottomArrow1.texture = downArrowBlack
			bottomArrow2.texture = leftArrowBlack
			bottomArrow3.texture = rightArrowBlack
	else:
		bottomArrow1.texture = null
		bottomArrow2.texture = null
		bottomArrow3.texture = null

func convertToImageBlack(s:String) -> Texture:
	if s == "left":
		return leftArrowBlack
	elif s == "right":
		return rightArrowBlack
	elif s == "top":
		return upArrowBlack
	elif s == "bottom":
		return downArrowBlack
	return null

func convertToImageWhite(s:String) -> Texture:
	if s == "left":
		return leftArrowWhite
	elif s == "right":
		return rightArrowWhite
	elif s == "top":
		return upArrowWhite
	elif s == "bottom":
		return downArrowWhite
	return null
func completeLevel():
	print("Level Complete!")
	DialogueBox._event_after_scene_load = "level_4_arrival"
	SceneLoader.load_scene("res://scenes/cornerstore/cornerstore.tscn")
