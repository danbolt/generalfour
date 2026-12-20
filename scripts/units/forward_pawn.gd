class_name ForwardPawn extends Pawn

@onready var rollback_synchronizer: RollbackSynchronizer = $RollbackSynchronizer

@onready var front_watch_box: Watchbox = %FrontWatchbox

func _rollback_tick(delta: float, _tick: int, _is_fresh: bool):
	if is_dead:
		rollback_synchronizer.despawn()
		return
		
	_rollback_knockback_tick(delta)
	
	var first_overlapping_aggro_box: Aggrobox = null
	var flattened_direction_to_aggro_box: Vector3 = Vector3.ZERO
	if front_watch_box.has_overlapping_areas():
		first_overlapping_aggro_box = front_watch_box.get_overlapping_areas()[0] as Aggrobox
		
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if is_knocked_back:
		velocity.x = current_knockback_velocity.x
		velocity.z = current_knockback_velocity.z
	elif first_overlapping_aggro_box != null:
		flattened_direction_to_aggro_box = global_position.direction_to(first_overlapping_aggro_box.global_position)
		flattened_direction_to_aggro_box.y = 0.0
		flattened_direction_to_aggro_box = flattened_direction_to_aggro_box.normalized()
		velocity.x = flattened_direction_to_aggro_box.x * move_speed
		velocity.z = flattened_direction_to_aggro_box.z * move_speed
	elif has_a_direction:
		velocity.x = applied_direction.x * move_speed
		velocity.z = applied_direction.y * move_speed
	else:
		velocity.x = 0.0
		velocity.z = 0.0
		
	if (not velocity.is_zero_approx()) and (has_a_direction or (first_overlapping_aggro_box != null)) and (not is_knocked_back):
		if (first_overlapping_aggro_box != null):
			rotation.y = atan2(flattened_direction_to_aggro_box.z, flattened_direction_to_aggro_box.x * -1.0) - (PI * 0.5)
		else:
			rotation.y = atan2(applied_direction.y, applied_direction.x * -1.0) - (PI * 0.5)
	
	velocity *= NetworkTime.physics_factor
	move_and_slide()
	velocity /= NetworkTime.physics_factor
	
func _ready() -> void:
	super._ready()
	
