extends Window

@onready var window: Window = $"."
@onready var passenger_list: VBoxContainer = $TabContainer/Passengers
var selected_airport = null

func _ready() -> void:
	window.close_requested.connect(on_close_requested)

func on_close_requested():
	window.hide()

func open_menu(airport: Airport):
	selected_airport = airport
	window.title = "%s - %s" % [airport.iata_code, airport.airport_name]
	window.show()
	render_passengers(airport)
	
func render_passengers(airport: Airport):
	for child in passenger_list.get_children():
		child.queue_free()
	print(airport.passengers)
	var passenger_count: Dictionary[String, int] = {}
	for passenger in airport.passengers:
		if passenger.dest_airport in passenger_count:
			passenger_count[passenger.dest_airport] += 1
		else:
			passenger_count[passenger.dest_airport] = 1
	var entries = []
	for key in passenger_count.keys():
		entries.append([key, passenger_count[key]])
	entries.sort_custom(func (a, b): return a[1] > b[1])
	for entry in entries:
		var _lbl: Label = Label.new()
		_lbl.add_theme_font_size_override("font_size", 20)
		_lbl.add_theme_color_override("font_color", Color.WHITE)
		_lbl.text = "%d x %s" % [entry[1], entry[0]] # z.B. "5 x LHR"
		passenger_list.add_child(_lbl)
		
