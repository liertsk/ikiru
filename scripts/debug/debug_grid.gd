extends Node2D

var grid_visible: bool = true

func _ready():
	queue_redraw()

func _process(_delta):
	if Input.is_action_just_pressed("debug_grid"):
		grid_visible = !grid_visible
		visible = grid_visible

func _draw():
	if not grid_visible:
		return

	for x in range(0, 1152, 32):
		draw_line(Vector2(x, 0), Vector2(x, 648), Color.WHITE, 1.0)

	for y in range(0, 648, 32):
		draw_line(Vector2(0, y), Vector2(1152, y), Color.WHITE, 1.0)
