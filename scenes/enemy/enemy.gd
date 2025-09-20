extends RigidBody2D

@export var explosion_scene: PackedScene
@export var velocity_threshold: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):
		destroy_enemy()
		return
	
	if body is RigidBody2D and body.linear_velocity.length() > velocity_threshold:
		destroy_enemy()

func destroy_enemy():
	GameManager.decrease_enemies_left()
	create_explosion()
	queue_free()
	
func create_explosion():
	var explosion_instance = explosion_scene.instantiate()
	add_sibling(explosion_instance)
	explosion_instance.position = position
