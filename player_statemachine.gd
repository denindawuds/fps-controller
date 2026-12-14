class_name Player
extends CharacterBody3D

@onready var state_machine = $state_machine

@onready var head = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var hud: Label3D = $Head/Camera3D/hud

@export var look_sens: float = 0.003

var direction: Vector3 = Vector3.ZERO

func _ready() -> void:
	# initialize state machine, pass reference of player to states
	# allowing states to move and react
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED);
	state_machine.init(self)
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * look_sens)
		camera.rotate_x(-event.relative.y * look_sens)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-90), deg_to_rad(80))
	state_machine.process_input(event)
	
func _physics_process(delta: float) -> void:
	# movement direction
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	# adjusts movement direction based on where camera is looking
	direction = (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	state_machine.process_physics(delta)

	# hud text
	hud.text = "X Vel: " + "%.2f" % sqrt(pow(velocity.x,2)+pow(velocity.z,2))
	hud.text += "\nY Vel: " + "%.2f" % velocity.y
	hud.text += "\nCurrent State: " + state_machine.current_state.name
	
func _process(delta: float) -> void:
	state_machine.process_frame(delta)
