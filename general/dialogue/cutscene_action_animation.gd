class_name CutsceneActionAnimation extends CutsceneAction

@export var animation_player : AnimationPlayer
@export var animation_name : String

func play() -> void:
	if not animation_player:
		end_animation()
	
	if not animation_name:
		end_animation()
	
	if animation_name == "":
		end_animation()
	
	animation_player.process_mode = Node.PROCESS_MODE_ALWAYS
	animation_player.get_animation(animation_name).loop_mode = Animation.LOOP_NONE
	animation_player.play(animation_name)
	
	await animation_player.animation_finished
	
	end_animation()

func end_animation() -> void:
	animation_player.process_mode = Node.PROCESS_MODE_INHERIT
	finished.emit()
	return
