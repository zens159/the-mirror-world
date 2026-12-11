extends Node

signal progress_changed(progress)
signal load_finished

var loading_screen: PackedScene = preload("uid://dvhqpq7p30mvt")
var loaded_resource: PackedScene
var scene_path: String
var progress: Array = []
var use_sub_threads: bool = true
var _persistent_player: CharacterBody2D
var _is_loading_scene := false
var _arrive_in_mirror_world := false

func _ready() -> void:
	set_process(false)

func load_scene(_scene_path: String, in_mirror_world := false) -> void:
	if _is_loading_scene:
		return
	_is_loading_scene = true
	scene_path = _scene_path
	_arrive_in_mirror_world = in_mirror_world
	
	# Start loading screen
	var new_load_screen = loading_screen.instantiate()
	add_child(new_load_screen)
	
	progress_changed.connect(new_load_screen._on_progress_changed)
	load_finished.connect(new_load_screen._on_load_finished)
	
	await new_load_screen.loading_screen_ready
	
	start_load()

func start_load() -> void:
	var state = ResourceLoader.load_threaded_request(scene_path, "", use_sub_threads)
	if state == OK:
		set_process(true)

func _process(_delta: float) -> void:
	# Keep track of loading progress
	var load_status = ResourceLoader.load_threaded_get_status(scene_path, progress)
	progress_changed.emit(progress[0])
	
	match load_status:
		# If something went wrong with loading the resource
		ResourceLoader.THREAD_LOAD_INVALID_RESOURCE, ResourceLoader.THREAD_LOAD_FAILED:
			set_process(false)
			_is_loading_scene = false
		# Otherwise, set our loaded resource to the scene path that was loaded by resourceloader
		ResourceLoader.THREAD_LOAD_LOADED:
			set_process(false)
			loaded_resource = ResourceLoader.load_threaded_get(scene_path)

			# reparent the player to the new scene if it exists, and set its position to the spawn marker
			var current_scene := get_tree().current_scene
			if _persistent_player == null and current_scene != null:
				_persistent_player = current_scene.find_child("Human", true, false) as CharacterBody2D

			if _persistent_player != null:
				_persistent_player.set_physics_process(false)
				_persistent_player.reparent(self, true)

			var change_error := get_tree().change_scene_to_packed(loaded_resource)
			if change_error != OK:
				push_error("Could not open scene: %s" % scene_path)
				if _persistent_player != null and current_scene != null:
					_persistent_player.reparent(current_scene, true)
					_persistent_player.set_physics_process(true)
				_is_loading_scene = false
				return

			await get_tree().process_frame
			var new_scene := get_tree().current_scene
			if _persistent_player != null and new_scene != null:
				var spawn_marker := new_scene.find_child("Human", true, false) as CharacterBody2D
				if spawn_marker != null:
					_replace_spawn_marker(spawn_marker, new_scene)
				else:
					_persistent_player.hide()
					_persistent_player.process_mode = Node.PROCESS_MODE_DISABLED

			if _arrive_in_mirror_world and new_scene != null:
				var camera_selector := new_scene.find_child("CameraSelector", true, false)
				if camera_selector != null and camera_selector.get("cameras").size() >= 2:
					camera_selector.switch_world()
			_arrive_in_mirror_world = false

			load_finished.emit()
			_is_loading_scene = false

func _replace_spawn_marker(spawn_marker: CharacterBody2D, new_scene: Node) -> void:
	var player := _persistent_player

	for node in [new_scene] + new_scene.find_children("*", "", true, false):
		if node.get_script() == null:
			continue
		for property in node.get_property_list():
			if not property.usage & PROPERTY_USAGE_SCRIPT_VARIABLE:
				continue
			var value = node.get(property.name)
			if is_same(value, spawn_marker):
				node.set(property.name, player)
			elif value is Array:
				for index in value.size():
					if is_same(value[index], spawn_marker):
						value[index] = player

	for connection in spawn_marker.get_incoming_connections():
		var source: Object = connection.signal.get_object()
		var method: StringName = connection.callable.get_method()
		if is_same(source, spawn_marker) or (source is Node and spawn_marker.is_ancestor_of(source)) or not player.has_method(method):
			continue
		var target := Callable(player, method).bindv(connection.callable.get_bound_arguments())
		if not connection.signal.is_connected(target):
			connection.signal.connect(target, connection.flags)

	var parent := spawn_marker.get_parent()
	var index := spawn_marker.get_index()
	var spawn_name := spawn_marker.name
	var spawn_position := spawn_marker.global_position
	player.collision_layer = spawn_marker.collision_layer
	player.collision_mask = spawn_marker.collision_mask
	if "current" in spawn_marker and "current" in player:
		player.set("current", spawn_marker.get("current"))
	parent.remove_child(spawn_marker)
	spawn_marker.queue_free()
	player.reparent(parent, true)
	parent.move_child(player, index)
	player.name = spawn_name
	player.owner = new_scene
	player.global_position = spawn_position
	player.process_mode = Node.PROCESS_MODE_INHERIT
	player.show()
	if "currentLevel" in player:
		player.set("currentLevel", new_scene)
	player.set_physics_process(true)
