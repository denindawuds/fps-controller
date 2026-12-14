extends State

@export var idle_state: State
@export var walk_state: State

# doesn't really do anything. just to showcase uses of state machine
func process_physics(delta: float) -> State:
	# gravity accel
	parent.velocity.y += gravity * delta
	parent.move_and_slide()
	
	if parent.is_on_floor():
		if parent.direction:
			return walk_state
		return idle_state
	return null
