class_name CutsceneManager
extends Node

const PLAYER = preload("uid://cji1fe3s1tpcw")
@onready var player_marker: Node2D = $"../PlayerMarker"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var camera_2d: Camera2D = $Camera2D

@export var spawns_player : bool = false 
@onready var lavender: NPC = $"../NPCs/Lavender"

var player_marker_cleaned : bool = false

var dialogues_list : Dictionary[String, DialogueInteractions]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialogues_list = {
		"intro" : %IntroDialogues,
		"entry" : %EntryDialogues
	}
	DialogueSystem.dialogue_started.connect(_dialogue_started)
	DialogueSystem.dialogue_ended.connect(_dialogue_ended)
	
	animation_player.animation_finished.connect(_on_animation_finished)
	animation_player.play("intro")

func _unhandled_input(event: InputEvent) -> void:
	if animation_player.current_animation == "":
		return
		
	if event.is_action_pressed("skip_animation"):
		animation_player.stop()
		animation_player.current_animation = ""
		end_anim_skip()

func _on_animation_finished(name : String) -> void:
	var dialogues : DialogueInteractions = dialogues_list.get(name)
	if dialogues != null:
		start_dialogue(dialogues)
	
	if name == "jump_in":
		end_anim()

func end_anim_skip() -> void:
	lavender.queue_free()
	spawn_player()
	$".".hide()

func end_anim() -> void:
	spawn_player()
	$".".hide()

func setup_lavender() -> void:
	lavender.z_index = 1
	lavender.set_collision_mask_value(1, true)
	lavender.set_collision_mask_value(2, true)
	lavender.gravity_affected = true
	lavender.global_position = Vector2(112, 244)
	await get_tree().process_frame
	lavender_run()
	lavender.process_mode = Node.PROCESS_MODE_INHERIT

func lavender_run() -> void:
	lavender.run(Vector2(168,0))
	

func spawn_player() -> void:
	if player_marker_cleaned:
		return
	
	#print(name, " ended")
		
	#await get_tree().process_frame
	
	var player : Player = PLAYER.instantiate()
	get_tree().root.add_child(player)
	player.global_position = player_marker.global_position
	GameData.player = player
	CameraController.set_camera(camera_2d)
	CameraController.reset_camera_on_player()
	#camera_2d.reparent(player)
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(camera_2d, "zoom", Vector2(2, 2), 1 )
	player_marker.queue_free()
	
	player_marker_cleaned = true
	#print("Player created")

func start_dialogue(dialogues : DialogueInteractions) -> void:
	dialogues._player_interacted("")

func _dialogue_started(anim_name : String) -> void:
	animation_player.play(anim_name)

func _dialogue_ended(anim_name : String) -> void:
	animation_player.play(anim_name)
