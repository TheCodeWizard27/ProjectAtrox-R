class_name CharacterCreationState
extends MainMenuState

@export var menu_control: CharacterCreationControl

func _ready():
	init_for_control(menu_control)
	init_header(menu_control.header_control)

func enter(msg: Dictionary = {}) -> void:
	super.enter(msg)
	# TODO

func exit() -> void:
	super.exit()
	# TODO
