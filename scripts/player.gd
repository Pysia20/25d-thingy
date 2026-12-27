extends CharacterBody2D

@onready var particles = $CPUParticles2D

const JUMP_VELOCITY = -500.0

var alive = true


func _physics_process(delta: float) -> void:
	if alive:
		if not is_on_floor():
			velocity += get_gravity() * delta
			particles.emitting = false
		else:
			particles.emitting = true

		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor() and alive:
			velocity.y = JUMP_VELOCITY

		move_and_slide()

func die() -> void:
	alive = false
	particles.speed_scale = 0
	
func restart() -> void:
	alive = true
	particles.speed_scale = 1
	particles.restart()
