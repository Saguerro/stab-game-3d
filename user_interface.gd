extends Control

#signals for pausing and unpausing
signal pause
signal unpause

@onready var main_menu  = $menus/main_menu
@onready var settings_menu = $menus/settings_menu
@onready var pause_menu = $menus/pause_menu
@onready var level_select = $menus/level_select
@onready var button_sound = $menus/button_sound

var loaded_level

func load_config():
	var config = ConfigFile.new()
	var err = config.load("user://config.cfg")
	if err != OK:
		print("config file load error")
		return

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(get_tree().current_scene.name)
	if get_tree().current_scene.name == "menu_background":
		
		switch_menu(main_menu)
	
	get_window().size = Vector2(1920, 1080)
	get_window().set_content_scale_size(Vector2(1920, 1080))
	load_config()
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), true)
	await get_tree().create_timer(.1).timeout
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), false)

func _unhandled_input(event):
	if !main_menu.is_visible() && !settings_menu.is_visible() && !level_select.is_visible() && !pause_menu.is_visible() && Input.is_action_just_pressed("pause"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		pause_menu.show()
		get_tree().paused = true
		print("pause shown")
	elif pause_menu.is_visible() && Input.is_action_just_pressed("escape"):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		pause_menu.hide()
		get_tree().paused = false
		print("pause hidden")

func load_level(level):
	get_tree().change_scene_to_file(level)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_request_menu_switch(target_menu):
	print("switch request received")
	switch_menu(target_menu)

func switch_menu(menu_name) -> void:
	main_menu.hide()
	settings_menu.hide()
	pause_menu.hide()
	level_select.hide()
	
	menu_name.show()
