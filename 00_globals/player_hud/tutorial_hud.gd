class_name TutorialHints
extends Control

@onready var label: RichTextLabel = $RichTextLabel
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var texture_rect: TextureRect = $TextureRect


const HINT_MAP : Dictionary = {
	"movement" : ["left", "right"],
	"jump" : ["jump"],
	"jump higher" : ["jump"],
	"jump over" : ["jump"],
	"crouch" : ["down"],
	"drop down" : ["down"],
	"attack" : ["attack"],
	"pause" : ["pause"]
}

func _ready() -> void:
	visible = false
	SignalBus.tutorial_hint_changed.connect( _on_hint_changed )
	
func _on_hint_changed( hint : String):
	if hint == "":
		animation_player.play("hide")
	else:
		animation_player.play("show")
		var input_type : String = "Press "
		var hint_map_value : Array = HINT_MAP.get(hint.to_lower(), [""])
		var keys : String = ControlMapping.get_button_map(hint_map_value[0])
		
		for i in range(1, hint_map_value.size()):
			keys += str(" / ", ControlMapping.get_button_map(hint_map_value[i]))
		 
		var preposition : String = " to"
		
		if hint == "movement":
			preposition = " for"
		
		if hint == "jump higher":
			input_type = "Hold "
		
		if hint == "jump over":
			input_type = "Hold "
			
			keys += " and "
			
			#hint_map_value = HINT_MAP.get("right".to_lower(), [""])
			keys += ControlMapping.get_button_map("right")
			
			
		label.text = str(input_type, keys, preposition, " ", hint)
		
		if hint == "jump higher":
			label.text += str(" and grab ledges")
		if hint == "jump over":
			hint_map_value = HINT_MAP.get("crouch".to_lower(), [""])
			keys = ControlMapping.get_button_map(hint_map_value[0])
			label.text += str("\n\nPress ", keys, " to release")
