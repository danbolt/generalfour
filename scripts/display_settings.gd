extends Node

signal resolution_scale_changed()
signal scaling_mode_changed()
signal framerate_cap_changed()
signal vsync_changed()
signal window_mode_changed()
signal default_fov_changed()
signal screenspace_aa_changed()
signal hud_scale_changed()

var _resolution_scale: float = 1.0
var resolution_scale:
	get:
		return _resolution_scale
	set(value):
		_resolution_scale = value
		var viewport := get_viewport()
		if viewport:
			viewport.scaling_3d_scale = _resolution_scale
		resolution_scale_changed.emit()
		
var _scaling_3d_mode: Viewport.Scaling3DMode = Viewport.Scaling3DMode.SCALING_3D_MODE_NEAREST
var scaling_3d_mode: Viewport.Scaling3DMode:
	get:
		return _scaling_3d_mode
	set(value):
		var viewport := get_viewport()
		if viewport:
			viewport.scaling_3d_mode = value
		_scaling_3d_mode = value
		scaling_mode_changed.emit()

var _framerate_cap: int = 0
var framerate_cap: int:
	get:
		return _framerate_cap
	set(value):
		Engine.max_fps = value
		_framerate_cap = value
		framerate_cap_changed.emit()

var _vsync_mode: DisplayServer.VSyncMode = DisplayServer.VSyncMode.VSYNC_ENABLED
var vsync_mode: DisplayServer.VSyncMode:
	get:
		return _vsync_mode
	set(value):
		# We assume display 0 as we're a typical game
		_vsync_mode = value
		DisplayServer.window_set_vsync_mode(value)
		vsync_changed.emit()
		
@onready var _window_mode: Window.Mode = ProjectSettings.get_setting("display/window/size/mode")
var window_mode: Window.Mode:
	get:
		return _window_mode
	set(value):
		_window_mode = value
		window_mode_changed.emit()
		var window := get_window()
		if window:
			window.mode = _window_mode

var _default_fov: int = 60
var default_fov: int:
	get:
		return _default_fov
	set(value):
		_default_fov = value
		default_fov_changed.emit()

var _screenspace_aa: Viewport.ScreenSpaceAA = Viewport.ScreenSpaceAA.SCREEN_SPACE_AA_DISABLED
var screenspace_aa: Viewport.ScreenSpaceAA:
	get:
		return _screenspace_aa
	set(value):
		var viewport := get_viewport()
		if viewport:
			viewport.screen_space_aa = value
		_screenspace_aa = value
		screenspace_aa_changed.emit()

const ASPECT_RATIO_MAPPING: Array[float] = [
	-1.0,
	16.0 / 9.0,
	16.0 / 10.0,
	21.0 / 9.0,
	4.0 / 3.0
]

@export var hud_aspect_ratio_index: int = 0

var _hud_scale: float = 1.0
var hud_scale: 
	get:
		return _hud_scale
	set(value):
		_hud_scale = value
		var current_window := get_window()
		if current_window:
			current_window.content_scale_factor = _hud_scale
		hud_scale_changed.emit()

func _ready() -> void:
	var viewport := get_viewport()
	if viewport:
		viewport.scaling_3d_scale = _resolution_scale
		viewport.scaling_3d_mode = _scaling_3d_mode
		viewport.screen_space_aa = _screenspace_aa
		
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	Engine.max_fps = framerate_cap
	
	DisplayServer.window_set_vsync_mode(_vsync_mode)
	
	var window := get_window()
	if window:
		window.mode = _window_mode
		window.content_scale_factor = _hud_scale
	
