extends LobbyControl
class_name MainMenuControl

@onready var header_control: HeaderControl = %HeaderControl
@onready var character_option_button: OptionButton = %CharacterOptionButton

signal select_lobby_button_pressed()
signal create_lobby_button_pressed()
signal play_offline_button_pressed()
signal settings_button_pressed()

signal new_character_button_pressed()

func _on_select_lobby_button_pressed() -> void:
	select_lobby_button_pressed.emit()

func _on_create_lobby_button_pressed() -> void:
	create_lobby_button_pressed.emit()

func _on_play_offline_button_pressed() -> void:
	play_offline_button_pressed.emit()

func _on_settings_button_pressed() -> void:
	settings_button_pressed.emit()

func _on_new_character_button_pressed() -> void:
	new_character_button_pressed.emit()

func update_character_option_button(characters: Array[StoredPlayerStatus]) -> void:
	character_option_button.clear()
	
	for character in characters:
		character_option_button.add_item(character.name)
