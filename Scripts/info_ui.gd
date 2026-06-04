extends Control

@onready var title_label: Label = $Panel/TitleLabel
@onready var text_label: Label = $Panel/TextLabel

var is_open: bool = false

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	InfoUIManager.register_ui(self)

func show_message(title: String, text: String):
	title_label.text = title
	text_label.text = text
	visible = true
	is_open = true
	get_tree().paused = true

func close_message():
	visible = false
	is_open = false
	get_tree().paused = false

func _process(_delta):
	if not is_open:
		return

	if Input.is_action_just_pressed("interact") or Input.is_action_just_pressed("ui_cancel"):
		close_message()
