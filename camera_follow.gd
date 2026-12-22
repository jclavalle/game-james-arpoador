extends Camera3D

@export var follow_speed: float = 4.0
@export var follow_distance_scale: float = 0.8

@onready var james: CharacterBody3D = $"../James"
@onready var ball: MeshInstance3D = $"../Ball"

@onready var home_position: Vector3 = global_position
@onready var camera_offset: Vector3 = global_position - james.global_position


func _process(delta: float) -> void:
	var target_position: Vector3 = home_position

	var round_active: bool = bool(ball.get("round_active"))
	var timer_started: bool = bool(ball.get("timer_started"))

	if round_active and timer_started:
		target_position = james.global_position + camera_offset * follow_distance_scale

	var weight: float = clampf(delta * follow_speed, 0.0, 1.0)

	global_position = global_position.lerp(target_position, weight)
