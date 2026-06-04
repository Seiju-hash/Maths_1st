extends Node3D

@export var target: Node3D
@export var follow_speed: float = 5.0

func _process(delta):
	if target == null:
		return

	global_position = global_position.lerp(target.global_position, follow_speed * delta)
