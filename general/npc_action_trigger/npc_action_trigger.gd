class_name NPCActionTrigger
extends Area2D

var action : NPCAction
var clear_npc : bool = false
@export var npc : NPC

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
	for c in get_children():
		if c is NPCAction:
			action = c
#
func _on_body_entered(b : Node2D) -> void:	
	if not npc:
		npc = b
		clear_npc = true
	else:
		if b != npc:
			return
	
	while not npc.is_on_floor():
		await get_tree().process_frame
	
	perform_action()

func perform_action() -> void:
	action.play(npc)
	
	if clear_npc:
		npc = null
		clear_npc = false
