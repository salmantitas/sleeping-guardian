extends CanvasLayer

signal quest_updated()
signal quest_completed(quest_index : int)

const MAIN_QUEST_NOT_STARTED = -100

var main_quests : Dictionary[int, String]
var main_quest_index : int
var completed_quests : Dictionary[int, bool]

@onready var quest_ui: Control = $QuestUI
@onready var animation_player: AnimationPlayer = $QuestUI/AnimationPlayer
@onready var rich_text_label: RichTextLabel = $QuestUI/PanelContainer/RichTextLabel


func _ready() -> void:
	quest_ui.hide()
	setup_quests()
	
	main_quest_index = MAIN_QUEST_NOT_STARTED

func setup_quests() -> void:
	
	var quest_not_started : int = 0
	var quest_road_1_find_camp : int = 1
	var quest_camp_1_start : int = 10
	var quest_camp_1_mom : int = 11
	var quest_camp_1_bluebell : int = 12
	var quest_camp_1_marigold : int = 13
	var quest_camp_1_mom_bluebell : int = 14
	var quest_camp_1_mom_marigold : int = 15
	var quest_camp_1_bluebell_marigold : int = 16
	var quest_camp_1_all : int = 17
	var quest_camp_2_started : int = 20
	var quest_woods_2 : int = 30
	var quest_woods_2_talk : int = 31
	var quest_woods_3 : int = 40
	var qu#est_village_2 : int = 40
	var quest_village_3 : int = 50
	var quest_woods : int = 60
	var quest_ground_collapsed : int = 60
	var quest_first_enemy : int = 70
	var quest_first_enemy_killed : int = 80
	var quest_the_way_back : int = 90
	var quest_defeat_boss_1 : int = 100
	
	main_quests = {
		quest_not_started: "",
		quest_road_1_find_camp: "Find a spot to camp",
		quest_camp_1_start: "",
		quest_camp_1_mom: "Go to sleep or talk to people",
		quest_camp_1_bluebell: "Go to sleep or talk to people",
		quest_camp_1_marigold: "Go to sleep or talk to people",
		quest_camp_1_mom_bluebell: "Go to sleep or talk to people",
		quest_camp_1_mom_marigold: "Go to sleep or talk to people",
		quest_camp_1_all: "Go to sleep or talk to people",
		quest_camp_2_started: "Go after Bluebell",
		quest_woods_2: "Talk to Bluebell",
		quest_woods_2_talk: "See the Sleeping Guardian",
		quest_woods_3 : "Defeat the creature",
		#quest_village_2: "Find Mother by the well",
		quest_village_3: "Lead Bluebell into the forest", 
		quest_woods : "Explore the forest",
		quest_ground_collapsed: "Find a way back",
		quest_first_enemy: "Defeat the enemy",
		quest_first_enemy_killed: "Defeat the enemy",
		quest_the_way_back: "Return to the village",
		quest_defeat_boss_1: "Defeat the Guardian"
	}

func update_quest(new_quest_index : int, show_popup : bool) -> void:
	if new_quest_index == main_quest_index:
		return
	#if new_quest_index == 0:
		#main_quest_index += 1
	#else: 
	main_quest_index = new_quest_index
	
	if show_popup:
		quest_ui.show()
		rich_text_label.text = get_current_quest_text()
		animation_player.play("quest_updated")
	quest_updated.emit()
	

func complete_quest(next_quest : int, show_popup : bool) -> void:
	quest_completed.emit(main_quest_index)
	if show_popup:
		quest_ui.show()
		rich_text_label.text = get_current_quest_text()
		animation_player.play("quest_completed")
		animation_player.animation_finished.connect(_on_quest_completed_animation.bind(next_quest, show_popup))
	else:
		update_quest(next_quest, show_popup)
	
func _on_quest_completed_animation(_name : String, next_quest : int, show_popup : bool) -> void:
	update_quest(next_quest, show_popup)
	animation_player.animation_finished.disconnect(_on_quest_completed_animation)

func get_current_quest_text() -> String:
	if main_quest_index == MAIN_QUEST_NOT_STARTED:
		return ""
	
	return main_quests.get(main_quest_index)
