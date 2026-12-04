extends CenterContainer

@export var dot_radius := 2.0
@export var base_dot_color := Color.WHITE
@export var highlight_enemy_dot_color := Color.RED
@export var highlight_dot_color := Color.BLUE

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	queue_redraw()

func _draw():
	draw_circle(Vector2(0,0), dot_radius, base_dot_color)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
