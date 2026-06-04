extends Node3D

@export var lever_a: Node
@export var lever_b: Node

@export var led_a: Node
@export var led_b: Node
@export var led_inter: Node
@export var led_union: Node
@export var led_not_a: Node
@export var led_not_b: Node

var A: bool = false
var B: bool = false

func _ready():
	lever_a.state_changed.connect(_on_lever_a_changed)
	lever_b.state_changed.connect(_on_lever_b_changed)

	A = lever_a.is_on
	B = lever_b.is_on

	update_logic()

func _on_lever_a_changed(new_state: bool):
	A = new_state
	update_logic()

func _on_lever_b_changed(new_state: bool):
	B = new_state
	update_logic()

func update_logic():
	led_a.set_state(A)
	led_b.set_state(B)

	led_inter.set_state(A and B)
	led_union.set_state(A or B)

	led_not_a.set_state(not A)
	led_not_b.set_state(not B)
