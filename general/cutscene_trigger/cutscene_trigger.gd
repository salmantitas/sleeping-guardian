class_name CutsceneTrigger
extends Area2D

signal player_entered

var dialogue : DialogueInteractions
var triggered : bool = false

var quest_prerequisites : Array[int] = [-1]
var next_quest_index : int = -1

@export var repeatable : bool = false
@export var spawns_player : bool = false
@export var wait_frames : int = 0 

var wait_frames_processed : bool

func _ready() -> void:
	wait_frames_processed = false
	SignalBus.player_spawned.connect(_on_player_spawned)
	body_entered.connect(_on_body_entered)
	
	for c in get_children():
		if c is DialogueInteractions:
			dialogue = c
			if c.quest_prerequisites[0] > -1:
				quest_prerequisites = c.quest_prerequisites
			break

func _on_player_spawned() -> void:
	for i in wait_frames:
		await get_tree().process_frame
	
	wait_frames_processed = true

func _on_body_entered(_b : Node2D) -> void:
	if not wait_frames_processed:
		if wait_frames > 0:
			return
		
	if quest_prerequisites[0] > -1:
		var prereqs_met : bool = false
		for prereq in quest_prerequisites:
			if QuestManager.main_quest_index == prereq:
				prereqs_met = true
				break
		
		if not prereqs_met:
			return
				
		
	if triggered:
		if not repeatable:
			return
	player_entered.emit()
	if dialogue:
		triggered = true
		dialogue._player_interacted("")
