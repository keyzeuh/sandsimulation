extends ColorRect

var velocity = Vector2.ZERO
var gravity = 500.0

func _process(delta):
	var next_pos = position + Vector2(0, 4)

	var grid_pos = Vector2i(
		int(next_pos.x / 4),
		int(next_pos.y / 4)
	)

	if World.occupied.has(grid_pos) or position.y >= 600:
		velocity = Vector2.ZERO

		var current_grid = Vector2i(
			int(position.x / 4),
			int(position.y / 4)
		)

		World.occupied[current_grid] = true
		set_process(false)
		return

	velocity.y += gravity * delta
	position += velocity * delta
