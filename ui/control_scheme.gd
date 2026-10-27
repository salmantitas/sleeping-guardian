class_name ControlsScheme
extends Control

@onready var back_button: Button = %BackButton
@onready var reset_button: Button = %ResetButton

func _ready() -> void:
	reset_button.pressed.connect(_reset_to_default)
	
func _reset_to_default() -> void:
	DefaultControlScheme.reset_to_default()
	
func show_menu() -> void:
	show()
	$HBoxContainer/VBoxContainer2/InputMapButton.grab_focus()
