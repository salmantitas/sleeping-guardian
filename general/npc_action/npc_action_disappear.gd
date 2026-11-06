@tool

class_name NPCActionDisappear
extends NPCAction

var npc : NPC

func play(_npc : NPC) -> void:
	npc = _npc
	
	process_mode = Node.PROCESS_MODE_INHERIT
	
	if not npc:
		#finished.emit()
		return
	
	npc.process_mode = Node.PROCESS_MODE_ALWAYS
	
	var tween : Tween = create_tween()
	tween.tween_property(npc, "modulate", Color(0.0, 0.0, 0.0, 0.0), 1)
	
	await tween.finished
	
	if npc:
		npc.queue_free()
