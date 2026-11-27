class_name SettingsMenu
extends Control

@onready var buttons_container: VBoxContainer = $ButtonsContainer
@onready var audio_button: Button = $ButtonsContainer/AudioButton
@onready var controls_button: Button = $ButtonsContainer/ControlsButton
@onready var settings_back_button: Button = $ButtonsContainer/SettingsBackButton

@onready var audio_menu: VBoxContainer = $AudioMenu
@onready var controls_menu: ControlsScheme = $ControlsScheme

@onready var music_slider: HSlider = %MusicSlider
@onready var sfx_slider: HSlider = %SFXSlider
@onready var ui_slider: HSlider = %UISlider

@onready var back_button: Button = $ButtonsContainer/SettingsBackButton
@onready var audio_back_button: Button = %AudioBackButton

func _ready() -> void:
	audio_button.pressed.connect(_on_audio_button_pressed)
	controls_button.pressed.connect(_on_controls_button_pressed)
	
	audio_back_button.pressed.connect(show_settings_menu)
	controls_menu.back_button.pressed.connect(show_settings_menu)
	
	_initialize_audio()
	show_settings_menu()

func _initialize_audio() -> void:
	music_slider.value = AudioServer.get_bus_volume_linear(2)
	sfx_slider.value = AudioServer.get_bus_volume_linear(3)
	ui_slider.value = AudioServer.get_bus_volume_linear(4)
	
	music_slider.value_changed.connect( _on_music_slider_changed )
	sfx_slider.value_changed.connect( _on_sfx_slider_changed )
	ui_slider.value_changed.connect( _on_ui_slider_changed )

func show_menu() -> void:
	visible = true
	audio_button.grab_focus()

func show_settings_menu() -> void:
	buttons_container.show()
	audio_menu.hide()
	controls_menu.hide()
	audio_button.grab_focus()
	
	SignalBus.menu_changed.emit(back_button)

func _on_audio_button_pressed() -> void:
	buttons_container.hide()
	audio_menu.show()
	controls_menu.hide()
	
	music_slider.grab_focus()
	
	SignalBus.menu_changed.emit(audio_back_button)
	

func _on_controls_button_pressed() -> void:
	buttons_container.hide()
	audio_menu.hide()
	controls_menu.show_menu()
	
	SignalBus.menu_changed.emit(controls_menu.back_button)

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
