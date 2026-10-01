@tool
class_name DialogueItem
extends Node

@export var npc_info : NPCResource
@export var start_anim : String = ""
@export var end_anim : String = ""
@export var quest_index : int = -1

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	
	check_npc_data()

func check_npc_data() -> void:
	if npc_info != null:
		return
		
	var p : Node = self
	var _checking : bool = true
	
	while _checking:
		p = p.get_parent()
		if p:
			if p is NPC and p.npc_resource:
				npc_info = p.npc_resource
				_checking = false
		else:
			_checking = false
