class_name PlayerMovementMath
extends RefCounted
## Pure movement helpers. Kept separate so movement rules can be unit-tested.

static func get_move_direction(input_vector: Vector2, basis: Basis) -> Vector3:
	var local_input := Vector3(input_vector.x, 0.0, input_vector.y)
	var world_direction := basis * local_input
	world_direction.y = 0.0
	return world_direction.normalized()

static func get_horizontal_velocity(
	direction: Vector3,
	current_velocity: Vector3,
	speed: float,
	acceleration: float,
	delta: float
) -> Vector3:
	var target := direction.normalized() * maxf(speed, 0.0)
	var result := current_velocity
	result.y = 0.0
	return result.move_toward(target, maxf(acceleration, 0.0) * maxf(delta, 0.0))

static func apply_gravity(velocity: Vector3, gravity: float, delta: float) -> Vector3:
	var result := velocity
	result.y -= maxf(gravity, 0.0) * maxf(delta, 0.0)
	return result

static func apply_jump(velocity: Vector3, jump_speed: float, is_on_floor: bool) -> Vector3:
	var result := velocity
	if is_on_floor:
		result.y = maxf(jump_speed, 0.0)
	return result
