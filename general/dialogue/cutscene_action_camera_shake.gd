@tool
class_name CutsceneActionCameraShake extends CutsceneAction

enum Method {DIRECT, TWEEN}

@export var shake_strength : float = 1

var camera : Camera2D

func play() -> void:
	
	CameraController.camera_shake_ended.connect(_on_camera_shake_ended)
	
	camera = get_viewport().get_camera_2d()
	
	if camera:
		camera.process_mode = Node.PROCESS_MODE_ALWAYS
		VisualEffects.camera_shake(shake_strength)
		
	else:
		#await get_tree().process_frame
		finished.emit()

func _on_camera_shake_ended() -> void:
	camera.process_mode = Node.PROCESS_MODE_INHERIT
	
	#await get_tree().process_frame
	finished.emit()
