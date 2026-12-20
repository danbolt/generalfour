class_name Main extends Node

const DEFAULT_NETWORK_PORT: int = 8080
const DEFAULT_NETWORK_HOST_ADDRESS: String = "localhost"
	
func add_server(port: int) -> void:
	var server_instance := ServerInstance.new()
	server_instance.name = "GameInstance"
	add_child(server_instance)
	
	server_instance.start_hosting(port)
	server_instance.load_level()
	
func add_client(port: int, host_address: String) -> void:
	var client_instance := ClientInstance.new()
	client_instance.name = "GameInstance"
	add_child(client_instance)
	client_instance.connect_to_server(port, host_address)
	client_instance.load_level()
	
func _ready() -> void:	
	var port := DEFAULT_NETWORK_PORT
	var host_addr := DEFAULT_NETWORK_HOST_ADDRESS
	
	var user_wants_to_host: bool = false
	var user_wants_to_connect: bool = false
	
	var user_args := OS.get_cmdline_user_args()
	for user_arg_index in user_args.size():
		var user_arg := user_args[user_arg_index]
		if user_arg == "-p":
			if user_arg_index >= user_args.size() - 1:
				# This branch is for when the user supplies `-p` as the last argument.
				push_error("No port argument supplied with -p.")
			elif not user_args[user_arg_index + 1].is_valid_int():
				push_error("Provided with invalid port argument: \"%s\"" % user_args[user_arg_index + 1])
			else:
				port = user_args[user_arg_index + 1].to_int()
				
		if user_arg.begins_with("--port="):
			var port_string := user_arg.get_slice("--port=", 1)
			if port_string.is_empty():
				push_error("No port argument provided")
			elif not port_string.is_valid_int():
				push_error("Provided with invalid port argument: \"%s\"" % port_string)
			else:
				port = port_string.to_int()
				
		if user_arg == "-c":
			if user_arg_index >= user_args.size() - 1:
				user_wants_to_connect = true
			else:
				host_addr = user_args[user_arg_index + 1]
				user_wants_to_connect = true
		
		if user_arg.begins_with("--connect-to="):
			host_addr = user_arg.get_slice("--connect-to=", 1)
			user_wants_to_connect = true
			
		if user_arg == "-h" or user_arg == "--host-server":
			user_wants_to_host = true

	if user_wants_to_host:
		add_server(port)
	elif user_wants_to_connect:
		add_client(port, host_addr)
		
	# If the user didn't specify either hosting or being a client, assume this is 
	# a "local session" where they're connecting to their own local singleplayer
	# game.
	if (not user_wants_to_connect) and (not user_wants_to_host):
		add_server(port)
