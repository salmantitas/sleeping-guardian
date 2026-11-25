class_name CutsceneActionDoor extends CutsceneAction

@export var door : Door
@export var open : bool = true

func play() -> void:
	if door:
		door.process_mode = Node.PROCESS_MODE_ALWAYS
		#door.animation_player.process_mode = Node.PROCESS_MODE_ALWAYS
		door.open()
		var duration : float = door.animation_player.current_animation_length
		
		await get_tree().create_timer(duration).timeout
		end_animation()
		#door.animation_player.animation_finished.connect(end_animation)
	else:
		end_animation()

func end_animation() -> void:
	if door:
		door.process_mode = Node.PROCESS_MODE_INHERIT
		door.animation_player.process_mode = Node.PROCESS_MODE_INHERIT
	await get_tree().process_frame
	finished.emit()
