extends GutTest

func test_move_direction_is_normalized() -> void:
	var direction := PlayerMovementMath.get_move_direction(Vector2(1, 1), Basis.IDENTITY)
	assert_almost_eq(direction.length(), 1.0, 0.0001)

func test_forward_input_moves_toward_negative_z() -> void:
	var direction := PlayerMovementMath.get_move_direction(Vector2(0, -1), Basis.IDENTITY)
	assert_almost_eq(direction.z, -1.0, 0.0001)

func test_horizontal_velocity_reaches_target_when_acceleration_allows() -> void:
	var result := PlayerMovementMath.get_horizontal_velocity(
		Vector3.FORWARD, Vector3.ZERO, 5.0, 100.0, 1.0
	)
	assert_almost_eq(result.length(), 5.0, 0.0001)

func test_horizontal_velocity_preserves_no_vertical_component() -> void:
	var result := PlayerMovementMath.get_horizontal_velocity(
		Vector3.RIGHT, Vector3(0, 7, 0), 4.0, 100.0, 1.0
	)
	assert_almost_eq(result.y, 0.0, 0.0001)

func test_gravity_reduces_vertical_velocity() -> void:
	var result := PlayerMovementMath.apply_gravity(Vector3(0, 5, 0), 10.0, 0.5)
	assert_almost_eq(result.y, 0.0, 0.0001)

func test_jump_only_applies_when_on_floor() -> void:
	var grounded := PlayerMovementMath.apply_jump(Vector3.ZERO, 6.0, true)
	var airborne := PlayerMovementMath.apply_jump(Vector3(0, 2, 0), 6.0, false)
	assert_almost_eq(grounded.y, 6.0, 0.0001)
	assert_almost_eq(airborne.y, 2.0, 0.0001)
