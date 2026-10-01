class_name PlayerMarker
extends Node2D

@export var starting_camera_zoom : float = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Engine.is_editor_hint():
		return
	
	visible = false
	
	var c : CutsceneManager = get_parent().get_node("CutsceneManager")
	
	if c != null:
		if c.spawns_player:
			return

	await get_tree().process_frame
	
	spawn_player()
	assign_camera()

func spawn_player() -> void:
	
	# Check if there is no player
	if GameData.player == null:
		var player : Player = load("uid://cji1fe3s1tpcw").instantiate()
		GameData.player = player

		get_tree().root.add_child(GameData.player)
	# Position player in the level
	GameData.player.global_position = self.global_position

func assign_camera() -> void:
	if CameraController.camera == null:
		var new_cam = Camera2D.new()
		add_child(new_cam)
		CameraController.camera = new_cam
		
	CameraController.camera.reparent(GameData.player)
	CameraController.camera.global_position = GameData.player.global_position
	if starting_camera_zoom > 0:
		CameraController.assign_zoom(starting_camera_zoom)
	
	queue_free()
