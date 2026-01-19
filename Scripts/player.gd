class_name Player extends CharacterBody2D

@export var left_marker: Marker2D
@export var right_marker: Marker2D
@export var speed: float
@export var minimum_angle: Vector2
@export var particle: PackedScene
@export var is_laser: bool
@export var laser_scene: PackedScene
@export var laser_sprite: Sprite2D

var y_locked: bool
var starting_y: float

func _ready():
	starting_y = global_position.y
	minimum_angle = minimum_angle.normalized()
	y_locked = true
	LifeCounter.default_player_pos = global_position
	position.y = position.y + 200
	if is_laser:
		get_laser()

func _physics_process(_delta: float) -> void:
	velocity.x = 0
	if Input.is_action_pressed("left"):
		velocity.x = -speed
	if Input.is_action_pressed("right"):
		velocity.x = +speed 
	if Input.is_action_just_pressed("action") && is_laser:
		create_laser()
	if Input.is_action_just_pressed("DEBUG"):
		get_laser()
		get_tree().call_group("Ball","get_drill")
		pass
	move_and_slide()
	if !y_locked:
		global_position.y = lerp(global_position.y,starting_y,0.1)

func _get_bounce_direction(ball_global_x_pos) -> Vector2 :
	var relative_position = inverse_lerp(left_marker.global_position.x,right_marker.global_position.x,ball_global_x_pos)
	relative_position = clamp(relative_position, 0.0, 1.0)
	var angle = minimum_angle.angle()
	var reflected_angle = minimum_angle.reflect(Vector2.UP).angle()
	var angle_to_rotate = lerp(angle,reflected_angle,relative_position)
	return Vector2.RIGHT.rotated(angle_to_rotate)

func explode():
	self.queue_free()
	spawn_particle_at(left_marker.global_position)
	spawn_particle_at(right_marker.global_position)
	spawn_particle_at(global_position)

func spawn_particle_at(given_position):
	var instanced_particle = particle.instantiate()
	instanced_particle.global_position = given_position
	get_tree().get_root().add_child(instanced_particle)
	(instanced_particle as CPUParticles2D).emitting = true

func get_power(power_name):
	if power_name == "ExtraLife":
		LifeCounter.give_extra_life()
	elif power_name == "Laser":
		get_laser()
	elif power_name == "Drill":
		get_tree().call_group("Ball","get_drill")

func _on_timer_timeout() -> void:
	y_locked = false

func create_laser():
	var instantiated_laser = laser_scene.instantiate()
	instantiated_laser.global_position = global_position
	get_tree().get_root().add_child(instantiated_laser)

func get_laser():
	modulate = Color.RED
	is_laser = true
	laser_sprite.show()
	LifeCounter.laser_unlocked = true
