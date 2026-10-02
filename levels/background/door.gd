class_name Door
extends QuestItem

@onready var animation_player: AnimationPlayer = $AnimationPlayer

	
func _on_quest_updated() -> void:
	if QuestManager.main_quest_index == quest_prerequisite:
		animation_player.play("opening")
		animation_player.queue("open")
