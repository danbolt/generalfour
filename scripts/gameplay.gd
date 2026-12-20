class_name Gameplay extends Node3D

@onready var level: Node3D = %Level

@onready var players: Node3D = %Players

@onready var ground_camera: PhantomCamera3D = %GroundCamera
@onready var fly_camera: PhantomCamera3D = %FlyCamera

@onready var current_player_stats: Control = %CurrentPlayerStats
@onready var player_health_bar: ProgressBar = %PlayerHealthBar

const GROUND_CAMERA_PRIORITY: int = 5
const FLY_CAMERA_PRIORITY_LOW: int = 1
const FLY_CAMERA_PRIORITY_HIGH: int = 10

func _ready() -> void:
	ground_camera.priority = GROUND_CAMERA_PRIORITY
	fly_camera.priority = FLY_CAMERA_PRIORITY_LOW

func _get_current_player() -> PlayerAvatar:
	var our_multiplayer_id := multiplayer.get_unique_id()
	for player: PlayerAvatar in players.get_children():
		if player.player_input.get_multiplayer_authority() == our_multiplayer_id:
			return player
			
	return null

func _check_active_camera() -> void:
	var current_player: PlayerAvatar = _get_current_player()
	
	if current_player != null:
		ground_camera.follow_target = current_player
		ground_camera.look_at_target = current_player
		fly_camera.follow_target = current_player
		fly_camera.look_at_target = current_player
		
		if current_player.is_flying and fly_camera.priority != FLY_CAMERA_PRIORITY_HIGH:
			fly_camera.priority = FLY_CAMERA_PRIORITY_HIGH
		
		if (not current_player.is_flying) and fly_camera.priority != FLY_CAMERA_PRIORITY_LOW:
			fly_camera.priority = FLY_CAMERA_PRIORITY_LOW
			

func _refresh_hud(_delta: float) -> void:
	var current_player := _get_current_player()
	if current_player:
		current_player_stats.visible = true
		
		player_health_bar.value = float(current_player.health) / float(current_player.max_health)
	else:
		current_player_stats.visible = false

func _process(delta: float) -> void:
	_check_active_camera()
	_refresh_hud(delta)
