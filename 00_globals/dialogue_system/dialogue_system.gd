@tool

class_name DialogueSystemNode
extends CanvasLayer

signal started
signal finished
signal letter_added(letter : String)

var is_active : bool = false
var text_in_progress : bool = false
var watching_cutscene : bool = false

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
	if watching_cutscene:
		skip_cutscene()
		return
	
	if (
		event.is_action_pressed("jump") or
		event.is_action_pressed("attack")
	):
		#print(watching_cutscene)
		if text_in_progress:
			content.visible_characters = text_length
			timer.stop()
			text_in_progress = false
			show_next_dialogue_button()
			return
		#check_for_quests()
		advance_dialogue()

func advance_dialogue() -> void:
	dialogue_item_index += 1
	if dialogue_item_index < dialogue_items.size():
		start_dialogue()
	else:
		hide_dialogue()	

func show_dialogue( items : Array[DialogueItem] ) -> void:
	is_active = true
	
	if items:
		if items[0] is DialogueCutscene:
			dialogue_ui.hide()
		else:	
			dialogue_ui.show()
		#for i in items:
			#if i is DialogueCutscene:
				#$CutsceneUI/AnimationPlayer.play("start")
	
	dialogue_ui.process_mode = Node.PROCESS_MODE_ALWAYS
	
	dialogue_items = items
	dialogue_item_index = 0
	
	get_tree().paused = true
	started.emit()
	await get_tree().process_frame
	
	if dialogue_items.size() != 0:
		start_dialogue()
	else:
		hide_dialogue()		
	
func hide_dialogue() -> void:
	# Why am I getting a reference here that I'm not using
	var _d : DialogueItem = dialogue_items[dialogue_item_index - 1]
	is_active = false
	dialogue_ui.hide()
	dialogue_ui.process_mode = Node.PROCESS_MODE_DISABLED
	get_tree().paused = false
	finished.emit()
	
	CameraController.reset_camera_on_player()
	#$CutsceneUI/AnimationPlayer.play("end")

func start_dialogue() -> void:
	show_next_dialogue_button(false)
	var _d : DialogueItem = dialogue_items[dialogue_item_index]
	
	if _d is DialogueText:
		set_dialogue_data(_d)
	elif _d is DialogueCutscene:
		start_dialogue_cutscene(_d)
	
	content.visible_characters = 0
	text_length = content.get_total_character_count()
	plain_text = content.get_parsed_text()
	text_in_progress = true
	start_timer()

func show_next_dialogue_button(_is_visible : bool = true) -> void:
	dialogue_progress_indicator.visible = _is_visible
	next_label.text = (ControlMapping.get_button_map("jump")).to_upper()
	var ratio : float = remap(dialogue_progress_indicator.size.x, 18, 80, 0, 0.80)
	dialogue_progress_indicator.offset_transform_position_ratio = Vector2(-ratio, 0)

func start_dialogue_cutscene(_d : DialogueCutscene) -> void:
	watching_cutscene = true
	_d.play()
	dialogue_ui.hide()
	
	await _d.finished
	
	dialogue_ui.show()
	watching_cutscene = false
	advance_dialogue()

func set_dialogue_data(d : DialogueItem) -> void:
	if d is DialogueText:
		content.text = d.text
	portrait_sprite.texture = d.npc_info.portrait
	portrait_sprite.audio_pitch_base = d.npc_info.dialogue_audio_pitch
	name_label.text = d.npc_info.npc_name

#func check_for_quests() -> void:
	#var quest_index : int = dialogue_items[dialogue_item_index].quest_index
	#if quest_index > 0:
		#QuestManager.update_quest(quest_index)

func skip_cutscene() -> void:
	# todo
	return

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
	
#func force_finish() -> void:
	#await SceneManager.scene_entered
	#
	#is_active = false
	#dialogue_ui.hide()
	#dialogue_ui.process_mode = Node.PROCESS_MODE_DISABLED
	#get_tree().paused = false
	#finished.emit()
