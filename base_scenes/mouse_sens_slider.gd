extends HSlider

func _ready() -> void:
	value = 1
	mouse_sensitivity.change_mouse_sens(mouse_sensitivity.BASE_MOUSE_SENS * value)
	$mouse_sens_label.text = "Mouse Sensitivity: " + str(value)


func _on_value_changed(set_value: float) -> void:
	mouse_sensitivity.change_mouse_sens(mouse_sensitivity.BASE_MOUSE_SENS * value)
	$mouse_sens_label.text = "Mouse Sensitivity: " + str(set_value)
