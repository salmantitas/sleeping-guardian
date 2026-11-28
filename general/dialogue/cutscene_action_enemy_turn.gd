@tool
class_name CutsceneActionEnemyTurn extends CutsceneAction

@export var enemy : Enemy
@export_enum("left", "right") var finished_direction : String = "left"  
@export var wait_duration : float = 0

func play() -> void:
	if enemy:
		if enemy.blackboard:
			enemy.blackboard.set_can_decide(true)
		enemy.process_mode = Node.PROCESS_MODE_ALWAYS
		
		enemy.change_direction(get_facing_direction().x)
		
		if wait_duration > 0:
			await get_tree().create_timer(wait_duration).timeout
		
		await get_tree().process_frame
		
		if enemy.blackboard:
			enemy.blackboard.set_can_decide(true)
		finished.emit()
		
	else:
		finished.emit()

func get_facing_direction() -> Vector2:
	match finished_direction:
		"left":
			return Vector2.LEFT
		"right":
			return Vector2.RIGHT
		_:
			return Vector2.LEFT
