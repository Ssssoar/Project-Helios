class_name Stage extends Node2D

@export var camera_anchor: Marker2D
@export var ball_position: Marker2D

func enter_stage():
	if LifeCounter.current_stage != self:
		LifeCounter.current_stage = self
		get_tree().call_group("Camera", "change_stage", self)
		get_tree().call_group("Ball", "change_stage", self)

func _on_enter_trigger_body_entered(body: Node2D) -> void:
	if body is Player:
		enter_stage()


func _on_enter_trigger_2_body_entered(body: Node2D) -> void:
	if body is Player:
		enter_stage()


func _on_enter_trigger_3_body_entered(body: Node2D) -> void:
	if body is Player:
		enter_stage()
