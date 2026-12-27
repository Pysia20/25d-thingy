extends StaticBody2D

@onready var sprite = $Sprite2D
@onready var gift = $Sprite2D2

signal died

signal scored

const X_SPEED = -462.0
const Y_SPEED = -300.0
const colision_velocity = Vector2(X_SPEED, 0)

var alive = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if alive:
		var collision_info = move_and_collide(colision_velocity * delta)
		sprite.position.x = X_SPEED * delta
		sprite.position.y += Y_SPEED * delta
		
		gift.position = sprite.position + Vector2(60, -60 + (sin(gift.position.y / 18) * 12))
		
		if position.x < 50 and z_index != 0:
			z_index = 0
			scored.emit()
			gift.offset.x = -1000

		if (collision_info):
			die()
			print("test")

func die() -> void:
	died.emit()


func _on_died() -> void:
	alive = false
