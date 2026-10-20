extends CanvasLayer

@onready var lives: NinePatchRect = $Control/LivesMarginContainer/TotalLives/Lives
@onready var total_lives: NinePatchRect = $Control/LivesMarginContainer/TotalLives
@onready var lives_container: MarginContainer = $Control/LivesMarginContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#hide_hud()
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
