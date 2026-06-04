extends Node3D

@onready var mesh: MeshInstance3D = $MeshInstance3D
@onready var light: OmniLight3D = $OmniLight3D

var green_material := StandardMaterial3D.new()
var red_material := StandardMaterial3D.new()

func _ready():
	green_material.albedo_color = Color(0.0, 1.0, 0.0)
	green_material.emission_enabled = true
	green_material.emission = Color(0.0, 1.0, 0.0)
	green_material.emission_energy_multiplier = 1.5

	red_material.albedo_color = Color(1.0, 0.0, 0.0)
	red_material.emission_enabled = true
	red_material.emission = Color(1.0, 0.0, 0.0)
	red_material.emission_energy_multiplier = 1.5

	set_state(false)

func set_state(value: bool):
	if value:
		mesh.material_override = green_material
		light.light_color = Color(0.0, 1.0, 0.0)
	else:
		mesh.material_override = red_material
		light.light_color = Color(1.0, 0.0, 0.0)
