@tool
class_name CutsceneActionProcessMode extends CutsceneAction

@export var jump_velocity : float = 250


@export var object : Node2D
@export var new_process_mode : Node.ProcessMode

func play() -> void:
	object.process_mode = new_process_mode
	
	await get_tree().process_frame
	finished.emit()
