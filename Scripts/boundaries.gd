class_name Boundaries extends Node2D

@export var left_openable: bool
@export var right_openable: bool
@export var open: bool
@export var left_wall: Wall
@export var right_wall: Wall

func _ready() -> void:
	if open:
		open_gates()

func open_gates():
	if left_openable:
		left_wall.open = true
	if right_openable:
		right_wall.open = true


func _on_brick_detector_stage_completed() -> void:
	open_gates()
