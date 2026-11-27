class_name UISelectionComponent
extends Node

var focused_node : Control
var current_back_button : Button

func _ready() -> void:
	SignalBus.menu_changed.connect(_on_menu_changed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		focused_node = get_viewport().gui_get_focus_owner()
		
		if focused_node is Button:
			focused_node.pressed.emit()
			get_viewport().set_input_as_handled() 
	
	if event.is_action_pressed("attack"):
		get_viewport().set_input_as_handled()
		
		if current_back_button == null:
			return
		current_back_button.pressed.emit()
		#focused_node = get_viewport().gui_get_focus_owner()
		#
		#if focused_node is Button:
			#focused_node.pressed.emit()
			#get_viewport().set_input_as_handled() 

func _on_menu_changed(back_button : Button) -> void:
	current_back_button = back_button
