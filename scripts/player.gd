extends CharacterBody2D

signal died

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var alive = true


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor() and alive:
		velocity.y = JUMP_VELOCITY

	move_and_slide()

	#on death
	if (get_slide_collision_count() > 1) or (get_slide_collision_count() > 0 and !is_on_floor()):
		die()
	
	if (get_slide_collision_count() > 0):
		print("test1")
	
	if (get_slide_collision_count() > 0 and !is_on_floor()):
		print("test2")

func die() -> void:
	alive = false
	died.emit()
	print("test")
