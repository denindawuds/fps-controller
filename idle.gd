extends State

@export var jump_state: State
@export var walk_state: State
@export var fall_state: State

func enter() -> void:
	parent.velocity.x = 0.0
	parent.velocity.z = 0.0

# if move/jump keys pressed
func process_input(event: InputEvent) -> State:
	if Input.is_action_just_pressed("jump") and parent.is_on_floor():
		return jump_state
	if Input.get_vector("left", "right", "forward", "back") and parent.is_on_floor():
		return walk_state
	return null

func process_physics(delta: float) -> State:
	# gravity accel
	parent.velocity.y += gravity * delta
	parent.move_and_slide()
	
	# if player walks off ledge without jumping
	if !parent.is_on_floor():
		return fall_state
	return null
