extends CanvasLayer

@onready var textbox_container = $textboxContainer
@onready var speaker_image = $textboxContainer/Panel/MarginContainer/HBoxContainer/VBoxContainer/speakerImage
@onready var speaker = $textboxContainer/Panel/MarginContainer/HBoxContainer/VBoxContainer/speaker
@onready var label = $textboxContainer/Panel/MarginContainer/HBoxContainer/MarginContainer/text


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide_textbox()

func hide_textbox():
	textbox_container.hide()
	label.text = ""
	speaker.text = ""
