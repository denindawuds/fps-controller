extends State

@export var idle_state: State
@export var fall_state: State
@export var jump_state: State

var max_speed: float

func process_input(event: InputEvent) -> State:
	if Input.is_action_just_pressed("jump") and parent.is_on_floor():
		return jump_state
	return null

func process_physics(delta: float) -> State:
	parent.velocity.y += gravity * delta
	
	# sprint
	if Input.is_action_pressed("sprint") and !Input.is_action_pressed("back") and parent.is_on_floor():
		max_speed = sprint_speed
	else:
		max_speed = walk_speed
	
	if parent.is_on_floor():
		parent.velocity.x = lerp(parent.velocity.x, parent.direction.x * max_speed, delta * accel)
		parent.velocity.z = lerp(parent.velocity.z, parent.direction.z * max_speed, delta * accel)
	else:
		return fall_state
	parent.move_and_slide()
	
	if parent.velocity.x == 0 and parent.velocity.z == 0:
		return idle_state
	
	
	return null
