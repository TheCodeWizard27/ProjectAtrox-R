class_name CharacterCreationControl
extends LobbyControl

@onready var header_control: HeaderControl = %HeaderControl
@onready var character_control: CharacterControl = %CharacterControl
@onready var name_input: LineEdit = %NameInput
var player_model: PlayerModel:
	get:
		return character_control.player_model

signal back_button_pressed()
signal create_character(name: String)

signal hair_option_selected(type: int)
signal height_changed(height: float)
signal width_changed(width: float)

func _on_hair_option_button_item_selected(index: int) -> void:
	hair_option_selected.emit(index)

func _on_height_slider_value_changed(value: float) -> void:
	height_changed.emit(value)

func _on_width_slider_value_changed(value: float) -> void:
	width_changed.emit(value)

func _on_back_button_pressed() -> void:
	back_button_pressed.emit()

func _on_create_button_pressed() -> void:
	create_character.emit(name_input.text)

func _on_class_option_button_item_selected(_index: int) -> void:
	pass # Replace with function body.
