class_name CharacterCreationControl
extends LobbyControl

@onready var header_control: HeaderControl = %HeaderControl

signal hair_option_selected(type: int)
signal height_changed(height: float)
signal width_changed(width: float)

func _on_hair_option_button_item_selected(index: int) -> void:
	hair_option_selected.emit(index)

func _on_height_slider_value_changed(value: float) -> void:
	height_changed.emit(value)

func _on_width_slider_value_changed(value: float) -> void:
	width_changed.emit(value)
