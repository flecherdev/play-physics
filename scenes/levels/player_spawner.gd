extends Marker2D

signal player_spawned(player_instance)
const PLAYER = preload("res://scenes/player/player.tscn")

var can_spawn = true

func _ready() -> void:
	create_player()
	SignalManager.level_completed.connect(_on_level_completed)

func create_player():
	if can_spawn:
		var player_instance = PLAYER.instantiate()
		add_sibling.call_deferred(player_instance)
		player_instance.position = position 
		player_instance.tree_exited.connect(create_player)
		player_spawned.emit(player_instance)

func _on_level_completed():
	can_spawn = false
