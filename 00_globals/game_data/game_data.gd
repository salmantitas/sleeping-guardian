extends Node

var current_chapter : int = 0
var chapters_dictionary : Dictionary

var player : Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	chapters_dictionary = {
		1 : "uid://rwsyx4kgo5hu"
	}

func get_next_scene_uid() -> String:
	return chapters_dictionary.get(current_chapter)

#func get_player() -> Player:
	#while not player:
		#await get_tree().process_frame
	#
	#return player
