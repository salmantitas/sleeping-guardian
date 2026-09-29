class_name CutsceneManager
extends Node

const PLAYER = preload("uid://cji1fe3s1tpcw")
@onready var player_marker: Node2D = $"../PlayerMarker"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var camera_2d: Camera2D = $Camera2D

@export var spawns_player : bool = false 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.animation_finished.connect(_on_animation_finished)
	animation_player.play("intro")

func _unhandled_input(event: InputEvent) -> void:
	if animation_player.current_animation == "":
		return
		
	if event.is_action_pressed("action") or event.is_action_pressed("ui_accept"):
		end_anim()
		animation_player.stop()
		animation_player.current_animation = ""

func _on_animation_finished(name : String) -> void:
	if name == "intro":
		end_anim()


func end_anim() -> void:
	spawn_player()
	$".".hide()

func spawn_player() -> void:
	#print(name, " ended")
		
	#await get_tree().process_frame
	
	var player : Player = PLAYER.instantiate()
	get_tree().root.add_child(player)
	player.global_position = player_marker.global_position
	CameraController.set_camera(camera_2d)
	GameData.player = player
	camera_2d.reparent(player)
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(camera_2d, "zoom", Vector2(2, 2), 1 )
	player_marker.queue_free()
	#print("Player created")
