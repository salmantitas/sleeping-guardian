class_name CutsceneActionQuestUpdate extends CutsceneAction

@export var quest_index : int = -1
@export var show_popup : bool = false

func play() -> void:
	if quest_index > -1:
		QuestManager.update_quest(quest_index, show_popup )
	
	end_animation()

func end_animation() -> void:
	await get_tree().process_frame
	finished.emit()
	return
