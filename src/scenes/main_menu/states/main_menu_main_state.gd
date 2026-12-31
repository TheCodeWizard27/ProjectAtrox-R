class_name MainMenuMainState
extends MainMenuState

@export var menu_control: MainMenuControl

func _ready():
	init_for_control(menu_control)
	init_header(menu_control.header_control)

func enter(msg: Dictionary = {}) -> void:
	super.enter(msg)
	menu_control.select_lobby_button_pressed.connect(navigate_to.bind(MainMenuState.SELECT_LOBBY))
	menu_control.create_lobby_button_pressed.connect(navigate_to.bind(MainMenuState.CREATE_LOBBY))
	menu_control.play_offline_button_pressed.connect(_on_play_offline_button_pressed)
	menu_control.settings_button_pressed.connect(navigate_to.bind(MainMenuState.SETTINGS))
	menu_control.new_character_button_pressed.connect(navigate_to.bind(MainMenuState.NEW_CHARACTER))
	load_characters()

func exit() -> void:
	super.exit()
	menu_control.select_lobby_button_pressed.disconnect(navigate_to)
	menu_control.create_lobby_button_pressed.disconnect(navigate_to)
	menu_control.play_offline_button_pressed.disconnect(_on_play_offline_button_pressed)
	menu_control.settings_button_pressed.disconnect(navigate_to)
	menu_control.new_character_button_pressed.disconnect(navigate_to.bind(MainMenuState.NEW_CHARACTER))

func navigate_to(next_state: NodePath) -> void:
	transition_state_result = StateResult.transition_to(next_state)

func _on_play_offline_button_pressed() -> void:
	Events.scene_change_requested.emit(Locations.location_table.get(Locations.LocationEnum.HUB).path, {})

func load_characters() -> void:
	var characters = SaveHelper.load_characters()
	menu_control.update_character_option_button(characters)
