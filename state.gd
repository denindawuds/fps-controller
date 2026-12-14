# creates global state class
# never used directly, but very important
class_name State
extends Node

@export var sprint_speed: float = 8.5
@export var walk_speed: float = 5.0
@export var gravity: float = -9.8
@export var accel: float = 9
@export var ground_decel: float = 5.5

# hold reference to parent (player) to allow player to be controlled by state
var parent: Player

# default implementation for each function that may get called by state machine
# if a state does not have one of these functions, it will use the ones below
func enter() -> void:
	pass

func exit() -> void:
	pass

# null = state transition should NOT occur

func process_input(event: InputEvent) -> State:
	return null

func process_frame(delta: float) -> State:
	return null

func process_physics(delta: float) -> State:
	return null
