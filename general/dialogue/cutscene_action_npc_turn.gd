@tool
class_name CutsceneActionNPCTurn extends CutsceneAction

@export_enum("left", "right") var finished_direction : String = "left"
@export var npc : NPC

func play() -> void:
	if npc:
		npc.process_mode = Node.PROCESS_MODE_ALWAYS
		npc.direction = get_facing_direction()
		npc.update_direction(get_facing_direction())
		npc.update_animation()
		
		_on_tween_finished()
		
	await get_tree().process_frame
	finished.emit()



func _on_tween_finished() -> void:
	npc.process_mode = Node.PROCESS_MODE_INHERIT

	npc.do_behavior = true
	npc.state = "idle"
	npc.animation_player.speed_scale = 1
	npc.do_behavior_enabled.emit()
	npc.update_animation()
	npc.process_mode = Node.PROCESS_MODE_INHERIT
			
	finished.emit()

func get_facing_direction() -> Vector2:
	match finished_direction:
		"left":
			return Vector2.LEFT
		"right":
			return Vector2.RIGHT
		_:
			return Vector2.LEFT
