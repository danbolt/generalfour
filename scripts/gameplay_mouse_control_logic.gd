class_name GameplayMouseControlLogic extends Node

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
	var tree := get_tree()
	if tree:
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN if InputStatePolling.last_used_gamepad else Input.MOUSE_MODE_VISIBLE
