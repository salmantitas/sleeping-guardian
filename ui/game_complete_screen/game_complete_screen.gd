extends CanvasLayer

@onready var menu_button: Button = $Control/VBoxContainer/MenuButton
@onready var quit_button: Button = $Control/VBoxContainer/QuitButton

const TITLE_PATH : String = "uid://dypvcjc57tj61"

func _ready() -> void:
	menu_button.pressed.connect(_on_menu_button_press)
	quit_button.pressed.connect(_on_quit_button_pressed)
	
	menu_button.grab_focus()

func _on_menu_button_press() -> void:
	SceneManager.transition_scene(TITLE_PATH, "", Vector2.ZERO, "top")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
