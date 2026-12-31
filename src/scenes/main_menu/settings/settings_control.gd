extends LobbyControl
class_name ConfigureHubMenuControl

signal back_button_pressed()

@onready var header_control: HeaderControl = %HeaderControl
@onready var host_address_input: LineEdit = %HostAddressInput

func save_changes() -> void:
	NetworkConfiguration.get_current().set_custom_hub_address(host_address_input.text)

func _on_back_button_pressed() -> void:
	back_button_pressed.emit()
