@tool

class_name DialogueInteractions
extends Area2D

signal player_interacted
signal finished

@export var enabled : bool = true

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: Label = $Label

var dialogue_items : Array[DialogueItem]

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	
	for c in get_children():
		if c is DialogueItem:
			dialogue_items.append(c)
	
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _on_area_entered(_area : Area2D) -> void:
	if enabled == false or dialogue_items.size() == 0:
		return
		
	animation_player.play("show")
	SignalBus.input_hint_changed.emit("E")
	SignalBus.player_interacted.connect( _player_interacted)

func _player_interacted(_s : String) -> void:
	player_interacted.emit()
	await get_tree().physics_frame
	await get_tree().physics_frame
	DialogueSystem.show_dialogue( dialogue_items )
	DialogueSystem.finished.connect(_on_dialog_finished)

func _on_area_exited(_area : Area2D) -> void:
	animation_player.play("hide")
	SignalBus.player_interacted.disconnect( _player_interacted)
	SignalBus.input_hint_changed.emit("")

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
