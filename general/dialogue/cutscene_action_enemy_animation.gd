@tool
class_name CutsceneActionEnemyAnimation extends CutsceneAction

@export var enemy : Enemy
@export var animation_speed_factor : float = 40

@export var anim_name : String = "walk"

func play() -> void:
	if enemy:
		if enemy.blackboard:
			enemy.blackboard.set_can_decide(false)
		enemy.process_mode = Node.PROCESS_MODE_ALWAYS
		enemy.animation.play(anim_name)
		
		await enemy.animation.animation_finished
		
		reset_enemy()
		finished.emit()
		
	else:
		finished.emit()

func reset_enemy() -> void:
	enemy.process_mode = Node.PROCESS_MODE_INHERIT
	if enemy.blackboard:
			enemy.blackboard.set_can_decide(true)
