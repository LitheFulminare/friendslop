class_name MultiplayerPlayerSpawner extends MultiplayerSpawner

#@onready var player_1: CharacterBody3D = %Player1
@export var network_player: PackedScene

func _ready() -> void:
	multiplayer.peer_connected.connect(spawn_player)

func spawn_player(id: int) -> void:
	if !multiplayer.is_server():
		return
		
	var player: Node = network_player.instantiate()
	player.name = str(id)
	
	get_node(spawn_path).call_deferred("add_child", player)
