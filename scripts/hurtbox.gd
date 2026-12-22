class_name Hurtbox extends Area3D

@export var damage: int = 10

func _ready() -> void:
	monitoring = true
	monitorable = false
	collision_layer = 0
	collision_mask = 0
	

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
