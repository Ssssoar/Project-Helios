extends Control

@export var label: Label
@export var lives = 10
@export var hurt_color: Color
@export var normal_color: Color
@export var life_color: Color
@export var timer: Timer
@export var lifeTimer: Timer
@export var player_scene: PackedScene
@export var ball_scene: PackedScene
@export var game_over_screen: Control
var default_player_pos: Vector2
var default_ball_pos: Vector2
var laser_unlocked: bool
var drill_unlocked: bool
var current_stage: Stage
var num_1: bool
var num_2: bool
var num_3: bool
@export var game_complete_screen: Control

func _ready() -> void:
	update_label()
	laser_unlocked = false
	drill_unlocked = false

func _process(_delta: float) -> void:
	modulate = normal_color.lerp(hurt_color,timer.time_left*2)
	if !lifeTimer.is_stopped():
		modulate = normal_color.lerp(life_color,lifeTimer.time_left*2)

func subtract_life():
	if lives > 0:
		lives -= 1
		update_label()
		timer.start()
		spawn_player()
		spawn_ball()
	else:
		game_over_screen.show()

func spawn_player():
	var instanced_player = player_scene.instantiate()
	instanced_player.global_position = default_player_pos
	instanced_player.is_laser = laser_unlocked
	get_tree().get_root().call_deferred("add_child",instanced_player)

func spawn_ball():
	var instanced_ball = ball_scene.instantiate()
	instanced_ball.global_position = default_ball_pos
	instanced_ball.is_drill = drill_unlocked
	get_tree().get_root().call_deferred("add_child",instanced_ball)

func update_label():
	label.text = "Lives x"+str(lives)
	
func give_extra_life():
	lives += 1
	update_label()
	lifeTimer.start()
	
func change_current_stage(stage: Stage):
	current_stage = stage

func stage_complete(number):
	if number == 1:
		num_1 = true
	elif number ==2:
		num_2 = true
	elif number == 3:
		num_3 = true
	check_nums()

func check_nums():
	if num_1 && num_2 && num_3:
		game_complete_screen.show()
