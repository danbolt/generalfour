extends Node

const INPUT_AXIS_MIN: float = 0.03

@export var last_used_gamepad: bool = true

@export var last_used_gamepad_type: InputSpriteIcons.GamepadType = InputSpriteIcons.GamepadType.Xbox
var _last_gamepad_device_id: int = -1
var _joy_connection_state_is_dirty: bool = true

func _check_last_gamepad_type(device_id: int) -> void:
	if _joy_connection_state_is_dirty == true:
		_last_gamepad_device_id = -1
		_joy_connection_state_is_dirty = false
	
	if device_id == _last_gamepad_device_id:
		return
		
	var device_name := Input.get_joy_name(device_id)
	if device_name.contains("Xbox") or device_name.contains("X-Box"):
		last_used_gamepad_type = InputSpriteIcons.GamepadType.Xbox
	elif device_name.contains("PS3") or device_name.contains("PS4") or device_name.contains("PS5") or device_name.contains("DualSense") or device_name.contains("DualShock") or device_name.contains("DUALSHOCK"):
		last_used_gamepad_type = InputSpriteIcons.GamepadType.PlayStation
	elif device_name.contains("Steam Deck"):
		last_used_gamepad_type = InputSpriteIcons.GamepadType.SteamDeck
	elif device_name.contains("Nintendo Switch"):
		last_used_gamepad_type = InputSpriteIcons.GamepadType.NintendoSwitch
	else:
		last_used_gamepad_type = InputSpriteIcons.GamepadType.Xbox
		
	_last_gamepad_device_id = device_id

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		last_used_gamepad = false
	elif event is InputEventMouseButton:
		last_used_gamepad = false
	elif event is InputEventJoypadButton:
		last_used_gamepad = true
		_check_last_gamepad_type(event.device)
	elif event is InputEventJoypadMotion:
		var motion_event := event as InputEventJoypadMotion
		if motion_event.axis_value > INPUT_AXIS_MIN:
			last_used_gamepad = true
			_check_last_gamepad_type(event.device)
	elif event is InputEventKey:
		last_used_gamepad = false
		
		
func _ready() -> void:
	_joy_connection_state_is_dirty = true
	Input.joy_connection_changed.connect(func(_device: int, _connected: bool) -> void: _joy_connection_state_is_dirty = true)
	
	process_mode = Node.PROCESS_MODE_ALWAYS
