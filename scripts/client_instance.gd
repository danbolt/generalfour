class_name ClientInstance extends GameInstance

enum ClientState {
	UNINITIALIZED,
	INITIALIZED,
	CONNECTING_TO_SERVER,
	UNABLE_TO_INITIALIZE_CLIENT,
	UNABLE_TO_CONNECT_TO_SERVER,
	CONNECTED_TO_SERVER,
	LOST_CONNECTION_TO_SERVER,
}

var _state: ClientState = ClientState.UNINITIALIZED
var state: ClientState:
	get:
		return _state

func _on_connected_to_server() -> void:
	assert(_state == ClientState.CONNECTING_TO_SERVER, "Just connected to a server even though our state is %d" % _state)
	
	_state = ClientState.CONNECTED_TO_SERVER
	print("Conected to server!")
	
func _on_connection_failed() -> void:
	assert(_state == ClientState.CONNECTING_TO_SERVER, "Failed to connect to a server even though our state is %d" % _state)
	
	_state = ClientState.UNABLE_TO_CONNECT_TO_SERVER
	print("Unable to connect to a server")
	
func _on_server_disconnected() -> void:
	assert(_state == ClientState.CONNECTED_TO_SERVER, "We disconnected from a server even though our state is %d" % _state)
	
	_state = ClientState.LOST_CONNECTION_TO_SERVER
	print("Lost connection to the server")

func connect_to_server(port: int, host_address: String) -> void:
	
	_state = ClientState.CONNECTING_TO_SERVER
	
	var multiplayer_peer := ENetMultiplayerPeer.new()
	var client_connect_result := multiplayer_peer.create_client(host_address, port)
	if client_connect_result != OK:
		push_error("Unable to connect to server: %s" % client_connect_result)
		
		_state = ClientState.UNABLE_TO_INITIALIZE_CLIENT
		return
	
	multiplayer.multiplayer_peer = multiplayer_peer
	
	print("Connecting to %s on port %d..." % [host_address, port])

func _ready() -> void:
	
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.server_disconnected.connect(_on_server_disconnected)
	
	setup_instance()
	
	_state = ClientState.INITIALIZED
