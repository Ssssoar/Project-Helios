class_name Camera extends Camera2D

@export var currently_attached_stage: Stage
@export var lerp_strength: float

func _process(_delta):
	global_position = lerp(global_position, currently_attached_stage.camera_anchor.global_position, lerp_strength)

func change_stage(stage: Stage):
	currently_attached_stage = stage
