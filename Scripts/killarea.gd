class_name KillArea extends Area2D

@export var ball_scene: PackedScene

func _on_body_entered(body: Node2D) -> void:
	if body is Ball:
		body.queue_free()
		get_tree().call_group("Player", "explode")
		LifeCounter.subtract_life()
