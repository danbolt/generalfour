class_name Watchbox extends Area3D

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
			set_collision_mask_value(CollisionLayers.TEAM_2_AGGROBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_3_AGGROBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_4_AGGROBOX, true)
		Teams.Team.TEAM_2:
			set_collision_mask_value(CollisionLayers.TEAM_1_AGGROBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_3_AGGROBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_4_AGGROBOX, true)
		Teams.Team.TEAM_3:
			set_collision_mask_value(CollisionLayers.TEAM_1_AGGROBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_2_AGGROBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_4_AGGROBOX, true)
		Teams.Team.TEAM_4:
			set_collision_mask_value(CollisionLayers.TEAM_1_AGGROBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_2_AGGROBOX, true)
			set_collision_mask_value(CollisionLayers.TEAM_3_AGGROBOX, true)
