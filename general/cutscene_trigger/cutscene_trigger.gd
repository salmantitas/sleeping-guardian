class_name CutsceneTrigger
extends Area2D

signal player_entered

var dialogue : DialogueInteractions
var triggered : bool = false

@export var repeatable : bool = false
@export var spawns_player : bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
	for c in get_children():
		if c is DialogueInteractions:
			dialogue = c
			break

func _on_body_entered(_b : Node2D) -> void:
	if triggered:
		if not repeatable:
			return
	player_entered.emit()
	if dialogue:
		triggered = true
		dialogue._player_interacted("")
