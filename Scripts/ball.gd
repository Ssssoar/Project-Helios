class_name Ball extends CharacterBody2D

@export var slow_speed: float
@export var fast_speed: float
@export var particle: PackedScene
var direction: Vector2 ##always normalized
var frozen: bool
var has_bounced_once: bool
var unreactive: bool
var is_drill: bool

func _ready() -> void:
	unreactive = true
	has_bounced_once = false
	direction = Vector2(0.0,1.0)
	frozen = true
	LifeCounter.default_ball_pos = global_position
	if is_drill:
		get_drill()

func _physics_process(_delta: float) -> void:
	if frozen:
		if Input.is_action_just_pressed("action") && !unreactive:
			frozen = false
		return
	var speed: float
	if has_bounced_once:
		speed = fast_speed
	else:
		speed = slow_speed
	velocity = direction * speed
	move_and_slide()
	collision_processing()

func collision_processing():
	var collision_count = get_slide_collision_count()
	var has_collided_with_player = false
	var candidate_direction = direction
	if collision_count > 0:
		var instanced_particle = particle.instantiate()
		instanced_particle.global_position = global_position
		get_tree().get_root().add_child(instanced_particle)
		(instanced_particle as CPUParticles2D).emitting = true
	for i in collision_count:
		if !has_collided_with_player:
			var collision = get_slide_collision(i)
			var collider = collision.get_collider()
			if collider is Player:
				var player = collider as Player
				has_collided_with_player = true
				candidate_direction = player._get_bounce_direction(global_position.x)
				has_bounced_once = true
			else:
				var deny_bounce = false
				if collider is Brick:
					var brick = collider as Brick
					if !is_drill:
						if brick.ball_vulnerable:
							brick.receive_hit()
					else:
						if brick.drill_vulnerable:
							brick.receive_hit()
							deny_bounce = true
				if !deny_bounce:
					var reflection_line = collision.get_normal().rotated(deg_to_rad(90))
					candidate_direction = direction.reflect(reflection_line)
					has_bounced_once = true
	direction = candidate_direction

func _on_timer_timeout() -> void:
	unreactive = false

func change_stage(stage: Stage):
	frozen = true
	has_bounced_once = false
	global_position = stage.ball_position.global_position
	direction = Vector2.DOWN
	
func get_drill():
	modulate = Color.BLUE
	is_drill = true
	LifeCounter.drill_unlocked = true
