class_name Laser extends Area2D

@export var speed: float

func _process(delta: float) -> void:
	position.y -= speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body is Brick:
		if (body as Brick).laser_vulnerable:
			(body as Brick).receive_hit()
		queue_free()
