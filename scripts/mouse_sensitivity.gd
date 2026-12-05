extends Node

const BASE_MOUSE_SENS := 0.2
@onready var mouse_sens := BASE_MOUSE_SENS

func change_mouse_sens(new_sens):
	mouse_sens = new_sens

func check_mouse_sens():
	return mouse_sens
