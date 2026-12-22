extends Node2D

@export var joystick_radius: float = 90.0
@export var knob_radius: float = 32.0

var direction: Vector2 = Vector2.ZERO
var knob_position: Vector2 = Vector2.ZERO
var active_finger: int = -1


func _ready() -> void:
	layout_joystick()
	get_viewport().size_changed.connect(layout_joystick)
	queue_redraw()


func layout_joystick() -> void:
	var screen_size: Vector2 = get_viewport_rect().size

	position = Vector2(
		120.0,
		screen_size.y - 145.0
	)

	reset_joystick()


func _draw() -> void:
	draw_circle(
		Vector2.ZERO,
		joystick_radius,
		Color(0.08, 0.20, 0.27, 0.65)
	)

	draw_circle(
		knob_position,
		knob_radius,
		Color(0.85, 0.95, 0.95, 0.9)
	)


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		var touch_position: Vector2 = make_canvas_position_local(
			event.position
		)

		if event.pressed and not event.canceled:
			if active_finger == -1 and touch_position.length() <= joystick_radius:
				active_finger = event.index
				update_joystick(touch_position)

		elif event.index == active_finger:
			reset_joystick()

	elif event is InputEventScreenDrag:
		if event.index == active_finger:
			update_joystick(
				make_canvas_position_local(event.position)
			)


func update_joystick(touch_position: Vector2) -> void:
	var travel_radius: float = joystick_radius - knob_radius

	knob_position = touch_position.limit_length(travel_radius)

	var raw_direction: Vector2 = knob_position / travel_radius
	var strength: float = raw_direction.length()

	if strength <= 0.15:
		direction = Vector2.ZERO
	else:
		direction = raw_direction.normalized() * (
			(strength - 0.15) / 0.85
		)

	queue_redraw()


func reset_joystick() -> void:
	active_finger = -1
	direction = Vector2.ZERO
	knob_position = Vector2.ZERO
	queue_redraw()


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		reset_joystick()
