class_name NPC
extends CharacterBody2D

var direction : Vector2

@onready var sprite_2d: Sprite2D = $Sprite2D

var npc_resource : NPCResource

func _ready() -> void:
	setup_npc()
	if Engine.is_editor_hint():
		return
	gather_interactibles()
	#behavior
#
#func _on_area_entered(_area : Area2D) -> void:
	#SignalBus.input_hint_changed.emit("E")
#
#func _on_area_exited(_area : Area2D) -> void:
	#SignalBus.input_hint_changed.emit("")

func setup_npc() -> void:
	pass

func gather_interactibles() -> void:
	for c in get_children():
		if c is DialogueInteractions:
			c.player_interacted.connect(_on_player_interacted)
			c.finished.connect(_on_interaction_finished)
			
func _on_player_interacted() -> void:
	update_direction( GameData.player.global_position)
	#state
	#velocity
	#animation
	#behavior = false
	
func _on_interaction_finished() -> void:
	pass
	#state
	#animation
	#behavior = true
	#behavior

func update_direction(target_vector : Vector2) -> void:
	direction = global_position.direction_to(target_vector)
	
	if direction.x > 0:
		sprite_2d.flip_h = false
	elif direction.x < 0:
		sprite_2d.flip_h = true
