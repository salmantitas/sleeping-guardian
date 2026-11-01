@tool

class_name NPCActionStop
extends NPCAction

var npc : NPC
@export var face_left : bool = true

func play(_npc : NPC) -> void:
	npc = _npc
	
	process_mode = Node.PROCESS_MODE_INHERIT
	
	if not npc:
		#finished.emit()
		return
	
	npc.process_mode = Node.PROCESS_MODE_ALWAYS
	
	npc.velocity = Vector2.ZERO
	
	if face_left:
		npc.direction = Vector2.LEFT
	else:
		npc.direction = Vector2.RIGHT
	
	npc.do_behavior = true
	#npc.direction = move_direction
	#npc.update_direction(npc.global_position + move_direction)
	
	npc.update_direction(npc.global_position + npc.direction)
	npc.state = "idle"
	npc.update_animation()
	npc.do_behavior_enabled.emit()
	
	process_mode = Node.PROCESS_MODE_INHERIT
