class_name CharacterCreationState
extends MainMenuState

@export var menu_control: CharacterCreationControl

func _ready():
	init_for_control(menu_control)
	init_header(menu_control.header_control)
	init_back_button(menu_control.back_button_pressed)

func enter(msg: Dictionary = {}) -> void:
	super.enter(msg)
	menu_control.hair_option_selected.connect(_on_hair_option_selected)
	menu_control.height_changed.connect(_on_height_changed)
	menu_control.width_changed.connect(_on_width_changed)
	menu_control.create_character.connect(_on_create_character)

func exit() -> void:
	super.exit()
	menu_control.hair_option_selected.disconnect(_on_hair_option_selected)
	menu_control.height_changed.disconnect(_on_height_changed)
	menu_control.width_changed.disconnect(_on_width_changed)
	menu_control.create_character.disconnect(_on_create_character)

func _on_hair_option_selected(option: int) -> void:
	menu_control.player_model.set_hair_type(option)

func _on_height_changed(height: float) -> void:
	menu_control.player_model.set_height(height)

func _on_width_changed(width: float) -> void:
	menu_control.player_model.set_width(width)

func _on_create_character(p_name: String) -> void:
	var new_character = StoredPlayerStatus.new()
	new_character.name = p_name
	SaveHelper.save_new_character(new_character)
	
	transition_state_result = StateResult.transition_to(MainMenuState.MAIN_MENU)
