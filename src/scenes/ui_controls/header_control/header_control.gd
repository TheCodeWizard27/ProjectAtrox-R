extends HBoxContainer
class_name HeaderControl

@export var hide_home_button: bool
@export var current_menu_string: String

@onready var home_button: Button = $HomeButton
@onready var current_menu_button: Label = $PanelContainer/CurrentMenu

signal home_button_pressed()

func _ready() -> void:
	if(hide_home_button):
		home_button.visible = false
	current_menu_button.text = current_menu_string

func _on_home_button_pressed() -> void:
	home_button_pressed.emit()
