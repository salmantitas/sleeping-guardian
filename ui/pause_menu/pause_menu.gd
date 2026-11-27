class_name PauseMenu
extends CanvasLayer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var quest_label: RichTextLabel = %QuestLabel

@onready var resume_button: Button = %ResumeButton
@onready var settings_button: Button = %SettingsButton
#@onready var controls_button: Button = %ControlsButton
@onready var menu_button: Button = %MenuButton

@onready var pause_menu: VBoxContainer = %PauseMenu
@onready var controls_scheme: ControlsScheme = %ControlsScheme
@onready var settings_menu: SettingsMenu = $Control/SettingsMenu

const TITLE_PATH : String = "uid://dypvcjc57tj61"

func _ready() -> void:
	animation_player.play("pause")
	quest_label.text = QuestManager.get_current_quest_text()
	
	resume_button.pressed.connect(_on_resume_button_pressed)
	settings_button.pressed.connect(_on_settings_button_pressed)
	settings_menu.back_button.pressed.connect(_on_back_button_pressed)
	
	#controls_button.pressed.connect(_on_controls_button_pressed)
	controls_scheme.back_button.pressed.connect(_on_back_button_pressed)
	
	menu_button.pressed.connect(_on_menu_button_pressed)
	
	#settings_button.grab_focus()
	show_pause_menu()
	
func _unhandled_input(event: InputEvent) -> void:
	#if event.is_action_pressed(KEY_TAB):
		#print(ControlMapping.get_button_map("ui_focus_next"))
		#print(ControlMapping.get_button_map("pause"))
		#if ControlMapping.get_button_map("ui_focus_next") == ControlMapping.get_button_map("pause"):
			#print("Same") 
		#else:
			#print("Not same")
		#if not pause_menu.visible:
			#return
		#get_viewport().set_input_as_handled()
		#resume()
		
	if event.is_action_pressed("pause") or event.is_action_pressed("attack"):
		
		if not pause_menu.visible:
			_on_back_button_pressed()
			return
		
		get_viewport().set_input_as_handled()
		resume()

func resume() -> void:
	animation_player.play("unpause")
	await animation_player.animation_finished
	get_tree().paused = false
	queue_free()

func _on_resume_button_pressed() -> void:
	resume()

func _on_settings_button_pressed() -> void:
	show_settings_buttons()

func _on_back_button_pressed() -> void:
	show_pause_menu()

func _on_controls_button_pressed() -> void:
	show_controls_scheme()

func show_pause_menu() -> void:
	pause_menu.show()
	settings_menu.hide()
	controls_scheme.hide()
	quest_label.show()
	resume_button.grab_focus()
	
	SignalBus.menu_changed.emit(null)

func show_settings_buttons() -> void:
	pause_menu.hide()
	settings_menu.show_menu()
	controls_scheme.hide()
	quest_label.hide()
	
	SignalBus.menu_changed.emit(settings_menu.back_button)

func show_controls_scheme() -> void:
	pause_menu.hide()
	settings_menu.hide()
	controls_scheme.show()
	quest_label.hide()

func _on_menu_button_pressed() -> void:
	SceneManager.transition_scene(TITLE_PATH, "", Vector2.ZERO, "top")
	
	await SceneManager.scene_entered
	get_tree().paused = false
	queue_free()
