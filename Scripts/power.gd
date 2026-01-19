class_name Power extends Area2D

@export var fall_speed: float
@export var power: String

func _process(delta: float) -> void:
	position.y = position.y + fall_speed * delta


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.get_power(power)
		destroy()

func destroy():
	queue_free()
