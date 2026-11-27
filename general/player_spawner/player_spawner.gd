class_name PlayerSpawner
extends Node2D

@export var starting_zoom : float = -1
@export var camera_offset : Vector2 = Vector2.ZERO
@export var player_version : String
@onready var sprite_2d: Sprite2D = $Sprite2D

@export var spawn_visibility : bool = true

@export var facing_right : bool = true
@export var quest : int = 0
@export var show_quest_popup : bool = true

@export var collision_map : TileMapLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Engine.is_editor_hint():
		if player_version != "":
			var player : Player = load(player_version).instantiate()
			sprite_2d.texture = player.sprite.texture
		return
	
	visible = false

	await get_tree().process_frame
	
	spawn_player()
	
	var c : CutsceneTrigger = get_parent().get_node_or_null("IntroCutscene")
	
	if c != null:
		if c.spawns_player:
			SaveManager.player_position = global_position
			return

	assign_camera()

func spawn_player() -> void:
	
	# Check if there is no player
	if GameData.player == null:
		var player : Player
		if player_version == "":
			player = load("uid://cji1fe3s1tpcw").instantiate()
		else:
			player = load(player_version).instantiate()
		GameData.player = player
		player.visible = spawn_visibility
		
		get_tree().root.add_child(GameData.player)
		
		
			
		if collision_map:
			player.set_collision_map(collision_map)

	# Position player in the level
	GameData.player.global_position = self.global_position
	
	if facing_right:
		GameData.player.direction = Vector2.RIGHT
	else:
		GameData.player.direction = Vector2.LEFT
	
	GameData.player.set_direction()
	
	if quest >= 0:
		QuestManager.update_quest(quest, show_quest_popup)

func assign_camera() -> void:
	if CameraController.camera == null:
		var new_cam : Camera2D = Camera2D.new()
		add_child(new_cam)
		CameraController.set_camera(new_cam)
		CameraController.assign_camera_to_player()
	
	CameraController.set_offset(camera_offset)
	
	CameraController.reset_camera_on_player()
	CameraController.camera.position_smoothing_enabled = false
	#CameraController.camera.global_position = GameData.player.global_position	
	#CameraController.camera.reparent(GameData.player)
	if starting_zoom > 0:
		CameraController.set_zoom(starting_zoom)		
	
	await get_tree().process_frame
	CameraController.camera.position_smoothing_enabled = true
	
	SaveManager.player_position = global_position
	
	SignalBus.player_spawned.emit()
	
	queue_free()
