extends CharacterBody3D

@export var move_speed: float = 2.0
@export var jump_velocity: float = 4.0
@export var swim_speed: float = 1.5
@export var water_level: float = -0.6

var is_swimming: bool = false

@onready var rock_platform: StaticBody3D = $"../RockPlatform"
@onready var joystick: Node2D = get_node_or_null("../HUD/VirtualJoystick") as Node2D


func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_backward"
	)

	if joystick != null:
		var touch_direction: Vector2 = joystick.get("direction")

		if touch_direction.length() > 0.0:
			direction = touch_direction

	if is_swimming:
		velocity.x = direction.x * swim_speed
		velocity.z = direction.y * swim_speed
		velocity.y = 0.0

	else:
		if not is_on_floor():
			velocity += get_gravity() * delta

		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = jump_velocity

		velocity.x = direction.x * move_speed
		velocity.z = direction.y * move_speed

	move_and_slide()

	if not is_swimming and global_position.y <= water_level:
		is_swimming = true
		global_position.y = water_level - 0.05
		velocity.y = 0.0
		print("James is swimming!")

	elif is_swimming and direction.length_squared() > 0.0:
		var travel_direction := Vector3(
			direction.x, 0.0, direction.y
		)

		for i in range(get_slide_collision_count()):
			var collision := get_slide_collision(i)

			if collision.get_collider() == rock_platform:
				if travel_direction.dot(collision.get_normal()) < -0.01:
					climb_onto_rock()
					break


func climb_onto_rock() -> void:
	global_position.x = clampf(global_position.x, -2.5, 2.5)
	global_position.z = clampf(global_position.z, -2.5, 2.5)
	global_position.y = 0.42
	velocity = Vector3.ZERO
	is_swimming = false
	print("James climbed onto the rock!")
