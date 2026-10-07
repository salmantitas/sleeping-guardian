extends CanvasLayer

signal quest_updated

var main_quests : Dictionary[int, String]
var main_quest_index : int
var completed_quests : Dictionary[int, bool]

@onready var quest_ui: Control = $QuestUI
@onready var animation_player: AnimationPlayer = $QuestUI/AnimationPlayer
@onready var rich_text_label: RichTextLabel = $QuestUI/PanelContainer/RichTextLabel

func _ready() -> void:
	quest_ui.hide()
	setup_quests()
	
	
	main_quest_index = 0

func setup_quests() -> void:
	
	var description1 : String = "Go out and meet Bestie"
	var description2 : String = "Take your sword"
	var not_started : int = 0 # Needs to take sword and talk to mom
	var sword_taken : int = 1
	var spoken_to_mum : int = 2
	var out_of_house : int = 10
	
	main_quests = {
		not_started: description1,
		sword_taken: description1,
		spoken_to_mum: description2,
		out_of_house : description1
	}

func update_quest(new_quest_index : int) -> void:
	#if new_quest_index == 0:
		#main_quest_index += 1
	#else: 
	main_quest_index = new_quest_index
	quest_ui.show()
	rich_text_label.text = get_current_quest_text()
	animation_player.play("quest_updated")
	quest_updated.emit()
	

func complete_quest(next_quest : int) -> void:
	quest_ui.show()
	rich_text_label.text = get_current_quest_text()
	animation_player.play("quest_completed")
	animation_player.animation_finished.connect(_on_quest_completed_animation, next_quest)
	
func _on_quest_completed_animation(_name : String, next_quest : int) -> void:
	update_quest(next_quest)
	animation_player.animation_finished.disconnect(_on_quest_completed_animation)

func get_current_quest_text() -> String:
	return main_quests.get(main_quest_index)
