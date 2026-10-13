extends Node2D

func  _ready() -> void:
	if QuestManager.main_quest_index == QuestManager.MAIN_QUEST_NOT_STARTED:
		hide()
