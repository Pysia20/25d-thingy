extends StaticBody2D

@onready var sprite = $Sprite2D

signal died

signal scored

const X_SPEED = -175
const Y_SPEED = -101
const colision_velocity = Vector2(X_SPEED, 0)

var alive = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if alive:
		var collision_info = move_and_collide(colision_velocity * delta)
		sprite.position.x = X_SPEED * delta
		sprite.position.y += Y_SPEED * delta
		
		if position.x < 10 and z_index != 0:
			z_index = 0
			scored.emit()

		if (collision_info):
			die()
			print("test")

func die() -> void:
	died.emit()


func _on_died() -> void:
	alive = false
