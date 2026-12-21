class_name SettingsState
extends MainMenuState

@export var menu_control: ConfigureHubMenuControl

func _ready():
	init_for_control(menu_control)
	init_back_button(menu_control.back_button_pressed)
	init_header(menu_control.header_control)
