class_name AirportDot
extends Node2D

signal airport_clicked(airport: Airport)

var airport: Airport
		
@export var hit_radius: float = 10.0
@export var label_padding: float = 4.0
var _lbl : Label

func _ready() -> void:
	_lbl = Label.new()
	if airport != null:
		_lbl.text = airport.iata_code
	_lbl.position = Vector2(8, -16)
	_lbl.add_theme_font_size_override("font_size", 20)
	_lbl.add_theme_color_override("font_color", Color.BLACK)
	_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_lbl)

func _draw() -> void:
	draw_circle(Vector2.ZERO, 7.0, Color("#ff4d4d"))
	draw_arc(Vector2.ZERO, 7.0, 0.0, TAU, 24, Color.WHITE, 1.5)
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed:
			var local_pos := to_local(get_global_mouse_position())
			if _is_point_hit(local_pos) or _is_label_hit(local_pos):
				airport_clicked.emit(airport)
				get_viewport().set_input_as_handled()

func _is_point_hit(local_pos: Vector2) -> bool:
	return local_pos.length() <= hit_radius

func _is_label_hit(local_pos: Vector2) -> bool:
	var rect := Rect2(_lbl.position, _lbl.size).grow(label_padding)
	return rect.has_point(local_pos)
