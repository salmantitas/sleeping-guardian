class_name SettingsMenu
extends Node

@onready var music_slider: HSlider = %MusicSlider
@onready var sfx_slider: HSlider = %SFXSlider
@onready var ui_slider: HSlider = %UISlider
@onready var back_button: Button = %BackButton

func initialize() -> void:
	music_slider.value = AudioServer.get_bus_volume_linear(2)
	sfx_slider.value = AudioServer.get_bus_volume_linear(3)
	ui_slider.value = AudioServer.get_bus_volume_linear(4)
	
	music_slider.value_changed.connect( _on_music_slider_changed )
	sfx_slider.value_changed.connect( _on_sfx_slider_changed )
	ui_slider.value_changed.connect( _on_ui_slider_changed )

func _on_music_slider_changed(value : float) -> void:
	AudioServer.set_bus_volume_linear(2, value)
	print(AudioServer.get_bus_volume_linear(2))
	SaveManager.save_configuration()

func _on_sfx_slider_changed(value : float) -> void:
	AudioServer.set_bus_volume_linear(3, value)
	Audio.play_spatial_sound(Audio.ui_focus_audio, Vector2.ZERO)
	SaveManager.save_configuration()

func _on_ui_slider_changed(value : float) -> void:
	AudioServer.set_bus_volume_linear(4, value)
	Audio.ui_focus_change()
	SaveManager.save_configuration()
