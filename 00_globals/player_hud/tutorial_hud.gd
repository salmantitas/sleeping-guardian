class_name TutorialHints
extends Control

@onready var label: RichTextLabel = $RichTextLabel
@onready var animation_player: AnimationPlayer = $AnimationPlayer

const HINT_MAP : Dictionary = {
	"movement" : "ARROW KEYS",
	"jump" : "Z",
	"jump higher" : "Z",
	"crouch" : "Crouch",
	"drop down" : "Drop Down",
	"attack" : "Attack",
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
		var keys : String = HINT_MAP.get(hint.to_lower(), "")
		var preposition : String = " to"
		
		if hint == "movement":
			preposition = " for"
		
		if hint == "jump higher":
			input_type = "Hold "
		
		label.text = str(input_type, keys, preposition, " ", hint)
		
		if hint == "jump higher":
			label.text += str("\n\nRelease to hold ledges")
