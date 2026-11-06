@tool
class_name CutsceneActionCameraZoom extends CutsceneAction

enum Method {DIRECT, TWEEN}

@export var zooming_method : Method = Method.TWEEN
@export var transition_type : Tween.TransitionType = Tween.TransitionType.TRANS_LINEAR
@export var easing_method : Tween.EaseType = Tween.EaseType.EASE_IN
@export_range(0, 10, 0.05, "s") var zoom_duration : float = 0.5
@export var target_zoom : float = 2

var camera : Camera2D
var start_zoom : float = 1 


func play() -> void:
	camera = get_viewport().get_camera_2d()
	
	if camera:
		camera.process_mode = Node.PROCESS_MODE_ALWAYS
		#CameraController.in_cutscene = true
		start_zoom = camera.zoom.x
		
		var tween : Tween = create_tween()
		tween.set_ease(easing_method)
		tween.set_trans(transition_type)
		tween.tween_property(camera, "zoom", Vector2(target_zoom, target_zoom), zoom_duration)
		
		if await_finished:
			tween.tween_callback(_on_tween_finished)
		else:
			camera.process_mode = Node.PROCESS_MODE_INHERIT
			await get_tree().process_frame
			finished.emit()
			await get_tree().create_timer(zoom_duration).timeout
			#if not CameraController.in_cutscene:
				
	else:
		finished.emit()

func _on_tween_finished() -> void:
	#CameraController.in_cutscene = false
	camera.process_mode = Node.PROCESS_MODE_INHERIT
	
	finished.emit()
