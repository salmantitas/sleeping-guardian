extends CanvasLayer

const CHAPTER_DISPLAY : String = "uid://bhli2i0di8bvg"
const CONTROLS_DISPLAY : String = "uid://c1rdk0074jxju"
const TEST_ROAD_1 : String = "uid://bi2mbc60g7htw"

@onready var title: Label = $Control/Label

@onready var start_button: Button = %StartButton
@onready var load_button: Button = %LoadButton
@onready var chapters_button: Button = %ChaptersButton
@onready var settings_button: Button = %SettingsButton
@onready var credits_button: Button = %CreditsButton

@onready var main_buttons_container: VBoxContainer = $Control/MainButtonsContainer
@onready var start_buttons_container: VBoxContainer = $Control/StartButtonsContainer
@onready var load_buttons_container: VBoxContainer = $Control/LoadButtonsContainer
@onready var chapters_buttons_container: VBoxContainer = $Control/ChaptersButtonsContainer
@onready var credits_menu: Control = $Control/CreditsMenu
@onready var settings_menu: SettingsMenu = $Control/SettingsMenu

@onready var start_back_button: Button = $Control/StartButtonsContainer/StartBackButton
@onready var load_back_button: Button = $Control/LoadButtonsContainer/LoadBackButton
@onready var chapters_back_button: Button = $Control/ChaptersButtonsContainer/ChaptersBackButton
@onready var credits_back_button: Button = $Control/CreditsMenu/CreditsBackButton

@onready var quit_button: Button = %QuitButton

@onready var start_slot_container: VBoxContainer = $Control/StartButtonsContainer/StartSlotContainer
@onready var start_slot_template: Button = $Control/StartButtonsContainer/StartSlotContainer/StartSlot

@onready var load_slot_container: VBoxContainer = $Control/LoadButtonsContainer/LoadSlotContainer
@onready var load_slot_template: Button = $Control/LoadButtonsContainer/LoadSlotContainer/LoadSlot

@onready var chapters_slot_container: VBoxContainer = $Control/ChaptersButtonsContainer/ChaptersSlotContainer
@onready var chapter_slot_template: Button = $Control/ChaptersButtonsContainer/ChaptersSlotContainer/ChapterSlot

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var max_slots : int = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerHud.hide_hud()
	animation_player.animation_finished.connect(_on_animation_finished)
	start_button.pressed.connect(_on_start_button_pressed)
	load_button.pressed.connect(_on_load_button_pressed)
	chapters_button.pressed.connect(_on_chapters_button_pressed)
	settings_button.pressed.connect(_on_settings_button_pressed)
	credits_button.pressed.connect(_on_credits_button_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)

	start_back_button.pressed.connect(_on_back_button_pressed)
	load_back_button.pressed.connect(_on_back_button_pressed)
	chapters_back_button.pressed.connect(_on_back_button_pressed)
	credits_back_button.pressed.connect(_on_back_button_pressed)
	settings_menu.back_button.pressed.connect(_on_back_button_pressed)
	
	initialize_start_button_container()
	initialize_load_button_container()
	initialize_chapters_button_container()
	
	show_main_buttons()

func initialize_start_button_container() -> void:
	for i in max_slots:
		var slot : Button = start_slot_template.duplicate()
		slot.text = str("Start Slot ", i + 1)
		start_slot_container.add_child(slot)
		
		slot.pressed.connect(start_game.bind(i))
		
	start_slot_container.remove_child(start_slot_template)

func initialize_load_button_container() -> void:
	for i in max_slots:
		var slot : Button = load_slot_template.duplicate()
		slot.text = str("Load Slot ", i + 1)
		load_slot_container.add_child(slot)
		
		slot.pressed.connect(load_game.bind(i))
		
	load_slot_container.remove_child(load_slot_template)

func initialize_chapters_button_container() -> void:
	for chapter_num in GameData.chapters_dictionary.keys():
		var slot : Button = chapter_slot_template.duplicate()
		slot.text = str("Chapter ", chapter_num)
		chapters_slot_container.add_child(slot)
		
		slot.pressed.connect(start_game.bind(0, chapter_num))
		
	chapters_slot_container.remove_child(chapter_slot_template)

func _on_animation_finished(name : String) -> void:
	animation_player.play("default")

func _on_start_button_pressed() -> void:
	show_start_buttons()

func _on_load_button_pressed() -> void:
	show_load_buttons()

func _on_chapters_button_pressed() -> void:
	show_chapters_buttons()

func _on_settings_button_pressed() -> void:
	show_settings_buttons()

func _on_credits_button_pressed() -> void:
	show_credits()

func _on_back_button_pressed() -> void:
	show_main_buttons()

func start_game(slot_num : int, chap_num : int = 1) -> void:
	GameData.current_chapter = chap_num
	QuestManager.main_quest_index = QuestManager.MAIN_QUEST_NOT_STARTED
	#SceneManager.transition_scene(CONTROLS_DISPLAY, "", Vector2.ZERO, "up")
	SceneManager.transition_scene(TEST_ROAD_1, "", Vector2.ZERO, "up")

func load_game(slot_num : int) -> void:
	SaveManager.load_game(slot_num)

#region /// Show/Hide Buttons
func show_main_buttons() -> void:
	hide_all()
	main_buttons_container.show()
	title.show()
	
	start_button.grab_focus()
	
	SignalBus.menu_changed.emit(null)

func show_start_buttons() -> void:
	hide_all()
	start_buttons_container.show()
	
	for i in max_slots:
		var slot : Button = start_slot_container.get_child(i)
		if SaveManager.save_file_exists(i):
			slot.text = str("Replace Slot ", i + 1)
	
	start_slot_container.get_child(0).grab_focus()
	SignalBus.menu_changed.emit(start_back_button)
	
func show_load_buttons() -> void:
	hide_all()
	load_buttons_container.show()

	for i in max_slots:
		var slot : Button = load_slot_container.get_child(i)
		if SaveManager.save_file_exists(i):
			slot.disabled = false
		else:
			slot.disabled = true
			#slot.text = str("Replace Slot ", i + 1)
			
	load_slot_container.get_child(0).grab_focus()
	SignalBus.menu_changed.emit(start_back_button)

func show_chapters_buttons() -> void:
	hide_all()
	chapters_buttons_container.show()

	#for i in chapters.size():
		#var slot : Button = chapters_slot_container.get_child(i)
		# If chapter not unlocked, disable:
			#slot.text = str("Replace Slot ", i + 1)
	
	chapters_slot_container.get_child(0).grab_focus()
	SignalBus.menu_changed.emit(chapters_back_button)

func show_settings_buttons() -> void:
	hide_all()
	settings_menu.show_menu()
	SignalBus.menu_changed.emit(settings_menu.back_button)

func show_credits() -> void:
	hide_all()
	credits_menu.show()
	credits_back_button.grab_focus()
	SignalBus.menu_changed.emit(credits_back_button)
#endregion

func hide_all() -> void:
	main_buttons_container.hide()
	load_buttons_container.hide()
	start_buttons_container.hide()
	chapters_buttons_container.hide()
	credits_menu.hide()
	settings_menu.hide()
	title.hide()

func _on_quit_button_pressed() -> void:
	get_tree().quit()
