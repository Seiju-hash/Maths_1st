extends Node3D

@export var lever_a: Node
@export var lever_b: Node
@export var validation_led: Node
@export var puzzle_door: Node

var A: bool = false
var B: bool = false
var puzzle_solved: bool = false

func _ready():
	lever_a.state_changed.connect(_on_lever_a_changed)
	lever_b.state_changed.connect(_on_lever_b_changed)

	A = lever_a.is_on
	B = lever_b.is_on

	update_puzzle()

func _on_lever_a_changed(new_state: bool):
	A = new_state
	update_puzzle()

func _on_lever_b_changed(new_state: bool):
	B = new_state
	update_puzzle()

func update_puzzle():
	var condition_valid = A and not B

	validation_led.set_state(condition_valid)

	if condition_valid and not puzzle_solved:
		puzzle_solved = true
		puzzle_door.open()
