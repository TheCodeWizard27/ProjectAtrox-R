class_name CharacterCreationState
extends MainMenuState

@export var menu_control: CharacterCreationControl

func _ready():
	init_for_control(menu_control)

func enter(msg: Dictionary = {}) -> void:
	super.enter(msg)
	# TODO
