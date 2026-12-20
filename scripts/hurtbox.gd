class_name Hurtbox extends Area3D

signal strike(victim_Hitbox: Hitbox)

@export var damage: int = 10

@export var knockback_duration: float = 0.0

# HACK: This has exactly 64 entries, which matches Netfox's 
# default history. I shouldn't really do it, but I'm comitting
# to weird combat rollback for now.
var overlap_history: Array = [
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
	Array([], TYPE_OBJECT, "Area3D", null),
]
	
func _on_process_tick(tick: int) -> void:
	var previous_tick_overlapping_areas: Array[Area3D] = overlap_history[(tick - 1 + overlap_history.size()) % overlap_history.size()]
	var current_overlapping_areas := get_overlapping_areas()
	for overlapping_area: Node3D in current_overlapping_areas:
		if previous_tick_overlapping_areas.has(overlapping_area):
			continue
		assert(overlapping_area is Hitbox, "Entered %s which is not a Hitbox!" % overlapping_area.name)
		_on_entered_hurtbox(overlapping_area)
	
	overlap_history[tick % overlap_history.size()] = current_overlapping_areas

func _ready() -> void:
	monitoring = true
	monitorable = false
	collision_layer = 0
	collision_mask = 0
	
	NetworkRollback.on_process_tick.connect(_on_process_tick)

func set_team(team: Teams.Team) -> void:
	collision_layer = 0
	collision_mask = 0
	match team:
		Teams.Team.TEAM_1:
			set_collision_layer_value(CollisionLayers.TEAM_1_HURTBOX, true)
			
			set_collision_mask_value(CollisionLayers.TEAM_2_HITBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_3_HITBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_4_HITBOX, true)
		Teams.Team.TEAM_2:
			set_collision_layer_value(CollisionLayers.TEAM_2_HURTBOX, true)
			
			set_collision_mask_value(CollisionLayers.TEAM_1_HITBOX, 1)
			set_collision_mask_value(CollisionLayers.TEAM_3_HITBOX, 1)
			set_collision_mask_value(CollisionLayers.TEAM_4_HITBOX, 1)
		Teams.Team.TEAM_3:
			set_collision_layer_value(CollisionLayers.TEAM_3_HURTBOX, true)
			
			set_collision_mask_value(CollisionLayers.TEAM_1_HITBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_2_HITBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_4_HITBOX, true)
		Teams.Team.TEAM_4:
			set_collision_layer_value(CollisionLayers.TEAM_4_HURTBOX, true)
			
			set_collision_mask_value(CollisionLayers.TEAM_1_HITBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_2_HITBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_3_HITBOX, true)

func _on_entered_hurtbox(new_overlap: Hitbox) -> void:
	assert(new_overlap is Hitbox, "Entered %s which is not a Hitbox!" % new_overlap.name)
	var hitbox := new_overlap as Hitbox
	strike.emit(Hitbox)
	hitbox.get_striken(self)
