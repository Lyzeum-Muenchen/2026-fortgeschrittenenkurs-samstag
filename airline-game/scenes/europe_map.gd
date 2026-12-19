extends Node2D

@export var min_lon: float = -25.3 # West
@export var max_lon: float = 54.4 # East
@export var max_lat: float = 82 # North
@export var min_lat: float = 27.8 # South

# https://commons.wikimedia.org/wiki/File:Europe_location_map.svg
@onready var map_sprite: Sprite2D = $MapSprite
@onready var markers_container: Node2D = $MarkersContainer
@onready var airport_window = $AirportWindow

func _ready() -> void:
	spawn_airport_markers()
	GameState.airports_updated.connect(_on_airports_updated)

func _on_airports_updated(airports):
	spawn_airport_markers()

func lat_lon_to_local_pos(lat: float, lon: float) -> Vector2:
	if map_sprite.texture == null:
		return Vector2.ZERO

	var tex_size: Vector2 = map_sprite.texture.get_size() * map_sprite.scale
	var u: float = (lon - min_lon) / (max_lon - min_lon) # 0.0 (West) .. 1.0 (East)
	var v: float = (max_lat - lat) / (max_lat - min_lat) # 0.0 (North) .. 1.0 (South)

	# center is (0, 0)
	var local_x: float = (u - 0.5) * tex_size.x
	var local_y: float = (v - 0.5) * tex_size.y
	return Vector2(local_x, local_y)

func spawn_airport_markers() -> void:
	for child in markers_container.get_children():
		child.queue_free()

	for airport in GameState.airports:
		if not airport.enabled:
			continue

		var pos: Vector2 = lat_lon_to_local_pos(airport.latitude, airport.longitude)

		var marker := Node2D.new()
		marker.position = map_sprite.position + pos

		var dot := AirportDot.new()
		dot.airport = airport
		marker.add_child(dot)
		dot.airport_clicked.connect(handle_airport_clicked)

		markers_container.add_child(marker)

func handle_airport_clicked(airport: Airport):
	airport_window.open_menu(airport)
