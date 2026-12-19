extends Window

@onready var window: Window = $"."
@onready var passenger_list: VBoxContainer = $TabContainer/Passengers
var selected_airport = null

func _ready() -> void:
	pass # Replace with function body.

func open_menu(airport: Airport):
	selected_airport = airport
	window.show()
