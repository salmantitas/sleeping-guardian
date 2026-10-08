extends Node

signal camera_pan_started
signal camera_in_position
signal camera_pan_ended

var camera: Camera2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.camera_limit_updated.connect(_on_camera_limit_update)

func set_camera(camera_2d : Camera2D) -> void:
	camera = camera_2d
	camera.position_smoothing_enabled = true

func assign_zoom(value : float) -> void:
	camera.zoom = Vector2(value, value)

func set_zoom(value : float, time: float = 1) -> void:
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(camera, "zoom", Vector2(value, value), time)

func _on_camera_limit_update(camera : Camera2D) -> void:
	return 
	var camera_size : Vector2 = get_viewport().get_visible_rect().size
	var camera_limit : Vector2 = Vector2(camera.limit_right - camera.limit_left, camera.limit_top - camera.limit_bottom)
	
	var new_scale : float = camera_size.x / camera_limit.x 
	
	set_zoom(new_scale)

func request_camera(quest_item : QuestItem, focus_time : float = 1, pan_time : float = 1) -> void:
	camera_pan_started.emit()
	#GameData.player.freeze_controls()
	var new_camera : Camera2D = camera.duplicate()
	new_camera.global_position = camera.global_position
	add_child(new_camera)
	new_camera.make_current()
	new_camera.position_smoothing_enabled = true
	
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(new_camera, "global_position", quest_item.global_position, pan_time)
	await tween.finished
	camera_in_position.emit()
	await get_tree().create_timer(focus_time).timeout
	
	camera.make_current()
	new_camera.queue_free()
	
	camera_pan_ended.emit()
	#GameData.player.freeze_controls(false)

func reset_camera_on_player(time : float = 0.5) -> void:
	if camera:
		pass
	else:
		camera = get_viewport().get_camera_2d()
	
	camera.process_mode = Node.PROCESS_MODE_ALWAYS
	
	#if not camera:
		#return
	
	if camera.get_parent() == GameData.player:
		return
	
	camera.reparent(GameData.player)
	var tween : Tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_QUAD)
	tween.tween_property(camera, "position", Vector2.ZERO, time)
	
	await tween.finished
	camera.process_mode = Node.PROCESS_MODE_INHERIT
