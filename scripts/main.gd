#Based on Hack Club Advent day 2
extends Node

# signal restart

const obsticles_scene = preload("res://scenes/obsticle.tscn")

const SPACING = 450.0
const SPAWN_AHEAD = 1500.0
const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_obsticle_x = 900.0
var obsticle_list = []

# var score = 0 
# var highScore = 0
# var game_over = false 
# var can_restart = false 

@onready var player = $Player
@onready var borders = $Borders
# @onready var score_label = $UI/ScoreLabel 
@onready var message_label = $UI/MessageLabel 
# @onready var high_label = $UI/HighLabel

func _ready() -> void: #NEW
	player.died.connect(_on_player_died)
	#whenever the player emits "died", run the function at the bottom of this script

func _process(delta: float) -> void:
	borders.position.x = player.position.x

	#hide the "press space" message as soon as santa takes off
#	if player.started and not game_over:
#		message_label.hide()

	while next_obsticle_x < player.position.x + SPAWN_AHEAD:
		spawn_obsticle(next_obsticle_x)
		next_obsticle_x += SPACING

	if obsticle_list.size() > 0 and obsticle_list[0].position.x < player.position.x - 1000.0:
		obsticle_list.pop_front().queue_free()

	#press space to try again once we've crashed
#	if can_restart and Input.is_action_just_pressed("jump"):
#		restart.emit()
#		next_icicle_x = 900.0
#		for icicle in icicle_list:
#			icicle.queue_free()
#		icicle_list.clear()
#		score = 0 
#		score_label.text = str(score)
#		game_over = false 
#		can_restart = false 

func spawn_obsticle(x: float) -> void:
	var obsticle = obsticles_scene.instantiate()
	obsticle.position = Vector2(x, 0)
	# icicles.scored.connect(_on_scored) #NEW
	# connect each pair's "scored" signal to our function below, just like we did with the coins!
	add_child(obsticle)
	obsticle_list.append(obsticle)

# func _on_scored() -> void:
#	score += 1
#	score_label.text = str(score)
#	if score > highScore:
#		highScore = score
#		high_label.text = str(highScore)

func _on_player_died() -> void:
#	game_over = true
	message_label.text = "christmasn't :c\nPLAY AGAIN?"
	message_label.show()
#	await get_tree().create_timer(0.5).timeout
	#"await" pauses this function for half a second so you can't instantly restart
	#by accident while you're still spamming the jump button
#	can_restart = true
