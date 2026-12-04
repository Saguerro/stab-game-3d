extends Button

@export var target_menu : Node
signal request_menu_switch(target)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	request_menu_switch.emit(target_menu)
