extends Node2D

const BUTTON_WIDTH: int = 150
const BUTTON_HEIGHT: int = 85

var buttons: Array[TouchScreenButton] = []


func _ready() -> void:
	create_button("Throw", "throw_ball")
	create_button("Deliver", "pet_james")
	create_button("Jump", "jump")

	layout_buttons()
	get_viewport().size_changed.connect(layout_buttons)


func create_button(caption: String, action_name: String) -> void:
	var button := TouchScreenButton.new()

	button.name = caption
	button.action = action_name

	button.texture_normal = create_texture(
		Color(0.08, 0.20, 0.27, 0.85)
	)

	button.texture_pressed = create_texture(
		Color(0.15, 0.55, 0.50, 0.95)
	)

	add_child(button)

	var label := Label.new()
	label.text = caption
	label.size = Vector2(BUTTON_WIDTH, BUTTON_HEIGHT)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_font_size_override("font_size", 26)

	button.add_child(label)
	buttons.append(button)


func create_texture(color: Color) -> ImageTexture:
	var button_image := Image.create_empty(
		BUTTON_WIDTH,
		BUTTON_HEIGHT,
		false,
		Image.FORMAT_RGBA8
	)

	button_image.fill(color)

	return ImageTexture.create_from_image(button_image)


func layout_buttons() -> void:
	var screen_size: Vector2 = get_viewport_rect().size

	for i in range(buttons.size()):
		buttons[i].position = Vector2(
			screen_size.x - BUTTON_WIDTH - 24,
			screen_size.y - 327 + i * 97
		)
