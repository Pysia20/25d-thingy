#Based on Hack Club Advent day 2
extends Node

const obsticles_scene = preload("res://scenes/obsticle.tscn")

var obsticle_list = []

var score = 0 
var highScore = 0
var game_over = false 
var can_restart = false 

@onready var player = $Player
@onready var borders = $Borders
@onready var paralax = $Parallax2D
@onready var score_label = $UI/ScoreLabel 
@onready var message_label = $UI/MessageLabel 
@onready var high_label = $UI/HighLabel
@onready var particles = $CPUParticles2D
@onready var panel = $UI/Panel2

func _process(delta: float) -> void:
	borders.position.x = player.position.x

	if obsticle_list.size() < 1:
		spawn_obsticle(950.0)

	if obsticle_list.size() > 0 and obsticle_list[0].position.x < player.position.x - 400.0:
		obsticle_list.pop_front().queue_free()

	#press space to try again once we've crashed
	if can_restart and Input.is_action_just_pressed("jump"):
		for obs in obsticle_list:
			obs.queue_free()
		obsticle_list.clear()
		score = 0 
		score_label.text = str(score)
		game_over = false 
		can_restart = false
		message_label.hide()
		panel.hide()
		paralax.autoscroll.x = -462.0
		paralax.autoscroll.y = -300.0
		particles.restart()
		particles.speed_scale = 1
		player.restart()

func spawn_obsticle(x: float) -> void:
	var obsticle = obsticles_scene.instantiate()
	obsticle.position = Vector2(x, 0)
	obsticle.died.connect(_on_player_died)
	obsticle.scored.connect(_on_scored)
	add_child(obsticle)
	obsticle_list.append(obsticle)

func _on_scored() -> void:
	score += 1
	score_label.text = str(score)
	if score > highScore:
		highScore = score
		high_label.text = str(highScore)

func _on_player_died() -> void:
	particles.speed_scale = 0
	game_over = true
	paralax.autoscroll.x = 0
	paralax.autoscroll.y = 0
	player.die()
	message_label.text = "christmasn't :c\nPLAY AGAIN?"
	panel.show()
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	can_restart = true
