class_name QuestEnemies
extends QuestItem

#signal all_killed

@export var next_quest_index : int = -1
@export var show_quest_popup : bool = true
@export var wait_frames : int = 0

var dialogue : DialogueInteractions


var count : int = 0

func _ready() -> void:
	child_entered_tree.connect( _on_enemy_added )
	
	for c in get_children():
		_on_enemy_added(c)
		#if c is Enemy:
			#c.was_killed.connect(_enemy_killed.bind(c) )
			#count += 1
	
	for c in get_children():
		if c is DialogueInteractions:
			dialogue = c
			#if c.quest_prerequisites[0] > -1:
				#quest_prerequisites = c.quest_prerequisites
			break
	
func _on_enemy_added( child : Node) -> void:
	if child is Enemy:
		child.was_killed.connect(_enemy_killed.bind(child) )
		count += 1

func _enemy_killed(enemy : Enemy) -> void:
	count -= 1
	
	if count == 0:
		if next_quest_index != -1:
			QuestManager.complete_quest(next_quest_index, show_quest_popup)
			
			
			
			#for i in wait_frames:
				#await get_tree().process_frame
			
		if dialogue:
			await enemy.animation.animation_finished
			dialogue._player_interacted("")
