@tool
class_name CutsceneActionCameraOffset extends CutsceneAction

enum Method {DIRECT, TWEEN}

@export var zooming_method : Method = Method.TWEEN
@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
@export_range(0, 10, 0.05, "s") var duration : float = 0.5
@export var target_offset : Vector2 = Vector2.ZERO

@export var reset_offset : bool = true

var camera : Camera2D
#var start_offset : Vector2


func play() -> void:
	camera = get_viewport().get_camera_2d()
	
	if camera:
		camera.process_mode = Node.PROCESS_MODE_ALWAYS
		
		var tween : Tween = create_tween()
		tween.set_ease(easing_method)
		tween.set_trans(transition_type)
		tween.tween_property(camera, "offset", target_offset, duration)
		tween.tween_callback(_on_tween_finished)
		
	else:
		finished.emit()

func _on_tween_finished() -> void:
	if not reset_offset:
		CameraController.set_offset(target_offset)
		
	camera.process_mode = Node.PROCESS_MODE_INHERIT
	finished.emit()
