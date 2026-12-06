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

func _ready() -> void:
	set_process(false)

func load_scene(_scene_path: String) -> void:
	if _is_loading_scene:
		return
	_is_loading_scene = true
	scene_path = _scene_path
	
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
					var spawn_position := spawn_marker.global_position
					var camera_selector := new_scene.find_child("CameraSelector", true, false)
					var selector_players: Array = []
					if camera_selector != null:
						selector_players = camera_selector.get("players")
					spawn_marker.queue_free()
					_persistent_player.reparent(new_scene, true)
					_persistent_player.global_position = spawn_position
					if camera_selector != null:
						for index in range(selector_players.size()):
							if selector_players[index] == spawn_marker:
								selector_players[index] = _persistent_player
						camera_selector.set("players", selector_players)
					for property in _persistent_player.get_property_list():
						if property.name == "currentLevel":
							_persistent_player.set("currentLevel", new_scene)
							break
					_persistent_player.set_physics_process(true)

			load_finished.emit()
			_is_loading_scene = false
