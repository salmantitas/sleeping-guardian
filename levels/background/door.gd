class_name Door
extends QuestItem

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func open() -> void:
	animation_player.play("opening")
	#animation_player.queue("open")
	
func close() -> void:
	animation_player.play("closed")
