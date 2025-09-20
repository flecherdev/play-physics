extends Timer

func _ready() -> void:
	SignalManager.level_completed.connect(_on_lavel_completed)

func _on_lavel_completed():
	start()

func _on_timeout() -> void:
	GameManager.laod_next_level()
