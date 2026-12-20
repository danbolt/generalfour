class_name ServerInstance extends GameInstance

enum ServerState {
	UNINITIALIZED,
	INITIALIZED,
	STARTING_SERVER,
	UNABLE_TO_START_SERVER,
	HOSTING
}

var _state: ServerState = ServerState.UNINITIALIZED
var state: ServerState:
	get:
		return _state

func spawn_player() -> PlayerAvatar:
	var new_player := preload("res://components/red_box_player.tscn").instantiate()
	new_player.position = Vector3.UP * 3.0 + (Vector3.RIGHT * randf_range(-2.0, 2.0))
	gameplay.players.add_child(new_player, true)
	return new_player
	
func assign_peer_to_player(peer_id: int, player_to_assign: PlayerAvatar) -> void:
	player_to_assign.currently_owned_peer_id = peer_id

func _on_client_connected(client_id: int) -> void:
	print("Connected with client %d" % client_id)
	
	var new_player := spawn_player()
	# Wait for the new client to spawn the 
	get_tree().create_timer(0.1, true, false).timeout.connect(func() -> void: assign_peer_to_player(client_id, new_player) )
	

func _on_client_disconnected(client_id: int) -> void:
	print("Disconnected with client %d" % client_id)

func start_hosting(port: int) -> void:
	_state = ServerState.STARTING_SERVER
	
	var multiplayer_peer := ENetMultiplayerPeer.new()
	var server_host_result := multiplayer_peer.create_server(port)
	if server_host_result != OK:
		push_error("Unable to start server: %s" % server_host_result)
		
		_state = ServerState.UNABLE_TO_START_SERVER
		return
	
	multiplayer.multiplayer_peer = multiplayer_peer
	
	_state = ServerState.HOSTING
	
	# HACK: The server won't always have a player, but we're adding one for 
	# now to figure out why rollback isn't working at the moment.
	_on_client_connected(1)
	
	print("Server hosting on port %d" % port)

func _ready() -> void:
	multiplayer.peer_connected.connect(_on_client_connected)
	multiplayer.peer_disconnected.connect(_on_client_disconnected)
	
	setup_instance()
	
	_state = ServerState.INITIALIZED
