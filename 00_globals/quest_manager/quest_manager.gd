extends CanvasLayer

signal quest_updated

var main_quests : Array[String]
var main_quest_index : int
var completed_quests : Dictionary[int, bool]

@onready var quest_ui: Control = $QuestUI
@onready var animation_player: AnimationPlayer = $QuestUI/AnimationPlayer
@onready var rich_text_label: RichTextLabel = $QuestUI/PanelContainer/RichTextLabel

func _ready() -> void:
	quest_ui.hide()
	main_quests = [
		"",
		"Take your sword",
		"Go out and meet Bestie"
	]
	
	main_quest_index = 0

func update_quest(new_quest_index : int = 0) -> void:
	if new_quest_index == 0:
		main_quest_index += 1
	else: 
		main_quest_index = new_quest_index
	quest_ui.show()
	rich_text_label.text = get_current_quest_text()
	animation_player.play("quest_updated")
	quest_updated.emit()
	

func complete_quest() -> void:
	quest_ui.show()
	rich_text_label.text = get_current_quest_text()
	animation_player.play("quest_completed")
	animation_player.animation_finished.connect(_on_quest_completed_animation)
	
func _on_quest_completed_animation(_name : String) -> void:
	update_quest()
	animation_player.animation_finished.disconnect(_on_quest_completed_animation)

func get_current_quest_text() -> String:
	return main_quests[main_quest_index]
