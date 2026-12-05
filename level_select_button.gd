extends Button

@export var target_level : PackedScene

signal request_level_load(target)

@onready var button_sound = $AudioStreamPlayer

func _on_pressed() -> void:
	button_sound.play()
	print("level load request sent")
	request_level_load.emit(target_level)
