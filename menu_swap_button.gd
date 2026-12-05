extends Button

@export var target_menu : Node

signal request_menu_switch(target)

@onready var button_sound = $AudioStreamPlayer

func _on_pressed() -> void:
	button_sound.play()
	request_menu_switch.emit(target_menu)
