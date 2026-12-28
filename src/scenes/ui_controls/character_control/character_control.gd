class_name CharacterControl
extends PanelContainer

@export var player_model: PlayerModel

func _ready() -> void:
	player_model.animation_player.play('Idle')

func _on_sub_viewport_container_gui_input(event: InputEvent) -> void:
	if not event is InputEventMouseMotion:
		return
	
	var mouse_event = event as InputEventMouseMotion
	
	if mouse_event.button_mask != MouseButtonMask.MOUSE_BUTTON_MASK_LEFT and mouse_event.button_mask != MouseButtonMask.MOUSE_BUTTON_MASK_RIGHT:
		return
	
	if mouse_event.relative.is_zero_approx():
		return
	
	player_model.rotate_y(mouse_event.relative.x * 0.01)
