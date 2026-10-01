@tool

class_name DialogueSystemNode
extends CanvasLayer

signal finished
signal dialogue_started(anim_name : String)
signal dialogue_ended(anim_name : String)

var is_active : bool = false

var dialogue_items : Array[DialogueItem]
var dialogue_item_index : int = 0

@onready var dialogue_ui: Control = $DialogueUI
@onready var content: RichTextLabel = $DialogueUI/PanelContainer/RichTextLabel
@onready var name_label: Label = $DialogueUI/Label
@onready var portrait_sprite: Sprite2D = $DialogueUI/PortraitSprite
@onready var dialogue_progress_indicator: PanelContainer = $DialogueUI/DialogueProgressIndicator
@onready var next_label: Label = $DialogueUI/DialogueProgressIndicator/Label

func _ready() -> void:
	if Engine.is_editor_hint():
		if get_viewport() is Window:
			get_parent().remove_child( self )
			return
		return
	dialogue_ui.hide()
	
func _unhandled_input(event: InputEvent) -> void:
	if is_active == false:
		return
	
	if (
		event.is_action_pressed("action") or
		event.is_action_pressed("ui_accept")
	):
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
	show_dialogue_button(true)
	var _d : DialogueItem = dialogue_items[dialogue_item_index]
	set_dialogue_data(_d)
	play_start_animation(_d)

func show_dialogue_button(_is_visible : bool) -> void:
	dialogue_progress_indicator.visible = _is_visible
	if (dialogue_item_index + 1) < dialogue_items.size():
		next_label.text = "NEXT"
	else:
		next_label.text = "EXIT"

func set_dialogue_data(d : DialogueItem) -> void:
	if d is DialogueText:
		content.text = d.text 
	portrait_sprite.texture = d.npc_info.portrait
	name_label.text = d.npc_info.npc_name

func play_start_animation(d : DialogueItem) -> void:
	if d.start_anim == "":
		return
	
	dialogue_started.emit(d.start_anim)

func play_end_animation(d : DialogueItem) -> void:
	if d.end_anim == "":
		return
	
	dialogue_ended.emit(d.end_anim)
