extends Node3D

signal state_changed(new_state: bool)

@export var is_on: bool = false
@export var lever_name: String = "A"

@export var animation_on_name: String = "toggle-on"
@export var animation_off_name: String = "toggle-off"

var animation_player: AnimationPlayer = null

func _ready():
	add_to_group("interactable")
	
	animation_player = find_animation_player(self)
	

	if animation_player == null:
		print("Aucun AnimationPlayer trouvé dans le levier")
	else:
		print("AnimationPlayer trouvé : ", animation_player.name)
		print("Animations disponibles : ", animation_player.get_animation_list())

func interact():
	is_on = !is_on

	if animation_player == null:
		print("Impossible de jouer l'animation : AnimationPlayer introuvable")
	else:
		var anim_name = animation_on_name if is_on else animation_off_name
		play_lever_animation(anim_name)

	state_changed.emit(is_on)

func play_lever_animation(animation_name: String):
	if not animation_player.has_animation(animation_name):
		print("Animation introuvable : ", animation_name)
		print("Animations disponibles : ", animation_player.get_animation_list())
		return

	animation_player.play(animation_name)

func find_animation_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node

	for child in node.get_children():
		var found = find_animation_player(child)
		if found != null:
			return found

	return null
