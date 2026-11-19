@tool
class_name CutsceneActionNPCAnimation extends CutsceneAction

@export var npc : NPC

@export var anim : String = ""

func play() -> void:
	if npc:
		npc.process_mode = Node.PROCESS_MODE_ALWAYS
		npc.do_behavior = false
		npc.animation_player.play(anim)
		
		npc.animation_player.animation_finished.connect(_on_anim_finished)
	
	else:
		await get_tree().process_frame
		finished.emit()

func reset() -> void:
	if npc:
		npc.do_behavior = true
		npc.state = "idle"
		anim = "idle"
		npc.animation_player.speed_scale = 1
		npc.do_behavior_enabled.emit()
		npc.update_animation(anim)
		
		for i in 2:
			await get_tree().process_frame
	
		npc.process_mode = Node.PROCESS_MODE_INHERIT

func _on_anim_finished(_n : String) -> void:
	reset()
	
	for i in 2:
			await get_tree().process_frame
	
	finished.emit()
