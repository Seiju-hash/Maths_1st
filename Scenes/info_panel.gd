extends Node3D

@export var panel_title: String = "Logique"
@export_multiline var panel_text: String = "Les leviers A et B représentent deux propositions.

Intersection : A ∩ B signifie A et B.

Union : A ∪ B signifie A ou B.

Négation : ¬A signifie non A."

@onready var label_3d: Label3D = $Label3D

func _ready():
	add_to_group("interactable")
	label_3d.text = panel_title + "\n[E] Lire"

func interact():
	InfoUIManager.show_message(panel_title, panel_text)
