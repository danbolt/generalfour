class_name GameInstance extends Node

var multiplayer_spawner: MultiplayerSpawner = null

var gameplay: Gameplay = null

func load_level() -> void:
	var level_instance := preload("res://levels/test_geo.tscn").instantiate()
	gameplay.level.add_child(level_instance)

func setup_instance() -> void:
	gameplay = preload("res://components/gameplay.tscn").instantiate()
	add_child(gameplay, true)
