@tool
class_name CutsceneActionPlayerTurn extends CutsceneAction

@export var target : Node2D
@export_enum("left", "right") var finished_direction : String = "left"  
@export var duration : float

func play() -> void:
	var player : Player = GameData.player
	
	var direction : Vector2
	
	if target:
		direction = player.global_position.direction_to(target.global_position)
	else:
		direction = get_facing_direction()
		
	player.override_direction(direction)
	
	if duration > 0:
		await get_tree().create_timer(duration).timeout
	else:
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
