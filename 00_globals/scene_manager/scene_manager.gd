extends CanvasLayer

signal load_scene_started
signal new_scene_ready( target_name : String, offset : Vector2 )
signal load_scene_finished
signal scene_entered (uid : String)

@onready var fade: Control = $Fade
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var current_scene_uid : String = ""

const TITLE_SCREEN_UID = "uid://dypvcjc57tj61"
const CHAPTER_DISPLAY_UID = "uid://bhli2i0di8bvg"
const CONTROLS_DISPLAY = "uid://c1rdk0074jxju"
const GAME_COMPLETE_SCREEN = "uid://c1lydgbujdcs0"

var ui_menu : Array[String] = [
	TITLE_SCREEN_UID,
	CHAPTER_DISPLAY_UID,
	CONTROLS_DISPLAY,
	GAME_COMPLETE_SCREEN
	]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fade.hide()
	await get_tree().process_frame
	load_scene_finished.emit()
	var current_scene : String = get_tree().current_scene.scene_file_path
	current_scene_uid = ResourceUID.path_to_uid(current_scene)
	scene_entered.emit(current_scene_uid)

func transition_scene( new_scene : String, target_area : String, player_offset : Vector2, dir : String) -> void:
	get_tree().paused = true
	
	load_scene_started.emit()
	
	fade.show()
	animation_player.play("start")
	
	await animation_player.animation_finished
	await get_tree().process_frame
	
	#if GameData.player:
		#GameData.player.global_position = Vector2(-10000, -10000)
	
	get_tree().change_scene_to_file(new_scene)
	current_scene_uid = ResourceUID.path_to_uid(new_scene)
	scene_entered.emit(current_scene_uid)
	
	await get_tree().scene_changed
	
	new_scene_ready.emit(target_area, player_offset)
	
	animation_player.play("end")
	await animation_player.animation_finished
	get_tree().paused = false
	load_scene_finished.emit()
	
	# If scene is a UI Menu, hide HUD. Otherwise, show HUD, save game and restore lives
	if ui_menu.has(current_scene_uid):
		PlayerHud.hide_hud()
	else:
		PlayerHud.show_hud()
		SaveManager.save_game()
		var player : Player = GameData.player
		
		while not player:
			await get_tree().process_frame
			player = GameData.player
		
		player.lives = player.max_lives
