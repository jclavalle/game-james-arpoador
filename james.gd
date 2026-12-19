extends CharacterBody3D

@export var move_speed: float = 2.0
@export var jump_velocity: float = 4.0

@onready var spawn_position: Vector3 = global_position

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var direction: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_backward"
	)

	velocity.x = direction.x * move_speed
	velocity.z = direction.y * move_speed

	move_and_slide()

	if global_position.y < -3.0:
		global_position = spawn_position
		velocity = Vector3.ZERO
