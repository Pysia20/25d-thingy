extends StaticBody2D

const X_SPEED = -32.00
const Y_SPEED = -18.00
const colision_velocity = Vector2(X_SPEED, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_and_collide(colision_velocity * delta)
	
