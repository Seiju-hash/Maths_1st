extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var is_open: bool = false

func open():
	if is_open:
		return

	is_open = true
	animation_player.play("open")
