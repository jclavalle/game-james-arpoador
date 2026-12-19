extends MeshInstance3D

@export var throw_duration: float = 1.6
@export var arc_height: float = 2.0
@export var landing_position: Vector3 = Vector3(1.0, -0.55, -10.0)
@export var pickup_distance: float = 0.6
@export var pet_distance: float = 0.8

var is_flying: bool = false
var has_landed: bool = false
var is_carried: bool = false
var ready_to_pet: bool = false
var elapsed: float = 0.0
var completed_fetches: int = 0
var throw_origin: Vector3

@onready var james: CharacterBody3D = $"../James"
@onready var julio: Node3D = $"../Julio"
@onready var ready_position: Vector3 = global_position

func _physics_process(delta: float) -> void:
	if is_carried:
		global_position = james.global_position + Vector3(0.3, 0.3, 0)

		var offset: Vector3 = james.global_position - julio.global_position
		offset.y = 0.0

		var near_owner: bool = offset.length() <= pet_distance and james.is_on_floor()

		if near_owner and not ready_to_pet:
			print("James is ready to be petted! Press P.")

		ready_to_pet = near_owner

		if ready_to_pet and Input.is_action_just_pressed("pet_james"):
			complete_fetch()

		return

	if Input.is_action_just_pressed("throw_ball"):
		if not is_flying and not has_landed:
			throw_origin = global_position + Vector3(0, 1.0, 0)
			is_flying = true
			elapsed = 0.0
			print("Ball thrown!")

	if is_flying:
		elapsed += delta
		var t: float = clampf(elapsed / throw_duration, 0.0, 1.0)

		global_position = throw_origin.lerp(landing_position, t)
		global_position.y += 4.0 * arc_height * t * (1.0 - t)

		if t >= 1.0:
			is_flying = false
			has_landed = true
			print("Ball landed in the ocean!")

	if has_landed and not is_carried:
		if james.global_position.distance_to(global_position) <= pickup_distance:
			is_carried = true
			has_landed = false
			print("James retrieved the ball!")

func complete_fetch() -> void:
	is_carried = false
	is_flying = false
	has_landed = false
	ready_to_pet = false
	global_position = ready_position
	completed_fetches += 1

	print("Good boy, James!")
	print("Completed fetches: ", completed_fetches)
	print("Ready to throw again!")
