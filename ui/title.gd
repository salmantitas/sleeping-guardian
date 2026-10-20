extends CanvasLayer

const CHAPTER_DISPLAY : String = "uid://bhli2i0di8bvg"

@onready var start_button: Button = %StartButton
@onready var quit_button: Button = %QuitButton

@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerHud.hide_hud()
	animation_player.animation_finished.connect(_on_animation_finished)
	start_button.pressed.connect(_on_start_button_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)

func _on_animation_finished(name : String) -> void:
	animation_player.play("default")

func _on_start_button_pressed() -> void:
	GameData.current_chapter = 1
	QuestManager.main_quest_index = 0
	SceneManager.transition_scene(CHAPTER_DISPLAY, "", Vector2.ZERO, "up")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
