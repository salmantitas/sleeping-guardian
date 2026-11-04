extends Node

signal default_restored()

var actions_list : Array = [
	"left",
	"right",
	"up",
	"down",
	"jump",
	"attack",
	"pause"
	]

var default_mapping : Dictionary
var current_mapping : Dictionary

func _ready() -> void:
	get_default_mapping()

func get_default_mapping() -> void:
	for action : String in actions_list:
		default_mapping.get_or_add(action, get_button_map(action))
		
func get_button_map(action : String, action_event_index : int = 0) -> String:
	var text : String
	var action_events : Array[InputEvent] = InputMap.action_get_events(action)
	#print(action_events)
	#print(action_events[0])
	var input : InputEvent = action_events[action_event_index]
	#if input is InputEventJoypadButton:
		#if CONTROLLER_LABELS.has(input.button_index):
			#text = CONTROLLER_LABELS.get(input.button_index)
		#else:
			#text = "Button " + str(input.button_index)
	#el
	if InputEventKey:
		if input.physical_keycode != 0:
			text = OS.get_keycode_string(input.physical_keycode)
		else:
			text = OS.get_keycode_string(input.keycode)
	return text

func string_to_input_event(key : String) -> InputEventKey:
	var keycode : Key = OS.find_keycode_from_string(key)
	
	var event : InputEventKey = InputEventKey.new()
	event.keycode = keycode
	event.physical_keycode = keycode
	
	return event

func remap_control(action : String, event_string : String) -> void:
	var action_events_list = InputMap.action_get_events(action)
	InputMap.action_erase_event(action, action_events_list[0])
	
	var event : InputEvent = ControlMapping.string_to_input_event(event_string)
	InputMap.action_add_event(action, event)
	
func reset_to_default() -> void:
	for action : String in ControlMapping.actions_list:
		var event_string : String = ControlMapping.default_mapping.get(action)
		
		ControlMapping.remap_control(action, event_string)

	SaveManager.save_configuration()
	default_restored.emit()
