class_name PlayerAvatar extends IngameUnit

var move_speed: float = 6.0
var move_speed_while_flying: float = 12.0

@onready var player_input: PlayerInput = %PlayerInput

@onready var rollback_synchronizer: RollbackSynchronizer = %RollbackSynchronizer

@onready var hurtbox: Hurtbox = %Hurtbox

@export var currently_owned_peer_id: int = 1

@export var is_flying: bool = false
@export var is_attacking: bool = false
@export var attack_time: float = 0.0
const ATTACK_DURATION: float = 0.41516

const FLY_HEIGHT: float = 4.0
const FLY_HEIGHT_SQUARED: float = FLY_HEIGHT * FLY_HEIGHT
const FLY_SPEED: float = 2.0

func _rollback_tick(delta: float, _tick: int, _is_fresh: bool):
	_rollback_knockback_tick(delta)
	if is_knocked_back:
		is_attacking = false
	
	if is_attacking:
		attack_time += delta
		if attack_time >= ATTACK_DURATION:
			is_attacking = false
		
	if is_attacking:
		hurtbox.visible = true
		hurtbox.process_mode = Node.PROCESS_MODE_INHERIT
	else:
		hurtbox.visible = false
		hurtbox.process_mode = Node.PROCESS_MODE_DISABLED
		
	if player_input.is_fly_pressed:
		is_flying = not is_flying
		
	if (not is_attacking) and (not is_flying) and (not is_knocked_back) and player_input.is_attack_pressed:
		is_attacking = true
		attack_time = 0.0
		
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if is_flying:
		var at_fly_height: bool = false
		if not is_on_floor():
			var space_state := get_world_3d().direct_space_state
			
			var ray_query := PhysicsRayQueryParameters3D.create(position, position + (Vector3.DOWN * FLY_HEIGHT), CollisionLayers.PHYSICAL_WORLD)
			var ray_result := PhysicsIntersectRayResult3D.new()
			var did_raycast_hit := space_state.intersect_ray_into(ray_query, ray_result)
			if (not did_raycast_hit) or (ray_result.position.distance_squared_to(position) > FLY_HEIGHT_SQUARED):
				at_fly_height = true
			
		if not at_fly_height:
			velocity.y = FLY_SPEED
		
	velocity.x = player_input.movement_input.x * (move_speed if not is_flying else move_speed_while_flying)
	velocity.z = player_input.movement_input.y * (move_speed if not is_flying else move_speed_while_flying)
	
	if is_knocked_back:
		velocity.x = current_knockback_velocity.x
		velocity.z = current_knockback_velocity.z
		
	if is_attacking:
		velocity.x = 0.0
		velocity.z = 0.0

	velocity *= NetworkTime.physics_factor
	move_and_slide()
	velocity /= NetworkTime.physics_factor
	
	if (not is_attacking) and (not player_input.movement_input.is_zero_approx()):
		rotation.y = atan2(player_input.movement_input.y, player_input.movement_input.x * -1.0) - (PI * 0.5)

func _ready() -> void:
	super._ready()
	
	# Wait a frame for peer_id to be set
	await get_tree().process_frame

	set_multiplayer_authority(1)
	rollback_synchronizer.process_settings()
	
	is_attacking = false
	is_flying = false
	hurtbox.visible = false
	hurtbox.process_mode = Node.PROCESS_MODE_DISABLED

func _process(_delta: float) -> void:
	if player_input.get_multiplayer_authority() != currently_owned_peer_id:
		player_input.set_multiplayer_authority(currently_owned_peer_id)
		rollback_synchronizer.process_settings()
