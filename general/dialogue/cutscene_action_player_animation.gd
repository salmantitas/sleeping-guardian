@tool
class_name CutsceneActionPlayerAnimation extends CutsceneAction

@export var anim : String = ""
@export var skip_to_end : bool = false

func _ready() -> void:
	pass

func play() -> void:
	GameData.player.animation_player.play(anim)
	
	if skip_to_end:
		var anim_player : AnimationPlayer = GameData.player.animation_player
		var anim_length : float = anim_player.current_animation_length
		
		anim_player.seek(anim_length)
		
		await get_tree().process_frame
	else:
		await GameData.player.animation_player.animation_finished
	
	finished.emit()
