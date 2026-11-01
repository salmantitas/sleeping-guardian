class_name TutorialBox
extends Area2D

@export var hint : String = ""

func _ready() -> void:
	area_entered.connect(_on_player_entered)
	area_exited.connect(_on_player_exited)

func _on_player_entered( _n : Node2D):
	SignalBus.tutorial_hint_changed.emit(hint)
	SignalBus.input_hint_changed.emit(hint)
	#visited = true

func _on_player_exited( _n : Node2D):
	SignalBus.tutorial_hint_changed.emit("")
	SignalBus.input_hint_changed.emit("")
	#SaveManager.persistent_data[unique_name()] = visited
	#queue_free()
