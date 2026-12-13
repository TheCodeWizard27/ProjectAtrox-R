extends Node3D
class_name LobbyMenu

@export var state_machine: StateMachine

func _process(delta: float) -> void:
	state_machine.process(delta)

func _physics_process(delta: float) -> void:
	state_machine.physics_process(delta)
