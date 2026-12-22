extends MeshInstance3D

@export var throw_duration: float = 1.6
@export var arc_height: float = 2.0
@export var landing_position: Vector3 = Vector3(1.0, -0.55, -10.0)
@export var pickup_distance: float = 0.6
@export var pet_distance: float = 0.8
@export var time_limit: float = 20.0

var is_flying: bool = false
var has_landed: bool = false
var is_carried: bool = false
var ready_to_pet: bool = false

var round_active: bool = false
var timer_started: bool = false
var timer_finished: bool = false
var time_left: float = 20.0

var elapsed: float = 0.0
var completed_fetches: int = 0
var throw_origin: Vector3

@onready var james: CharacterBody3D = $"../James"
@onready var julio: Node3D = $"../Julio"
@onready var timer_label: Label = $"../HUD/TimerLabel"
@onready var ready_position: Vector3 = global_position
@onready var james_spawn: Vector3 = james.global_position

func _ready() -> void:
	timer_label.position = Vector2(24, 24)
	timer_label.add_theme_font_size_override("font_size", 32)
	timer_label.text = "Time: 20\nPress T to throw"

func _physics_process(delta: float) -> void:
	if not round_active:
		if Input.is_action_just_pressed("throw_ball"):
			start_throw()
		else:
			return

	if not timer_started:
		var movement: Vector3 = james.get_real_velocity()
		var horizontal_speed: float = Vector2(movement.x, movement.z).length()

		if horizontal_speed > 0.05 or james.velocity.y > 0.1:
			timer_started = true
			print("Countdown started!")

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

	if timer_started and not timer_finished:
		if is_carried and james.is_on_floor():
			timer_finished = true
			print("James returned in time!")
		else:
			time_left = maxf(time_left - delta, 0.0)

			if time_left <= 0.0:
				fail_round()
				return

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
	round_active = true
	timer_started = false
	timer_finished = false
	time_left = time_limit
	elapsed = 0.0
	throw_origin = global_position + Vector3(0, 1.0, 0)
	is_flying = true
	print("Ball thrown!")

func update_hud() -> void:
	timer_label.text = "Time: %d" % ceili(time_left)

	if ready_to_pet:
		timer_label.text += "\nPet James: P"
	elif timer_finished:
		timer_label.text += "\nReturn to Julio"
	elif not timer_started:
		timer_label.text += "\nMove to start"
	elif is_carried:
		timer_label.text += "\nReturn to the rock"
	else:
		timer_label.text += "\nFetch the ball!"

func reset_round() -> void:
	round_active = false
	is_carried = false
	is_flying = false
	has_landed = false
	ready_to_pet = false
	timer_started = false
	timer_finished = false
	global_position = ready_position

func complete_fetch() -> void:
	reset_round()
	completed_fetches += 1
	timer_label.text = "Fetches: %d\nPress T to throw" % completed_fetches
	print("Good boy, James!")

func fail_round() -> void:
	reset_round()
	james.global_position = james_spawn
	james.velocity = Vector3.ZERO
	james.set("is_swimming", false)
	timer_label.text = "Time's up!\nPress T to retry"
	print("Time expired!")
