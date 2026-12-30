extends CharacterBody2D

@export var speed: float = 80.0
@export var gravity: float = 1800.0
@export var patrol_distance: float = 150.0

var direction: int = 1
var start_x: float

@onready var sprite = $AnimatedSprite2D

func _ready():
	start_x = global_position.x
	sprite.play("walk")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta

	velocity.x = direction * speed
	move_and_slide()

	if is_on_wall():
		direction *= -1
	elif global_position.x >= start_x + patrol_distance:
		direction = -1
	elif global_position.x <= start_x - patrol_distance:
		direction = 1

	sprite.flip_h = direction < 0
func die():
	set_physics_process(false)
	set_deferred("collision_layer", 0)
	set_deferred("collision_mask", 0)
	sprite.stop()

	var tween = create_tween()

	tween.tween_property(sprite, "scale",
		Vector2(0.38, 0.08), 0.12)

	tween.set_parallel(true)
	tween.tween_property(sprite, "scale",
		Vector2.ZERO, 0.2)
	tween.tween_property(sprite, "modulate:a",
		0.0, 0.2)

	await tween.finished
	queue_free()
