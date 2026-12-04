extends CharacterBody3D

#model part vars
@onready var eyes := $model/head/eyes
@onready var head: Node3D = $model/head
@onready var footstep_sound := $sounds/footstep_sound
@onready var collision_box := $collision_box

#speed vars
@export var walking_speed := 5.0
@export var sprint_speed := 10.0
@export var jump_velocity := 4.5
@export var crouch_speed := 2.5
@export var lerp_speed = 10

#headbob vars
@export var headbob_frequency := 2
@export var headbob_amplitude := .04
var headbob_time := 0.0
var footstep_can_play := true
var footstep_landed : bool

#part vars
var collision_scale := 1.0
var crouching := false
var walking := true
var sprinting := false
var stand_head_height := 1.5
var crouch_head_height := 1.125
var stand_height := 2.0
var crouch_height := 1.5

func _input(event):
	#mouse looking logic
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity.check_mouse_sens()))
		head.rotate_x(deg_to_rad(-event.relative.y * mouse_sensitivity.check_mouse_sens()))
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-89), deg_to_rad(89))
	
	if event.is_action_pressed("escape"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

	#headbob func
func headbob(headbob_time):
	var headbob_position = Vector3.ZERO
	headbob_position.y = sin(headbob_time * headbob_frequency) * headbob_amplitude
	headbob_position.x = cos(headbob_time * headbob_frequency / 2) * headbob_amplitude
	
	var footstep_threshold = -headbob_amplitude + .002
	if headbob_position.y > footstep_threshold:
		footstep_can_play = true
	elif headbob_position.y < footstep_threshold and footstep_can_play:
		footstep_can_play = false
		footstep_sound.play()
	
	return headbob_position

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += (get_gravity() * 1.5) * delta

	#handle crouching
	if Input.is_action_pressed("crouch"):
		crouching = true
		collision_box.shape.height = lerp(collision_box.shape.height, crouch_height, lerp_speed * delta)
		head.position.y = lerp(head.position.y, crouch_head_height, lerp_speed * delta)
		print(collision_box.shape.height)
		#rounds the collision size and camera height
		if (collision_box.shape.height - crouch_height) < .005:
			collision_box.shape.height = crouch_height
		if (head.position.y - crouch_head_height) < .005:
			head.position.y = crouch_head_height
	else:
		crouching = false
		collision_box.shape.height = lerp(collision_box.shape.height, stand_height, lerp_speed * delta)
		head.position.y = lerp(head.position.y, stand_head_height, lerp_speed * delta)
		print(collision_box.shape.height)
		#rounds the collision size and camera height
		if (collision_box.shape.height - stand_height) > -.005:
			collision_box.shape.height = stand_height
		if (head.position.y - stand_head_height) > -.005:
			head.position.y = stand_head_height

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		footstep_sound.play()
		velocity.y = jump_velocity
	
	#handle headbob
	headbob_time += delta * velocity.length() * float(is_on_floor())
	eyes.transform.origin = headbob(headbob_time)
	
	# Get the input direction and handle the movement/deceleration.
	# Also handles whether or not sprinting is happening.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		if !Input.is_action_pressed("sprint") || crouching:
			velocity.x = direction.x * walking_speed
			velocity.z = direction.z * walking_speed
			walking = true
		elif crouching:
			velocity.x = direction.x * crouch_speed
			velocity.z = direction.z * crouch_speed
		else:
			velocity.x = direction.x * sprint_speed
			velocity.z = direction.z * sprint_speed
			sprinting = true
	else:
		velocity.x = move_toward(velocity.x, 0, walking_speed)
		velocity.z = move_toward(velocity.z, 0, walking_speed)

	move_and_slide()
