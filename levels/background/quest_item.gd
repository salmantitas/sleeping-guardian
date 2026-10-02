class_name QuestItem
extends Sprite2D

@export var quest_prerequisite : int = -1
@export var anim_name : String = ""

func _ready() -> void:
	QuestManager.quest_updated.connect(_on_quest_updated)
	
func _on_quest_updated() -> void:
	if quest_prerequisite == -1:
		return
	
	if quest_prerequisite == QuestManager.main_quest_index - 1:
		if anim_name != "":
			GameData.player.animation_player.play(anim_name)
		queue_free()
