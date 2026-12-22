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

var round_active: bool = false
var timer_started: bool = false
var fetch_time: float = 0.0
var last_fetch_time: float = 0.0
var total_fetch_time: float = 0.0

var elapsed: float = 0.0
var completed_fetches: int = 0
var throw_origin: Vector3
var last_throw_zone: int = -1

var throw_zones: Array[Vector3] = [
	Vector3(-2.0, -0.55, -6.5),
	Vector3(0.0, -0.55, -6.5),
	Vector3(2.0, -0.55, -6.5),
	Vector3(-3.0, -0.55, -10.0),
	Vector3(1.0, -0.55, -10.0),
	Vector3(3.0, -0.55, -10.0),
	Vector3(-4.0, -0.55, -17.0),
	Vector3(0.0, -0.55, -17.0),
	Vector3(4.0, -0.55, -17.0)
]

var zone_names: Array[String] = [
	"Short Left",
	"Short Center",
	"Short Right",
	"Medium Left",
	"Medium Center",
	"Medium Right",
	"Long Left",
	"Long Center",
	"Long Right"
]

@onready var james: CharacterBody3D = $"../James"
@onready var julio: Node3D = $"../Julio"
@onready var timer_label: Label = $"../HUD/TimerLabel"
@onready var ready_position: Vector3 = global_position


func _ready() -> void:
	timer_label.position = Vector2(24, 24)
	timer_label.add_theme_font_size_override("font_size", 32)
	update_hud()


func _physics_process(delta: float) -> void:
	if not round_active:
		if Input.is_action_just_pressed("throw_ball"):
			start_throw()
		else:
			return

	if not timer_started:
		var movement: Vector3 = james.get_real_velocity()
		var horizontal_speed: float = Vector2(
			movement.x, movement.z
		).length()

		if horizontal_speed > 0.05 or james.velocity.y > 0.1:
			timer_started = true
			print("Timer started!")

	if timer_started:
		fetch_time += delta

	if is_flying:
		elapsed += delta
		var t: float = clampf(
			elapsed / throw_duration, 0.0, 1.0
		)

		global_position = throw_origin.lerp(
			landing_position, t
		)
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

	if is_carried:
		global_position = james.global_position + Vector3(0.3, 0.3, 0)

		var offset: Vector3 = james.global_position - julio.global_position
		offset.y = 0.0

		ready_to_pet = offset.length() <= pet_distance and james.is_on_floor()

		if ready_to_pet and Input.is_action_just_pressed("pet_james"):
			complete_fetch()
			return

	update_hud()


func start_throw() -> void:
	var zone: int = randi_range(0, 8)

	while zone == last_throw_zone:
		zone = randi_range(0, 8)

	last_throw_zone = zone
	landing_position = throw_zones[zone]

	landing_position.x += randf_range(-0.25, 0.25)
	landing_position.z += randf_range(-0.25, 0.25)

	round_active = true
	timer_started = false
	fetch_time = 0.0
	elapsed = 0.0

	throw_origin = global_position + Vector3(0, 1.0, 0)
	is_flying = true

	print("Ball thrown!")
	print("Throw zone: ", zone_names[zone])


func update_hud() -> void:
	if not round_active:
		timer_label.text = "Last time: %.1f s" % last_fetch_time
		timer_label.text += "\nFetches: %d" % completed_fetches
		timer_label.text += "\nPress T to throw"
		return

	timer_label.text = "Time: %.1f s" % fetch_time
	timer_label.text += "\nFetches: %d" % completed_fetches

	if ready_to_pet:
		timer_label.text += "\nDeliver ball: P"
	elif not timer_started:
		timer_label.text += "\nMove to start"
	elif is_carried:
		timer_label.text += "\nReturn to Julio"
	else:
		timer_label.text += "\nFetch the ball!"


func complete_fetch() -> void:
	last_fetch_time = fetch_time
	total_fetch_time += fetch_time
	completed_fetches += 1

	var average_time: float = total_fetch_time / float(completed_fetches)

	print("Good boy, James!")

	print("Fetch %d (%s): %.2f seconds." % [
		completed_fetches,
		zone_names[last_throw_zone],
		last_fetch_time
	])

	print("Average fetch time: %.2f seconds." % average_time)

	round_active = false
	timer_started = false
	is_carried = false
	is_flying = false
	has_landed = false
	ready_to_pet = false
	global_position = ready_position

	update_hud()
