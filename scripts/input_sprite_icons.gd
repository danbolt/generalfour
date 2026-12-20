extends Node

enum GamepadType {
	Xbox,
	PlayStation,
	NintendoSwitch,
	SteamDeck,
	SteamController,
}

const UNKNOWN_BUTTON: Texture2D = preload("res://textures/hud/kenney_input-prompts_1.4.1/Generic/Double/generic_button_circle_outline.png")
const UNKNOWN_BUTTON_FOR_UNKNOWN_GAMEPAD: Texture2D = preload("res://textures/hud/kenney_input-prompts_1.4.1/Generic/Double/generic_button_finger.png")

const JOY_BUTTON_MAPPING_XBOX: Dictionary[JoyButton, Texture2D] = {
	JoyButton.JOY_BUTTON_A: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_button_a_outline.png"),
	JoyButton.JOY_BUTTON_B: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_button_b_outline.png"),
	JoyButton.JOY_BUTTON_X: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_button_x_outline.png"),
	JoyButton.JOY_BUTTON_Y: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_button_y_outline.png"),
	
	JoyButton.JOY_BUTTON_LEFT_SHOULDER: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_lb_outline.png"),
	JoyButton.JOY_BUTTON_RIGHT_SHOULDER: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_rb_outline.png"),
	
	JoyButton.JOY_BUTTON_DPAD_UP: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_dpad_up_outline.png"),
	JoyButton.JOY_BUTTON_DPAD_DOWN: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_dpad_down_outline.png"),
	JoyButton.JOY_BUTTON_DPAD_LEFT: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_dpad_left_outline.png"),
	JoyButton.JOY_BUTTON_DPAD_RIGHT: preload("res://textures/hud/kenney_input-prompts_1.4.1/Xbox Series/Double/xbox_dpad_right_outline.png"),
}

const JOY_BUTTON_MAPPING_PLAYSTATION: Dictionary[JoyButton, Texture2D] = {
	JoyButton.JOY_BUTTON_A: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_button_cross_outline.png"),
	JoyButton.JOY_BUTTON_B: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_button_circle_outline.png"),
	JoyButton.JOY_BUTTON_X: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_button_square_outline.png"),
	JoyButton.JOY_BUTTON_Y: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_button_triangle_outline.png"),
	
	JoyButton.JOY_BUTTON_LEFT_SHOULDER: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_trigger_l1_outline.png"),
	JoyButton.JOY_BUTTON_RIGHT_SHOULDER: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_trigger_r1_outline.png"),
	
	JoyButton.JOY_BUTTON_DPAD_UP: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_dpad_up_outline.png"),
	JoyButton.JOY_BUTTON_DPAD_DOWN: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_dpad_down_outline.png"),
	JoyButton.JOY_BUTTON_DPAD_LEFT: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_dpad_left_outline.png"),
	JoyButton.JOY_BUTTON_DPAD_RIGHT: preload("res://textures/hud/kenney_input-prompts_1.4.1/PlayStation Series/Double/playstation_dpad_right_outline.png"),
}

const JOY_BUTTON_MAPPING_SWITCH: Dictionary[JoyButton, Texture2D] = {
	JoyButton.JOY_BUTTON_A: preload("res://textures/hud/kenney_input-prompts_1.4.1/Nintendo Switch/Double/switch_button_b_outline.png"),
	JoyButton.JOY_BUTTON_B: preload("res://textures/hud/kenney_input-prompts_1.4.1/Nintendo Switch/Double/switch_button_a_outline.png"),
	JoyButton.JOY_BUTTON_X: preload("res://textures/hud/kenney_input-prompts_1.4.1/Nintendo Switch/Double/switch_button_y_outline.png"),
	JoyButton.JOY_BUTTON_Y: preload("res://textures/hud/kenney_input-prompts_1.4.1/Nintendo Switch/Double/switch_button_x_outline.png"),
}

const JOY_BUTTON_MAPPING_STEAM_DECK: Dictionary[JoyButton, Texture2D] = {
	JoyButton.JOY_BUTTON_A: preload("res://textures/hud/kenney_input-prompts_1.4.1/Steam Deck/Double/steamdeck_button_a_outline.png"),
	JoyButton.JOY_BUTTON_B: preload("res://textures/hud/kenney_input-prompts_1.4.1/Steam Deck/Double/steamdeck_button_b_outline.png"),
	JoyButton.JOY_BUTTON_X: preload("res://textures/hud/kenney_input-prompts_1.4.1/Steam Deck/Double/steamdeck_button_x_outline.png"),
	JoyButton.JOY_BUTTON_Y: preload("res://textures/hud/kenney_input-prompts_1.4.1/Steam Deck/Double/steamdeck_button_y_outline.png"),
}

const GAMEPAD_TO_BUTTON_MAPPING: Dictionary[GamepadType,  Dictionary] = {
	GamepadType.Xbox: JOY_BUTTON_MAPPING_XBOX,
	GamepadType.PlayStation: JOY_BUTTON_MAPPING_PLAYSTATION,
	GamepadType.NintendoSwitch: JOY_BUTTON_MAPPING_SWITCH,
	GamepadType.SteamDeck: JOY_BUTTON_MAPPING_STEAM_DECK,
}

func get_button_texture(gamepad_type: GamepadType, button: JoyButton) -> Texture2D:
	if not GAMEPAD_TO_BUTTON_MAPPING.has(gamepad_type):
		return UNKNOWN_BUTTON_FOR_UNKNOWN_GAMEPAD
	
	var mapping := GAMEPAD_TO_BUTTON_MAPPING[gamepad_type] as Dictionary[JoyButton, Texture2D]
	if not mapping.has(button):
		return UNKNOWN_BUTTON
	
	return mapping[button]
	
const UNKNOWN_KEY_TEXTURE := preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard.png")

const KEY_TO_TEXTURE_MAPPING: Dictionary[Key, Texture2D] = {
	Key.KEY_SPACE: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_space.png"),
	
	Key.KEY_0: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_0.png"),
	Key.KEY_1: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_1.png"),
	Key.KEY_2: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_2.png"),
	Key.KEY_3: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_3.png"),
	Key.KEY_4: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_4.png"),
	
	Key.KEY_E: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_e.png"),
	
	Key.KEY_I: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_i.png"),
	Key.KEY_J: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_j.png"),
	Key.KEY_K: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_k.png"),
	Key.KEY_L: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_l.png"),
	
	Key.KEY_Q: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_q.png"),
	Key.KEY_R: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_r.png"),
	Key.KEY_W: preload("res://textures/hud/kenney_input-prompts_1.4.1/Keyboard & Mouse/Double/keyboard_w.png"),
}

func get_key_texture(key: Key) -> Texture2D:
	return KEY_TO_TEXTURE_MAPPING.get(key, UNKNOWN_KEY_TEXTURE)
