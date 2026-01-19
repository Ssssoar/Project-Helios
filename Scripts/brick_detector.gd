class_name BrickDetector extends Area2D

var brick_ammount: int
var bricks_registered: bool

signal stage_completed()

func _ready():
	bricks_registered = false
	brick_ammount = 0

func _process(_delta):
	if !bricks_registered:
		register_bricks()
		bricks_registered = true
	#if Input.is_action_just_pressed("DEBUG"):
		#stage_completed.emit()

func register_bricks():
	for body in get_overlapping_bodies():
		if body is Brick:
			brick_ammount += 1
			body.was_destroyed.connect(on_brick_was_destroyed)

func on_brick_was_destroyed():
	brick_ammount -= 1
	if brick_ammount == 0:
		stage_completed.emit()
