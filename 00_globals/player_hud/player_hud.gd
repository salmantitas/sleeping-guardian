extends CanvasLayer

@onready var lives: NinePatchRect = $Control/LivesMarginContainer/TotalLives/Lives
@onready var total_lives: NinePatchRect = $Control/LivesMarginContainer/TotalLives
@onready var lives_container: MarginContainer = $Control/LivesMarginContainer

@onready var game_over_screen: Control = $GameOverScreen
@onready var animation_player: AnimationPlayer = $GameOverScreen/AnimationPlayer
@onready var retry_button: Button = $GameOverScreen/Label/VBoxContainer/RetryButton
@onready var quit_button: Button = $GameOverScreen/Label/VBoxContainer/QuitButton

@onready var boss_hud: Control = %BossHUD
@onready var boss_hp: ProgressBar = %BossHP

const TITLE_PATH : String = "uid://dypvcjc57tj61"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_over_screen.hide()
	hide_boss_hud()
	SignalBus.player_life_changed.connect(_update_lives)
	
	retry_button.pressed.connect( _on_retry_pressed )
	quit_button.pressed.connect( _on_quit_pressed )

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _update_lives(life : int, max_life : int) -> void:
	var life_size : int = 16
	lives.size.x = life_size * life
	
	total_lives.size.x =  life_size * max_life

func show_hud() -> void:
	lives_container.show()
	
func hide_hud() -> void:
	lives_container.hide()

func show_boss_hud(_n : String) -> void:
	boss_hud.show()
	boss_hp.value = 1
	
func hide_boss_hud() -> void:
	boss_hud.hide()

func update_boss_hud(hp : float, max_hp : float) -> void:
	var ratio : float = hp / max_hp
	boss_hp.value = ratio

func show_game_over() -> void:
	get_tree().paused = true
	animation_player.play("show_game_over")
	
	await animation_player.animation_finished
	var retry_button: Button = $GameOverScreen/Label/VBoxContainer/RetryButton

	retry_button.grab_focus()

func clear_game_over() -> void:
	#animation_player.play("hide_game_over")
	#await animation_player.animation_finished
	await SceneManager.scene_entered
	var player = GameData.player
	player.queue_free()
	game_over_screen.hide()
	get_tree().paused = false

func _on_retry_pressed() -> void:
	SaveManager.load_game(SaveManager.current_slot)
	clear_game_over()
	
func _on_quit_pressed() -> void:
	SceneManager.transition_scene(TITLE_PATH, "", Vector2.ZERO, "top")
	clear_game_over()
#	get_tree().paused = false
#	Messages.back_to_title_screen.emit()
