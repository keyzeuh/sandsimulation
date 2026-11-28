extends Node2D

var pixel_scene = ColorRect

var occupied = {}

var pixel_color = Color.YELLOW

var sand_amount: int = 0

func _process(delta):
	print("Pixel amount : ", sand_amount)
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		spawn_pixel()
		sand_amount += 1

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_V:
		if pixel_color == Color.YELLOW:
			pixel_color = Color.BLUE
		else:
			pixel_color = Color.YELLOW

func spawn_pixel():
	var pixel = ColorRect.new()
	pixel.set_script(load("res://scripts/colorRect.gd"))
	pixel.color = pixel_color
	pixel.size = Vector2(4, 4)
	pixel.position = get_global_mouse_position()

	add_child(pixel)
