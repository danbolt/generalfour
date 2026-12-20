class_name Gameplay extends Node3D

@onready var level: Node3D = %Level

@onready var players: Node3D = %Players

@onready var ground_camera: PhantomCamera3D = %GroundCamera
@onready var fly_camera: PhantomCamera3D = %FlyCamera

const GROUND_CAMERA_PRIORITY: int = 5
const FLY_CAMERA_PRIORITY_LOW: int = 1
const FLY_CAMERA_PRIORITY_HIGH: int = 10

func _ready() -> void:
	ground_camera.priority = GROUND_CAMERA_PRIORITY
	fly_camera.priority = FLY_CAMERA_PRIORITY_LOW

func _check_active_camera() -> void:
	var our_multiplayer_id := multiplayer.get_unique_id()
	var current_player: PlayerAvatar = null
	
	for player: PlayerAvatar in players.get_children():
		if player.player_input.get_multiplayer_authority() == our_multiplayer_id:
			current_player = player
			break
	
	if current_player != null:
		ground_camera.follow_target = current_player
		ground_camera.look_at_target = current_player
		fly_camera.follow_target = current_player
		fly_camera.look_at_target = current_player
		
		if current_player.is_flying and fly_camera.priority != FLY_CAMERA_PRIORITY_HIGH:
			fly_camera.priority = FLY_CAMERA_PRIORITY_HIGH
		
		if (not current_player.is_flying) and fly_camera.priority != FLY_CAMERA_PRIORITY_LOW:
			fly_camera.priority = FLY_CAMERA_PRIORITY_LOW
			

func _process(_delta: float) -> void:
	_check_active_camera()
