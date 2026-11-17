@tool
class_name CutsceneActionProcessMode extends CutsceneAction

@export var object : Node2D
@export var player_only : bool = false
@export var new_process_mode : Node.ProcessMode

func play() -> void:
	if player_only:
		var player : Player = GameData.player
		while not player:
			await get_tree().process_frame
			player = GameData.player
		
		player.process_mode = new_process_mode
	else:
		object.process_mode = new_process_mode
	
	await get_tree().process_frame
	finished.emit()
