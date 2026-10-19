@tool
class_name CutsceneActionPlayerTurn extends CutsceneAction

enum Method {DURATION, SPEED}

@export_enum("left", "right") var finished_direction : String = "left"  

func play() -> void:
	var player : Player = GameData.player
	
	player.override_direction(get_facing_direction())
	
	await get_tree().process_frame
	finished.emit()

func get_facing_direction() -> Vector2:
	match finished_direction:
		"left":
			return Vector2.LEFT
		"right":
			return Vector2.RIGHT
		_:
			return Vector2.LEFT
