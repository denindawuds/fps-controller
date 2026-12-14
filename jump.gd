extends State

@export var idle_state: State
@export var fall_state: State
@export var walk_state: State

@export var jump_speed: float = 4.0

func enter() -> void:
	parent.velocity.y = jump_speed	

func process_physics(delta: float) -> State:
	parent.velocity.y += gravity * delta
	parent.move_and_slide()
	
	if parent.velocity.y < 0:
		return fall_state

	if parent.is_on_floor():
		if parent.direction:
			return walk_state
		return idle_state
		
	return null
