class_name HUDRoot extends AspectRatioContainer

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
	if DisplaySettings.hud_aspect_ratio_index > 0:
		ratio = DisplaySettings.ASPECT_RATIO_MAPPING[DisplaySettings.hud_aspect_ratio_index]
	else:
		var current_window := get_window()
		if current_window != null:
			var aspect_ratio := current_window.size.x / float(current_window.size.y)
			ratio = aspect_ratio
