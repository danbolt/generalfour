class_name ForwardPawn extends Pawn

@onready var rollback_synchronizer: RollbackSynchronizer = $RollbackSynchronizer

@onready var front_watch_box: Watchbox = %FrontWatchbox
@onready var attack_lands_detection_box: Watchbox = %AttackLandsDetectionBox

func _rollback_tick(delta: float, _tick: int, _is_fresh: bool):
	if is_dead:
		rollback_synchronizer.despawn()
		return
		
	_rollback_knockback_tick(delta)
	
		
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if is_knocked_back:
		velocity.x = current_knockback_velocity.x
		velocity.z = current_knockback_velocity.z
	elif has_a_direction:
		velocity.x = applied_direction.x * move_speed
		velocity.z = applied_direction.y * move_speed
	else:
		velocity.x = 0.0
		velocity.z = 0.0
		
	if (not velocity.is_zero_approx()) and has_a_direction and (not is_knocked_back):
			rotation.y = atan2(applied_direction.y, applied_direction.x * -1.0) - (PI * 0.5)
	
	velocity *= NetworkTime.physics_factor
	move_and_slide()
	velocity /= NetworkTime.physics_factor
	
func _ready() -> void:
	super._ready()
