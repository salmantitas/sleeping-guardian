@tool

class_name DialoguePortrait
extends Sprite2D

var blink : bool = false : set = _set_blink
var open_mouth : bool = false : set = _set_mouth
var mouth_open_frames : int = 0
var audio_pitch_base : float = 1.0

@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	DialogueSystem.letter_added.connect(_check_mouth_open)

func update_portrait() -> void:
	if open_mouth:
		frame = 1
	else:
		frame = 0

func _check_mouth_open(letter : String) -> void:
	if 'aeiouy1234567890'.contains(letter):
		open_mouth = true
		mouth_open_frames += 3
		audio_stream_player.pitch_scale = randf_range(audio_pitch_base - 0.04, audio_pitch_base + 0.04)
		#audio_stream_player.play()
		
	elif '.,!?'.contains(letter):
		mouth_open_frames = 0
		audio_stream_player.pitch_scale = audio_pitch_base - 0.1
		#audio_stream_player.play()
		
	if mouth_open_frames > 0:
		mouth_open_frames -= 1
	
	
	if mouth_open_frames == 0:
		if open_mouth:
			audio_stream_player.pitch_scale = randf_range(audio_pitch_base - 0.08, audio_pitch_base + 0.02)
			#audio_stream_player.play()
		open_mouth = false 

func _set_blink(value : bool) -> void:
	blink = value

func _set_mouth(value : bool) -> void:
	if open_mouth != value:
		open_mouth = value
		update_portrait()
