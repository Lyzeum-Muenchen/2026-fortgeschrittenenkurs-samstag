extends Camera2D

@export var pan_speed: float = 600.0
@export var zoom_step: float = 0.15
@export var min_zoom: float = 0.4
@export var max_zoom: float = 4.0

var _dragging: bool = false
var _last_mouse_screen: Vector2 = Vector2.ZERO

# supported operations:
# - zoom with mousewheel
# - move with middle mouse button click
# - move with arrow keys

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index in [MOUSE_BUTTON_MIDDLE, MOUSE_BUTTON_RIGHT]:
			_dragging = event.pressed
			_last_mouse_screen = event.position

		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_zoom_at_cursor(1.0 + zoom_step)

		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_zoom_at_cursor(1.0 - zoom_step)

	elif event is InputEventMouseMotion and _dragging:
		var delta_screen: Vector2 = event.position - _last_mouse_screen
		_last_mouse_screen = event.position
		
		position -= delta_screen / zoom

func _process(delta: float) -> void:
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if input_dir != Vector2.ZERO:
		position += input_dir * (pan_speed / zoom.x) * delta

func _zoom_at_cursor(factor: float) -> void:
	var old_zoom: float = zoom.x
	var new_zoom: float = clampf(old_zoom * factor, min_zoom, max_zoom)
	if is_equal_approx(old_zoom, new_zoom):
		return

	var mouse_before: Vector2 = get_global_mouse_position()
	zoom = Vector2(new_zoom, new_zoom)
	var mouse_after: Vector2 = get_global_mouse_position()

	position += mouse_before - mouse_after
