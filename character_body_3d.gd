# unused. non state-machine version of controller

extends CharacterBody3D

var speed
const SPEED_WALK = 5.0
const SPEED_SPRINT = 8.0
const ACCEL_WALK = 1.0
const ACCEL_SPRINT = 3.0

const JUMP_VELOCITY = 4.5
const SENSITIVITY = 0.003

#Headbob
const BOB_FREQ = 2.0
@export var bob_amp = 0.08
var bob_t = 0.0

@onready var head = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var hud: Label3D = $Head/Camera3D/Label3D

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED);

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * SENSITIVITY)
		camera.rotate_x(-event.relative.y * SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-90), deg_to_rad(80))

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# sprint
	if Input.is_action_pressed("sprint") and !Input.is_action_pressed("back"):
		speed = SPEED_SPRINT
	else:
		speed = SPEED_WALK
		
	
	
	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var  direction = (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if is_on_floor():
		if direction:
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
		else:
			velocity.x = lerp(velocity.x, direction.x * speed, delta * 7.0)
			velocity.z = lerp(velocity.z, direction.z * speed, delta * 7.0)
	else:
		velocity.x = lerp(velocity.x, direction.x * speed, delta * 3.0)
		velocity.z = lerp(velocity.z, direction.z * speed, delta * 3.0)

	# Headbob
	bob_t += delta * velocity.length() * float(is_on_floor())
	camera.transform.origin = _headbob(bob_t)

	move_and_slide()
	
	hud.text = str(speed)

func _headbob(time) -> Vector3:
	var pos = Vector3.ZERO
	pos.y = sin(time * BOB_FREQ) * bob_amp
	pos.x = cos(time * BOB_FREQ / 2) * bob_amp
	return pos
