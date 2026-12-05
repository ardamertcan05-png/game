extends CharacterBody3D
## Attach to a CharacterBody3D. Add a CollisionShape3D as a child.
## Configure the input actions in Project Settings or use the included project.godot.

@export_group("Movement")
@export var walk_speed: float = 5.0
@export var sprint_speed: float = 8.0
@export var ground_acceleration: float = 24.0
@export var air_acceleration: float = 8.0
@export var jump_speed: float = 5.5
@export var gravity: float = 9.8

func _physics_process(delta: float) -> void:
	var input_vector := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_back"
	)
	# Input.get_vector uses negative Y for forward; convert to local 3D direction.
	var local_input := Vector2(input_vector.x, -input_vector.y)
	var direction := PlayerMovementMath.get_move_direction(local_input, global_transform.basis)

	var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var acceleration := ground_acceleration if is_on_floor() else air_acceleration
	var horizontal := PlayerMovementMath.get_horizontal_velocity(
		direction, velocity, speed, acceleration, delta
	)
	velocity.x = horizontal.x
	velocity.z = horizontal.z

	if not is_on_floor():
		velocity = PlayerMovementMath.apply_gravity(velocity, gravity, delta)

	if Input.is_action_just_pressed("jump"):
		velocity = PlayerMovementMath.apply_jump(velocity, jump_speed, is_on_floor())

	move_and_slide()
