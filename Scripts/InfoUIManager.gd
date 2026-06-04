extends Node

var ui: Control = null

func register_ui(new_ui: Control):
	ui = new_ui

func show_message(title: String, text: String):
	if ui != null:
		ui.show_message(title, text)
	else:
		print("InfoUI non enregistrée")
