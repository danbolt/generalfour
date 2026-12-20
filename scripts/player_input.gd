class_name PlayerInput extends BaseNetInput

var movement_input: Vector2 = Vector2.ZERO

var is_fly_pressed: bool = false
var _is_fly_pressed_buffer: bool = false

var is_attack_pressed: bool = false
var _is_attack_pressed: bool = false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("fly"):
		_is_fly_pressed_buffer = true
		
	if Input.is_action_just_pressed("attack"):
		_is_attack_pressed = true

func _gather() -> void:
	var camera_basis := Basis.IDENTITY
	var current_viewport := get_viewport()
	if current_viewport:
		var current_camera := current_viewport.get_camera_3d()
		if current_camera:
			camera_basis = current_camera.global_basis
	
	var input_vector := Vector3(Input.get_axis("move_left", "move_right"), 0.0, Input.get_axis("move_backward", "move_forward") * -1.0)
	var input_vector_length := clampf(input_vector.length(), 0.0, 1.0)
	
	var transformed_input_vector := camera_basis * input_vector
	transformed_input_vector.y = 0.0
	transformed_input_vector = transformed_input_vector.normalized() * input_vector_length
	
	movement_input = Vector2(transformed_input_vector.x, transformed_input_vector.z)

	is_fly_pressed = _is_fly_pressed_buffer
	_is_fly_pressed_buffer = false
	
	is_attack_pressed = _is_attack_pressed
	_is_attack_pressed = false
