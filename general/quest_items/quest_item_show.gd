extends QuestItem

func _ready() -> void:
	QuestManager.quest_completed.connect(_on_quest_completed)
	hide()

func _on_quest_completed(quest_index : int) -> void:
	if quest_index == quest_prerequisite:
		show()
