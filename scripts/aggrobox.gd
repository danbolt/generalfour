class_name Aggrobox extends Area3D

func _ready() -> void:
	monitoring = false
	monitorable = true
	collision_layer = 0
	collision_mask = 0

func set_team(team: Teams.Team) -> void:
	collision_layer = 0
	match team:
		Teams.Team.TEAM_1:
			set_collision_layer_value(CollisionLayers.TEAM_1_AGGROBOX, true)
		Teams.Team.TEAM_2:
			set_collision_layer_value(CollisionLayers.TEAM_2_AGGROBOX, true)
		Teams.Team.TEAM_3:
			set_collision_layer_value(CollisionLayers.TEAM_3_AGGROBOX, true)
		Teams.Team.TEAM_4:
			set_collision_layer_value(CollisionLayers.TEAM_4_AGGROBOX, true)
