class_name Wall extends StaticBody2D
@export var open: bool
@export var lerp_strength: float
@export var closed_mark: Marker2D
@export var open_mark: Marker2D

func _process(_delta: float) -> void:
	var target_mark
	if open:
		target_mark = open_mark
	else:
		target_mark = closed_mark
	position.y = lerpf(position.y, target_mark.position.y,lerp_strength)
