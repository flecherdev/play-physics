extends Camera2D

var player
var start_position = Vector2(960.0,540.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not player:
		return
		
	if player.position.x > position.x:
		position.x = player.position.x

func _on_player_spawner_player_spawned(player_instance) -> void:
	player = player_instance
	position = start_position
