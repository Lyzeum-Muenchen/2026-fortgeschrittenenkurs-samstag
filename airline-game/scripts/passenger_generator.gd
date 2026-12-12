class_name PassengerGenerator
extends Node

var rng = RandomNumberGenerator.new()
var time_to_update: float = 0

func _process(delta: float) -> void:
	time_to_update -= delta
	if time_to_update <= 0:
		var new_passenger = _create_passenger()
		time_to_update = rng.randf_range(3, 5)
		
		GameState.add_passenger(new_passenger)
	
func _create_passenger() -> Passenger:
	var airports = GameState.airports\
		.filter(func(airport): return airport.enabled)
		
	var start_index = rng.randi_range(0, airports.size() - 1)
	var start_airport = airports[start_index]
	var dest_airports = airports\
		.filter(func(airport): return airport.iata_code != start_airport.iata_code)
	var dest_index: int = rng.randi_range(0, dest_airports.size() - 1)
	var dest_airport = dest_airports[dest_index]
	return Passenger.create_passenger(start_airport, dest_airport)
