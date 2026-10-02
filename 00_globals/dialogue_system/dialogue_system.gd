@tool

class_name DialogueSystemNode
extends CanvasLayer

signal finished
signal letter_added(letter : String)

signal dialogue_started(anim_name : String)
signal dialogue_ended(anim_name : String)

var is_active : bool = false
var text_in_progress : bool = false

var text_speed : float = 0.02
var text_length : int = 0
var plain_text : String = ""

var dialogue_items : Array[DialogueItem]
var dialogue_item_index : int = 0

@onready var dialogue_ui: Control = $DialogueUI
@onready var content: RichTextLabel = $DialogueUI/PanelContainer/RichTextLabel
@onready var name_label: Label = $DialogueUI/Label
@onready var portrait_sprite: DialoguePortrait = $DialogueUI/PortraitSprite
@onready var dialogue_progress_indicator: PanelContainer = $DialogueUI/DialogueProgressIndicator
@onready var next_label: Label = $DialogueUI/DialogueProgressIndicator/Label

@onready var timer: Timer = $DialogueUI/Timer
@onready var audio_stream_player: AudioStreamPlayer = $DialogueUI/AudioStreamPlayer

func _ready() -> void:
	if Engine.is_editor_hint():
		if get_viewport() is Window:
			get_parent().remove_child( self )
			return
		return
	timer.timeout.connect(_on_timer_timeout)
	dialogue_ui.hide()
	
func _unhandled_input(event: InputEvent) -> void:
	if is_active == false:
		return
	
	if (
		event.is_action_pressed("action") or
		event.is_action_pressed("ui_accept")
	):
		if text_in_progress:
			content.visible_characters = text_length
			timer.stop()
			text_in_progress = false
			show_next_dialogue_button()
			return
		
		#check_for_quests()
		
		dialogue_item_index += 1
		
		if dialogue_item_index < dialogue_items.size():
			start_dialogue()
		else:
			hide_dialogue()
		

func show_dialogue( items : Array[DialogueItem] ) -> void:
	is_active = true
	dialogue_ui.show()
	dialogue_ui.process_mode = Node.PROCESS_MODE_ALWAYS
	
	dialogue_items = items
	dialogue_item_index = 0
	
	get_tree().paused = true
	await get_tree().process_frame
	start_dialogue()
	
func hide_dialogue() -> void:
	var _d : DialogueItem = dialogue_items[dialogue_item_index - 1]
	play_end_animation(_d)
	is_active = false
	dialogue_ui.hide()
	dialogue_ui.process_mode = Node.PROCESS_MODE_DISABLED
	get_tree().paused = false
	finished.emit()

func start_dialogue() -> void:
	show_next_dialogue_button(false)
	var _d : DialogueItem = dialogue_items[dialogue_item_index]
	set_dialogue_data(_d)
	play_start_animation(_d)
	
	content.visible_characters = 0
	text_length = content.get_total_character_count()
	plain_text = content.get_parsed_text()
	text_in_progress = true
	start_timer()

func show_next_dialogue_button(_is_visible : bool = true) -> void:
	dialogue_progress_indicator.visible = _is_visible
	if (dialogue_item_index + 1) < dialogue_items.size():
		next_label.text = "NEXT"
	else:
		next_label.text = "EXIT"

func set_dialogue_data(d : DialogueItem) -> void:
	if d is DialogueText:
		content.text = d.text 
	portrait_sprite.texture = d.npc_info.portrait
	portrait_sprite.audio_pitch_base = d.npc_info.dialogue_audio_pitch
	name_label.text = d.npc_info.npc_name

func play_start_animation(d : DialogueItem) -> void:
	if d.start_anim == "":
		return
	
	dialogue_started.emit(d.start_anim)

func play_end_animation(d : DialogueItem) -> void:
	if d.end_anim == "":
		return
	
	dialogue_ended.emit(d.end_anim)

func check_for_quests() -> void:
	var quest_index : int = dialogue_items[dialogue_item_index].quest_index
	if quest_index > 0:
		QuestManager.update_quest(quest_index)

func start_timer() -> void:
	timer.wait_time = text_speed
	var _char : String = plain_text[content.visible_characters - 1]
	if '.!?:;'.contains(_char):
		timer.wait_time *= 4
	elif ', '.contains(_char):
		timer.wait_time *= 2
	timer.start()


func _on_timer_timeout() -> void:
	content.visible_characters += 1
	if content.visible_characters <= text_length:
		letter_added.emit( plain_text[content.visible_characters - 1] )
		start_timer()
	else:
		show_next_dialogue_button()
		text_in_progress = false
	
	
