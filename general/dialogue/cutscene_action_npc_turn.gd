@tool
class_name CutsceneActionNPCTurn extends CutsceneAction

@export var npc : NPC
@export_enum("left", "right") var finished_direction : String = "left"
@export var target : Node2D
@export var duration : float = 0

var timer : float = -1

func play() -> void:
	if npc:
		npc.process_mode = Node.PROCESS_MODE_ALWAYS
		if target:
			npc.update_direction(target.global_position)
		else:
			npc.update_direction(npc.global_position + get_facing_direction())
		npc.update_animation()
		if duration != 0:
			timer = 0
			while timer < duration:
				await get_tree().process_frame
			
			#_on_tween_finished()
		#else:
		_on_tween_finished()
	
	else:
		await get_tree().process_frame
		finished.emit()

func _physics_process(delta: float) -> void:
	if timer != -1:
		timer += delta

func _on_tween_finished() -> void:
	npc.process_mode = Node.PROCESS_MODE_INHERIT

	npc.do_behavior = true
	npc.state = "idle"
	npc.animation_player.speed_scale = 1
	npc.do_behavior_enabled.emit()
	npc.update_animation()
	npc.process_mode = Node.PROCESS_MODE_INHERIT
	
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
