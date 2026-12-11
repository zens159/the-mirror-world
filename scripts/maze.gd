extends Node2D
const FLOWER_SHADER := preload("res://scenes/maze/flower_reflection.gdshader")

@export var ending_scene: StringName = &"uid://jxv7gq6ulv53"
@export var reflection_color := Color(0.92, 0.82, 1.0)
@export var reflection_fade_in := 0.4
@export var reflection_hold := 3.0
@export var reflection_fade_out := 1.2

@onready var real_maze: TextureRect = $TextureRect
@onready var mirror_maze: TextureRect = $TextureRect2
@onready var timer_label: Label = $timer/Timer
@onready var camera_selector: Node = $CameraSelector
@onready var mirror_camera: Camera2D = $Camera2

var _escaped := {}
var _ending_started := false
var _reflections := {}
var _glow_time := {"real": -1.0, "mirror": -1.0}  # seconds into each world's glow, -1 = off
var _last_camera: Camera2D
var _watching_switches := false


func _ready() -> void:
	_reflections["real"] = _make_reflection(real_maze, mirror_maze.texture)
	_reflections["mirror"] = _make_reflection(mirror_maze, real_maze.texture)
	$exit.body_entered.connect(_on_exit_body_entered.bind("real"))
	$mirror_exit.body_entered.connect(_on_exit_body_entered.bind("mirror"))
	timer_label.time_up.connect(_start_ending)

	if SceneLoader.get("_is_loading_scene"):
		await SceneLoader.load_finished
	await get_tree().process_frame
	while DialogueBox.box.visible:
		await DialogueBox.dialogue_finished

	if DialogueBox.trigger_event("maze_flower_hint"):
		var finished: String = ""
		while finished != "maze_flower_hint":
			finished = await DialogueBox.event_finished
	_last_camera = get_viewport().get_camera_2d()
	_show_reflection(_world_of(_last_camera))
	_watching_switches = true


func _process(delta: float) -> void:
	var talking: bool = DialogueBox.box.visible
	for world in _glow_time:
		var t: float = _glow_time[world]
		if t < 0.0:
			continue
		if not talking:
			t += delta
		var strength := _glow_strength(t)
		if t >= reflection_fade_in + reflection_hold + reflection_fade_out:
			t = -1.0
			strength = 0.0
		_glow_time[world] = t
		_reflections[world].material.set_shader_parameter("strength", strength)

	if not _watching_switches or _ending_started:
		return
	var camera := get_viewport().get_camera_2d()
	if camera != _last_camera:
		_last_camera = camera
		_show_reflection(_world_of(camera))


func _world_of(camera: Camera2D) -> String:
	return "mirror" if camera == mirror_camera else "real"


func _make_reflection(over: TextureRect, other_world: Texture2D) -> TextureRect:
	var reflection := TextureRect.new()
	reflection.name = "FlowerReflection_" + over.name
	reflection.texture = other_world
	reflection.position = over.position
	reflection.size = over.size
	reflection.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	reflection.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var material := ShaderMaterial.new()
	material.shader = FLOWER_SHADER
	material.set_shader_parameter("glow_color", reflection_color)
	material.set_shader_parameter("strength", 0.0)
	reflection.material = material
	add_child(reflection)
	move_child(reflection, max(real_maze.get_index(), mirror_maze.get_index()) + 1)
	return reflection


func _show_reflection(world: String) -> void:
	var t: float = _glow_time[world]
	var current := _glow_strength(t) if t >= 0.0 else 0.0
	_glow_time[world] = current * reflection_fade_in


func _glow_strength(t: float) -> float:
	if t < reflection_fade_in:
		return t / reflection_fade_in
	if t < reflection_fade_in + reflection_hold:
		return 1.0
	return clampf(1.0 - (t - reflection_fade_in - reflection_hold) / reflection_fade_out, 0.0, 1.0)


func _on_exit_body_entered(body: Node2D, world: String) -> void:
	var character := get_node_or_null("Human" if world == "real" else "Vampire") as CharacterBody2D
	if _ending_started or body != character or _escaped.has(world):
		return
	_escaped[world] = true
	character.set_physics_process(false)
	character.velocity = Vector2.ZERO
	character.anim.stop()
	if _escaped.size() == 2:
		_start_ending()
		return
	camera_selector.switch_world()
	DialogueBox.trigger_event("maze_real_escaped" if world == "real" else "maze_mirror_escaped")


func _start_ending() -> void:
	if _ending_started:
		return
	_ending_started = true
	timer_label.stop_countdown()
	DialogueBox._event_after_scene_load = "level_5_ending"
	SceneLoader.load_scene(ending_scene)
