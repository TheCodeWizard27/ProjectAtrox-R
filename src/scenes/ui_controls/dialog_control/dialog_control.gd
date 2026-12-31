class_name DialogControl
extends PanelContainer

@onready var _animation_player: AnimationPlayer = $AnimationPlayer

func show_dialog() -> void:
	show()
	_animation_player.play('show_background')

func hide_dialog() -> void:
	hide()
