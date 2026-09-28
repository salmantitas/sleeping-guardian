extends CanvasLayer

const CHAPTER_DISPLAY : String = "uid://bhli2i0di8bvg"

@onready var start_button: Button = %StartButton
@onready var quit_button: Button = %QuitButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_start_button_pressed() -> void:
	GameData.current_chapter = 1
	SceneManager.transition_scene(CHAPTER_DISPLAY, "", Vector2.ZERO, "up")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
