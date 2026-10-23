extends CanvasLayer

@onready var lives: NinePatchRect = $Control/LivesMarginContainer/TotalLives/Lives
@onready var total_lives: NinePatchRect = $Control/LivesMarginContainer/TotalLives
@onready var lives_container: MarginContainer = $Control/LivesMarginContainer

@onready var boss_hud: Control = %BossHUD
@onready var boss_hp: ProgressBar = %BossHP

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide_boss_hud()
	SignalBus.player_life_changed.connect(_update_lives)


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
