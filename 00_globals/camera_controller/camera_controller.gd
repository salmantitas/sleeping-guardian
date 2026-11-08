extends Node

signal camera_pan_started
signal camera_in_position
signal camera_pan_ended
signal camera_shake_ended

var camera: Camera2D

var camera_shaking : bool = false
var shake_strength : float = 0.0
@export var shake_decay_rate : float = 5.0
@export var max_shake_offset : float = 20.0
var original_offset : Vector2

var zoom_tween : Tween

#var in_cutscene : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.camera_limit_updated.connect(_on_camera_limit_update)
	SceneManager.new_scene_ready.connect( _on_scene_transition )
	VisualEffects.camera_shook.connect( _apply_shake )

func _unhandled_input(event: InputEvent) -> void:
	if OS.is_debug_build():
		if not camera:
			return
			
		var zoom : float = camera.zoom.x
		if event.is_action_pressed("camera_zoom_in"):
			zoom = minf(3, zoom + 0.1)
			tween_zoom(zoom)
		elif event.is_action_pressed("camera_zoom_out"):
			zoom = maxf(1, zoom - 0.1)
			tween_zoom(zoom)
			
func _process(delta: float) -> void:
	if not camera_shaking:
		return
	
	camera.offset = original_offset + Vector2(
		randf_range(-shake_strength, shake_strength),
		randf_range(-shake_strength, shake_strength)
	)
	
	shake_strength = lerp(shake_strength, 0.0, shake_decay_rate * delta)
	
	var max_cutoff_threshold : float = 0.1
	if shake_strength <= max_cutoff_threshold:
		camera_shaking = false
		#camera.offset = original_offset
		camera_shake_ended.emit()
		print("func : _process")
		tween_offset(original_offset)
		#original_offset = Vector2.ZERO
	
#	print("New Off#set: ", camera.offset)

func assign_camera_to_player() -> void:
	if not GameData.player:
		return
	
	camera.reparent(GameData.player)
	GameData.player.direction_changed.connect(_on_player_direction_changed)

func set_camera(camera_2d : Camera2D) -> void:
	camera = camera_2d
	original_offset = camera.offset
	#print("New Original Offset: ", original_offset)

func set_offset(offset : Vector2) -> void:
	camera.offset = offset
	original_offset = offset
	#print("New Offset: ", camera.offset)

func set_zoom(value : float) -> void:
	camera.zoom = Vector2(value, value)

func tween_zoom(value : float, time: float = 1) -> void:
	if zoom_tween:
		zoom_tween.kill()
	
	zoom_tween = get_tree().create_tween()
	zoom_tween.tween_property(camera, "zoom", Vector2(value, value), time)

func tween_offset(value : Vector2, time : float = 0.5) -> void:
	if camera.offset == value:
		return
	
	if original_offset == value:
		return
	
	var new_offset : Vector2 = original_offset
	original_offset = value
	
	#print("New Original Offset: ", original_offset)
	
	if value.x != camera.offset.x:
		new_offset.x = value.x
	if value.y != camera.offset.y:
		new_offset.y = value.y
		
	if camera.offset == new_offset:
		return
	
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(camera, "offset", new_offset, time)
	
	print("New Offset: ", camera.offset)
	print("New Original Offset: ", original_offset)

func tween_offset_x(value : float, time : float = 0.5) -> void:
	if camera.offset.x == value:
		return
	
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(camera, "offset:x", value, time)
	
	#print("New Offset: ", camera.offset)

func tween_offset_y(value : float, time : float = 0.5) -> void:
	if (camera.offset.y - original_offset.y) == value:
		return
	
	var new_offset : Vector2 = Vector2(camera.offset.x, original_offset.y + value)
	
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(camera, "offset", new_offset, time)
	
	#print("New Offset: ", camera.offset)

func _on_camera_limit_update(camera : Camera2D) -> void:
	return 
	var camera_size : Vector2 = get_viewport().get_visible_rect().size
	var camera_limit : Vector2 = Vector2(camera.limit_right - camera.limit_left, camera.limit_top - camera.limit_bottom)
	
	var new_scale : float = camera_size.x / camera_limit.x 
	
	tween_zoom(new_scale)

func request_camera(quest_item : QuestItem, focus_time : float = 1, pan_time : float = 1) -> void:
	while not camera:
		await get_tree().process_frame
	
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
	
	#if not camera:
		#return
	
	var follow_node : Node2D = camera.get_parent()
	
	if follow_node == GameData.player:
		return
		#pass
	#else:
		#camera.reparent(GameData.player)
	
	camera.process_mode = Node.PROCESS_MODE_ALWAYS
	
	var tween : Tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_QUAD)
	
	tween.tween_property(follow_node, "global_position", GameData.player.global_position, time)
	
	await tween.finished
	camera.reparent(GameData.player)
	camera.position = Vector2.ZERO
	camera.process_mode = Node.PROCESS_MODE_INHERIT

func _apply_shake( strength : float ) -> void:
	camera_shaking = true
	#original_offset = camera.offset
	shake_strength = min( strength, max_shake_offset )

func _on_scene_transition(_t, _o) -> void:
	if camera:
		camera.reset_smoothing.call_deferred()
	
	if zoom_tween:
		zoom_tween.kill()

func _on_player_direction_changed(direction : Vector2) -> void:
	return
	if not camera:
		return
		
	var zoom_factor : float = camera.zoom.x
	if direction.x < 0:
		tween_offset_x(-8 * zoom_factor, 1)
	elif direction.x > 0:
		tween_offset_x(8 * zoom_factor, 1)
	
	if direction.y < 0:
		tween_offset_y(-8 * zoom_factor, 0.5)
	elif direction.y > 0:
		tween_offset_y(8 * zoom_factor, 0.5)
	else:
		tween_offset_y(0, 0.5)
