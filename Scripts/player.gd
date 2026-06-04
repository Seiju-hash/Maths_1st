extends CharacterBody3D

@export var speed: float = 5.0

@onready var interaction_area: Area3D = $InteractionArea

var nearby_interactables: Array[Node] = []

func _ready():
	interaction_area.area_entered.connect(_on_interaction_area_entered)
	interaction_area.area_exited.connect(_on_interaction_area_exited)

func _physics_process(_delta):
	var input_vector = Vector2.ZERO

	if Input.is_action_pressed("move_forward"):
		input_vector.y -= 1
	if Input.is_action_pressed("move_backward"):
		input_vector.y += 1
	if Input.is_action_pressed("move_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("move_right"):
		input_vector.x += 1

	input_vector = input_vector.normalized()

	var direction = Vector3(input_vector.x, 0, input_vector.y)

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

	move_and_slide()

	if direction.length() > 0.1:
		look_at(global_position + direction, Vector3.UP)

	if Input.is_action_just_pressed("interact"):
		try_interact()

func _on_interaction_area_entered(area: Area3D):
	print("Area détectée : ", area.name)

	var interactable = find_interactable_parent(area)

	if interactable != null and not nearby_interactables.has(interactable):
		nearby_interactables.append(interactable)
		print("Objet interactif proche : ", interactable.name)

func _on_interaction_area_exited(area: Area3D):
	var interactable = find_interactable_parent(area)

	if interactable != null:
		nearby_interactables.erase(interactable)
		print("Objet interactif quitté : ", interactable.name)

func try_interact():
	if nearby_interactables.is_empty():
		print("Aucun objet interactif proche")
		return

	var closest = get_closest_interactable()

	if closest != null:
		closest.interact()

func get_closest_interactable() -> Node:
	var closest: Node = null
	var closest_distance := INF

	for interactable in nearby_interactables:
		if not is_instance_valid(interactable):
			continue

		var distance = global_position.distance_to(interactable.global_position)

		if distance < closest_distance:
			closest_distance = distance
			closest = interactable

	return closest

func find_interactable_parent(node: Node) -> Node:
	var current_node = node

	while current_node != null:
		if current_node.is_in_group("interactable") and current_node.has_method("interact"):
			return current_node

		current_node = current_node.get_parent()

	return null
