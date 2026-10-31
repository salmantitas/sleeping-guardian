@tool

class_name DialogueInteractions
extends Area2D

signal player_interacted
signal finished

@export var enabled : bool = true
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: Label = $Label

var dialogue_items : Array[DialogueItem]

# 2 vars for quest_indexing. One as a pre_requisite.
@export var quest_prerequisites : Array[int] = [-1]
#@export var quest_prerequisite : int = -1
@export var next_quest_index : int = -1
@export var show_quest_popup : bool = true

var label_disabled : bool = false

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	
	#QuestManager.quest_updated.connect(update_dialogue_items)
	
	hide()
	animation_player.play("hide")
	
	update_dialogue_items()
	
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

	await animation_player.animation_finished
	show()

	DialogueSystem.started.connect(_on_dialogue_started)
	DialogueSystem.finished.connect(_on_dialogue_finished)

func update_dialogue_items() -> void:
	dialogue_items = []
	for c in get_children():
		if c is DialogueItem:
			dialogue_items.append(c)

			#if c.quest_prerequisite == -1:
				#dialogue_items.append(c)
			#elif c.quest_prerequisite == QuestManager.main_quest_index:
				#dialogue_items.append(c)
	
	if label == null:
		return
	
	if SignalBus.player_interacted.is_connected(_player_interacted):
		animation_player.play("hide")
		SignalBus.player_interacted.disconnect( _player_interacted)
		SignalBus.input_hint_changed.emit("")
	
func _on_area_entered(_area : Area2D) -> void:
	if enabled == false or dialogue_items.size() == 0:
		return
	
	label.text = (DefaultControlScheme.get_button_map("up")).to_upper()
	show()
	
	if quest_prerequisites[0] == -1:
	#if quest_prerequisite == -1: #No prerequisites, can be interacted whenever
		animation_player.play("show")
		#SignalBus.input_hint_changed.emit("E")
		SignalBus.player_interacted.connect( _player_interacted)
	elif check_prereqs_met():
		animation_player.play("show")
		#SignalBus.input_hint_changed.emit("E")
		SignalBus.player_interacted.connect( _player_interacted)
	elif prereqs_past():
		queue_free()

func _player_interacted(_s : String) -> void:
	if enabled == false or dialogue_items.size() == 0:
		return
	
	if dialogue_items.size() == 0:
		return
	
	player_interacted.emit()
	await get_tree().physics_frame
	await get_tree().physics_frame
	
	DialogueSystem.show_dialogue( dialogue_items )
	DialogueSystem.finished.connect(_on_dialog_finished)

func _on_area_exited(_area : Area2D) -> void:
	if enabled == false or dialogue_items.size() == 0:
		return
	
	if label.visible:
		animation_player.play("hide")
	if SignalBus.player_interacted.is_connected(_player_interacted):
		SignalBus.player_interacted.disconnect( _player_interacted)
	SignalBus.input_hint_changed.emit("")
		
	#if quest_prerequisite == -1:
		#animation_player.play("hide")
		#SignalBus.player_interacted.disconnect( _player_interacted)
		#SignalBus.input_hint_changed.emit("")
	#elif quest_prerequisite == QuestManager.main_quest_index:
		#animation_player.play("hide")
		#SignalBus.player_interacted.disconnect( _player_interacted)
		#SignalBus.input_hint_changed.emit("")

func _get_configuration_warnings() -> PackedStringArray:
	if not _check_for_dialogue_items():
		return["Requires at least one DialogueItem"]
	else:
		return []
	
func _check_for_dialogue_items() -> bool:
	for c in get_children():
		if c is DialogueItem:
			return true
	
	return false

func _on_dialog_finished() -> void:
	DialogueSystem.finished.disconnect(_on_dialog_finished)
	finished.emit()
	if next_quest_index >= 0:
		if next_quest_index == 0:
			QuestManager.update_quest(next_quest_index, show_quest_popup)
		else:
			QuestManager.complete_quest(next_quest_index, show_quest_popup)
		animation_player.play("hide")
		if SignalBus.player_interacted.is_connected(_player_interacted):
			SignalBus.player_interacted.disconnect( _player_interacted)
		await animation_player.animation_finished
		SignalBus.input_hint_changed.emit("")
		if quest_prerequisites[0] > -1:
			if prereqs_past():
				enabled = false
				
				queue_free()

func check_prereqs_met() -> bool:
	var prereqs_met : bool = false
	
	for prereq in quest_prerequisites:
		if QuestManager.main_quest_index == prereq:
			prereqs_met = true
			break
	
	return prereqs_met

func prereqs_past() -> bool:
	var prereqs_past : bool = false
	
	for prereq in quest_prerequisites:
		if QuestManager.main_quest_index > prereq:
			prereqs_past = prereqs_past and true
	
	return prereqs_past

func _on_dialogue_started() -> void:
	return 
	
	while not label:
		await get_tree().process_frame
	
	while not animation_player:
		await get_tree().process_frame
	
	if label.visible:
		animation_player.play("hide")
		await animation_player.animation_finished
		label_disabled = true

func _on_dialogue_finished() -> void:
	return
	
	#return 
	while not label:
		await get_tree().process_frame
	
	while not animation_player:
		await get_tree().process_frame
	
	if label_disabled:
		animation_player.play("show")
		await animation_player.animation_finished
		label_disabled = true
