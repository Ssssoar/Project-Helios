class_name Brick extends Node2D

@export var particle: PackedScene
@export var particle_markers: Array[Marker2D]
@export var power_drop_chance: int
@export var power_scene: PackedScene
var has_been_hit_this_frame: bool
@export var laser_vulnerable: bool
@export var ball_vulnerable: bool
@export var drill_vulnerable: bool

signal was_destroyed()

func _process(_delta: float) -> void:
	has_been_hit_this_frame = false

func receive_hit():
	if !has_been_hit_this_frame:
		hit_reaction()
		has_been_hit_this_frame = true

func hit_reaction():
	destroy()

func destroy():
	try_drop_power()
	for particle_marker: Marker2D in particle_markers:
		var instanced_particle = particle.instantiate()
		instanced_particle.global_position = particle_marker.global_position
		get_tree().get_root().add_child(instanced_particle)
		(instanced_particle as CPUParticles2D).emitting = true
	queue_free()
	was_destroyed.emit()

func try_drop_power():
	if randi_range(1,power_drop_chance) == power_drop_chance:
		drop_power()

func drop_power():
	var power = power_scene.instantiate()
	if !(power is Power):
		printerr("TRIED TO DROP A NON-POWER AS A POWER (brick.gd)")
	power.global_position = global_position
	get_tree().get_root().call_deferred("add_child",power)
