extends Control
@export var stage_num: int

func _on_brick_detector_stage_completed() -> void:
	show()
	LifeCounter.stage_complete(stage_num)
