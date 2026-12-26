extends StaticBody2D

@onready var sprite = $Sprite2D

signal died

const X_SPEED = -32.00
const Y_SPEED = -18.00
const colision_velocity = Vector2(X_SPEED, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var collision_info = move_and_collide(colision_velocity * delta)
	sprite.position.x = X_SPEED * delta
	sprite.position.y += Y_SPEED * delta

	if (collision_info):
		die()
		print("test")

func die() -> void:
	died.emit()
